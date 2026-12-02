"""
ANÀLISI DE LES PARTIDES
=======================

S'executa al navegador amb Pyodide (vista "Mètriques").
També es pot provar en local:
    python metriques.py ../../database/simulacio/partides_simulades.csv

La funció principal és analitzar(text_json). Retorna un text JSON amb:
    inspeccio  → estructura del dataframe (com df.info() i df.describe())
    neteja     → quantes files s'han eliminat
    metriques  → mètriques derivades (player_count, retention_rate, churn_rate...)
    nivells    → resum per nivell
    grafics    → gràfics de Matplotlib en base64 (data:image/png;base64,...)
    model      → resultats del model de predicció

Cada fila és una SESSIÓ (una partida):
    session_id, username, date_time, session_length (segons), errors_made,
    score, completed (1 guanyada / 0 perduda), game, level_reached (1-3)
"""

import base64
import io
import json
import sys

import matplotlib
matplotlib.use("Agg")   # només generem imatges, no obrim cap finestra
import matplotlib.pyplot as plt
import pandas as pd
from sklearn.metrics import (accuracy_score, confusion_matrix, precision_score,
                             recall_score, roc_auc_score, roc_curve)
from sklearn.model_selection import train_test_split
from sklearn.tree import DecisionTreeClassifier, plot_tree

plt.style.use("dark_background")   # la web té fons fosc

GROC = "goldenrod"   # partida guanyada / sèrie principal
VERMELL = "tomato"   # partida perduda / abandonament
BLAU = "steelblue"   # segona sèrie

COLUMNES = ["session_id", "username", "date_time", "session_length", "errors_made",
            "score", "completed", "game", "level_reached"]
NUMERIQUES = ["session_id", "session_length", "errors_made", "score", "completed",
              "game", "level_reached"]


def a_base64(fig):
    """Converteix un gràfic de Matplotlib en una imatge PNG per posar dins d'un <img>."""
    memoria = io.BytesIO()
    fig.savefig(memoria, format="png", dpi=100, bbox_inches="tight")
    plt.close(fig)
    return "data:image/png;base64," + base64.b64encode(memoria.getvalue()).decode()


# =========================================================
# 1. Càrrega i inspecció
# =========================================================
def inspeccionar(df):
    """La informació de df.info() i df.describe(), en format de taula."""
    columnes = []
    for c in df.columns:
        columnes.append({
            "columna": c,
            "tipus": str(df[c].dtype),
            "no_nuls": int(df[c].notna().sum()),
            "nuls": int(df[c].isna().sum()),
        })
    descripcio = df[NUMERIQUES[1:]].apply(pd.to_numeric, errors="coerce").describe().round(2)
    descripcio = descripcio.T.reset_index().rename(columns={"index": "variable"})
    return {
        "files": len(df),
        "columnes": columnes,
        "describe": descripcio.to_dict(orient="records"),
    }


# =========================================================
# 2. Neteja
# =========================================================
def netejar(df):
    informe = {"files_inicials": len(df)}

    # Tipus correctes (el que no es pugui convertir queda buit)
    df["date_time"] = pd.to_datetime(df["date_time"], errors="coerce")
    for c in NUMERIQUES:
        df[c] = pd.to_numeric(df[c], errors="coerce")

    # Valors buits
    abans = len(df)
    df = df.dropna(subset=COLUMNES)
    informe["nuls_eliminats"] = abans - len(df)

    # Duplicats (la mateixa sessió dues vegades)
    abans = len(df)
    df = df.drop_duplicates(subset="session_id")
    informe["duplicats_eliminats"] = abans - len(df)

    # Valors anòmals o incoherents
    abans = len(df)
    df = df[(df["session_length"] > 0) & (df["session_length"] <= 3600)]   # més d'1 hora és absurd
    df = df[(df["errors_made"] >= 0) & (df["errors_made"] <= 3)]           # 3 intents per nivell
    df = df[(df["score"] >= 0) & (df["score"] <= 1000)]
    df = df[~((df["completed"] == 0) & (df["score"] > 0))]                 # perduda amb punts
    informe["anomalies_eliminades"] = abans - len(df)

    # Columnes noves
    df = df.astype({c: int for c in NUMERIQUES})
    df["session_length_min"] = df["session_length"] / 60   # segons → minuts
    df["dia"] = df["date_time"].dt.date
    df["mes"] = df["date_time"].dt.strftime("%Y-%m")
    df["etapa"] = "J" + df["game"].astype(str) + "-N" + df["level_reached"].astype(str)
    df = df.sort_values(["username", "date_time"])

    informe["files_finals"] = len(df)
    return df, informe


# =========================================================
# 3. Mètriques derivades
# =========================================================
def per_jugador(df):
    """Una fila per jugador amb la seva primera partida i si torna a jugar."""
    grups = df.groupby("username")
    jugadors = grups.first()[["session_length", "errors_made", "score", "completed"]]
    jugadors["sessions"] = grups.size()
    jugadors["returning_player"] = (jugadors["sessions"] >= 2).astype(int)
    jugadors["darrera_etapa"] = grups.last()["etapa"]
    return jugadors


def calcular_metriques(df, jugadors):
    player_count = len(jugadors)
    tornen = int(jugadors["returning_player"].sum())
    dau = df.groupby("dia")["username"].nunique()   # jugadors diferents cada dia
    mau = df.groupby("mes")["username"].nunique()   # jugadors diferents cada mes
    return {
        "player_count": player_count,
        "total_sessions": len(df),
        "retention_rate": round(100 * tornen / player_count, 1),
        "churn_rate": round(100 * (player_count - tornen) / player_count, 1),
        "average_session_length": round(df["session_length"].mean(), 1),
        "average_session_length_min": round(df["session_length_min"].mean(), 2),
        "sessions_per_player": round(len(df) / player_count, 2),
        "win_rate": round(100 * df["completed"].mean(), 1),
        "average_errors": round(df["errors_made"].mean(), 2),
        "dau_mitja": round(dau.mean(), 1),
        "mau_mitja": round(mau.mean(), 1),
        "dau_mau": round(dau.mean() / mau.mean(), 3),
    }


def ordre_etapes(df):
    """Les etapes ordenades: J1-N1, J1-N2, J1-N3, J2-N1..."""
    return sorted(df["etapa"].unique())


def taula_nivells(df, jugadors):
    resum = df.groupby("etapa").agg(
        partides=("session_id", "count"),
        jugadors=("username", "nunique"),
        taxa_victoria=("completed", "mean"),
        errors_mitjans=("errors_made", "mean"),
        durada_mitjana=("session_length", "mean"),
    )
    resum["abandonaments"] = jugadors.groupby("darrera_etapa").size()
    resum = resum.fillna(0)
    resum["taxa_victoria"] = (resum["taxa_victoria"] * 100).round(1)
    resum["errors_mitjans"] = resum["errors_mitjans"].round(2)
    resum["durada_mitjana"] = resum["durada_mitjana"].round(1)
    resum["abandonaments"] = resum["abandonaments"].astype(int)
    return resum.reset_index().to_dict(orient="records")


# =========================================================
# 4. Gràfics
# =========================================================
def grafic_retencio(metriques):
    fig, ax = plt.subplots(figsize=(6, 3.5))
    ax.bar(["Tornen", "Abandonen"], [metriques["retention_rate"], metriques["churn_rate"]],
           color=[GROC, VERMELL])
    ax.set_title("Retenció vs abandonament")
    ax.set_ylabel("% de jugadors")
    ax.set_ylim(0, 100)
    return a_base64(fig)


def grafic_sessions_jugador(jugadors):
    fig, ax = plt.subplots(figsize=(6, 3.5))
    comptatge = jugadors["sessions"].value_counts().sort_index()
    ax.bar(comptatge.index, comptatge.values, color=GROC)
    ax.set_title("Sessions per jugador")
    ax.set_xlabel("Nombre de sessions")
    ax.set_ylabel("Jugadors")
    return a_base64(fig)


def grafic_durada(df):
    fig, ax = plt.subplots(figsize=(6, 3.5))
    ax.hist(df["session_length"], bins=25, color=GROC, edgecolor="black")
    ax.set_title("Distribució de la durada de sessió")
    ax.set_xlabel("Durada (segons)")
    ax.set_ylabel("Sessions")
    return a_base64(fig)


def grafic_puntuacio(df):
    fig, ax = plt.subplots(figsize=(6, 3.5))
    ax.hist(df[df["completed"] == 1]["score"], bins=20, color=GROC, edgecolor="black")
    ax.set_title("Distribució de la puntuació (partides guanyades)")
    ax.set_xlabel("Punts")
    ax.set_ylabel("Sessions")
    return a_base64(fig)


def grafic_per_nivell(df, columna, titol, etiqueta_y):
    fig, ax = plt.subplots(figsize=(6, 3.5))
    valors = df.groupby("etapa")[columna].mean().reindex(ordre_etapes(df))
    ax.bar(valors.index, valors.values, color=GROC)
    ax.set_title(titol)
    ax.set_ylabel(etiqueta_y)
    return a_base64(fig)


def grafic_dispersio(df):
    fig, ax = plt.subplots(figsize=(6, 3.5))
    guanyades = df[df["completed"] == 1]
    punts = ax.scatter(guanyades["session_length"], guanyades["score"],
                       c=guanyades["errors_made"], cmap="autumn", s=20)
    fig.colorbar(punts, label="Errors")
    ax.set_title("Durada vs puntuació (color = errors)")
    ax.set_xlabel("Durada (segons)")
    ax.set_ylabel("Punts")
    return a_base64(fig)


def grafic_correlacio(df):
    variables = ["session_length", "errors_made", "score", "completed", "level_reached"]
    corr = df[variables].corr()
    fig, ax = plt.subplots(figsize=(5.5, 4.5))
    imatge = ax.imshow(corr, cmap="coolwarm", vmin=-1, vmax=1)
    ax.set_xticks(range(len(variables)))
    ax.set_xticklabels(variables, rotation=45, ha="right")
    ax.set_yticks(range(len(variables)))
    ax.set_yticklabels(variables)
    for i in range(len(variables)):
        for j in range(len(variables)):
            ax.text(j, i, round(corr.iloc[i, j], 2), ha="center", va="center")
    fig.colorbar(imatge)
    ax.set_title("Matriu de correlació")
    return a_base64(fig)


def grafic_activitat(df):
    per_dia = df.groupby("dia").agg(dau=("username", "nunique"), sessions=("session_id", "count"))
    fig, ax = plt.subplots(figsize=(10, 3.5))
    ax.plot(per_dia.index, per_dia["sessions"], color=BLAU, label="Sessions")
    ax.plot(per_dia.index, per_dia["dau"], color=GROC, label="Jugadors actius (DAU)")
    ax.set_title("Activitat diària")
    ax.legend()
    fig.autofmt_xdate()
    return a_base64(fig)


def grafic_abandonament(df, jugadors):
    fig, ax = plt.subplots(figsize=(6, 3.5))
    comptatge = jugadors["darrera_etapa"].value_counts().reindex(ordre_etapes(df), fill_value=0)
    ax.bar(comptatge.index, comptatge.values, color=VERMELL)
    ax.set_title("Nivell de l'última partida de cada jugador")
    ax.set_ylabel("Jugadors")
    return a_base64(fig)


# =========================================================
# 5. Model de predicció
# =========================================================
VARIABLES_MODEL = ["errors_made", "session_length", "completed"]


def entrenar_model(jugadors):
    """
    Arbre de decisió que prediu returning_player (1 torna / 0 abandona)
    amb les dades de la PRIMERA partida de cada jugador.
    """
    if len(jugadors) < 20 or jugadors["returning_player"].nunique() < 2:
        return {"error": "No hi ha prou jugadors per entrenar el model."}, {}

    X = jugadors[VARIABLES_MODEL]
    y = jugadors["returning_player"]
    X_train, X_test, y_train, y_test = train_test_split(X, y, test_size=0.3, random_state=42)

    model = DecisionTreeClassifier(max_depth=3, random_state=42)
    model.fit(X_train, y_train)

    prediccio = model.predict(X_test)
    probabilitat = model.predict_proba(X_test)[:, 1]   # probabilitat de tornar
    matriu = confusion_matrix(y_test, prediccio)

    resultats = {
        "algorisme": "DecisionTreeClassifier (max_depth=3)",
        "n_train": len(X_train),
        "n_test": len(X_test),
        "variables": VARIABLES_MODEL,
        "accuracy": round(accuracy_score(y_test, prediccio), 3),
        "precision": round(precision_score(y_test, prediccio), 3),
        "recall": round(recall_score(y_test, prediccio), 3),
        "roc_auc": round(roc_auc_score(y_test, probabilitat), 3),
    }
    grafics = {
        "model_matriu": grafic_matriu(matriu),
        "model_roc": grafic_roc(y_test, probabilitat, resultats["roc_auc"]),
        "model_importancies": grafic_importancies(model),
        "model_arbre": grafic_arbre(model),
    }
    return resultats, grafics


def grafic_matriu(matriu):
    fig, ax = plt.subplots(figsize=(4.5, 4))
    ax.imshow(matriu, cmap="YlOrBr")
    noms = ["Abandona (0)", "Torna (1)"]
    ax.set_xticks([0, 1])
    ax.set_xticklabels(noms)
    ax.set_yticks([0, 1])
    ax.set_yticklabels(noms)
    ax.set_xlabel("Predicció")
    ax.set_ylabel("Valor real")
    for i in range(2):
        for j in range(2):
            ax.text(j, i, matriu[i, j], ha="center", va="center", color="black", fontsize=16)
    ax.set_title("Matriu de confusió")
    return a_base64(fig)


def grafic_roc(y_test, probabilitat, auc):
    fpr, tpr, _ = roc_curve(y_test, probabilitat)
    fig, ax = plt.subplots(figsize=(4.5, 4))
    ax.plot(fpr, tpr, color=GROC, label=f"Model (AUC = {auc})")
    ax.plot([0, 1], [0, 1], color="gray", linestyle="--", label="Atzar")
    ax.set_xlabel("Taxa de falsos positius")
    ax.set_ylabel("Taxa de vertaders positius")
    ax.set_title("Corba ROC")
    ax.legend()
    return a_base64(fig)


def grafic_importancies(model):
    fig, ax = plt.subplots(figsize=(6, 3))
    ax.barh(VARIABLES_MODEL, model.feature_importances_, color=GROC)
    ax.set_title("Importància de les variables")
    ax.set_xlabel("Importància")
    return a_base64(fig)


def grafic_arbre(model):
    """Dibuixa l'arbre: es veuen les regles que ha après el model."""
    # Amb fons blanc, perquè el text de les caixes es llegeixi bé
    with plt.style.context("default"):
        fig, ax = plt.subplots(figsize=(14, 6))
        plot_tree(model, feature_names=VARIABLES_MODEL, class_names=["Abandona", "Torna"],
                  filled=True, rounded=True, fontsize=9, ax=ax)
        ax.set_title("Arbre de decisió")
        return a_base64(fig)


# =========================================================
# Funció principal (la crida el JavaScript de la vista)
# =========================================================
def analitzar(text_json):
    df = pd.DataFrame(json.loads(text_json))
    inspeccio = inspeccionar(df)
    df, neteja = netejar(df)

    if df.empty:
        return json.dumps({"error": "No hi ha partides vàlides per analitzar."})

    jugadors = per_jugador(df)
    metriques = calcular_metriques(df, jugadors)
    model, grafics_model = entrenar_model(jugadors)

    grafics = {
        "retencio": grafic_retencio(metriques),
        "sessions_jugador": grafic_sessions_jugador(jugadors),
        "durada": grafic_durada(df),
        "puntuacio": grafic_puntuacio(df),
        "errors_nivell": grafic_per_nivell(df, "errors_made", "Errors mitjans per nivell", "Errors"),
        "victories_nivell": grafic_per_nivell(df, "completed", "Partides guanyades per nivell", "Proporció guanyades"),
        "dispersio": grafic_dispersio(df),
        "correlacio": grafic_correlacio(df),
        "activitat": grafic_activitat(df),
        "abandonament": grafic_abandonament(df, jugadors),
    }
    grafics.update(grafics_model)

    return json.dumps({
        "inspeccio": inspeccio,
        "neteja": neteja,
        "metriques": metriques,
        "nivells": taula_nivells(df, jugadors),
        "grafics": grafics,
        "model": model,
    }, default=str)


# =========================================================
# Prova en local (Pyodide també executa el fitxer com a "__main__",
# per això comprovem que no som al navegador i que hi ha un CSV)
# =========================================================
if __name__ == "__main__" and sys.platform != "emscripten" and len(sys.argv) > 1:
    resultat = json.loads(analitzar(pd.read_csv(sys.argv[1]).to_json(orient="records")))
    print(json.dumps({k: resultat[k] for k in ["neteja", "metriques", "model"]}, indent=2, ensure_ascii=False))
