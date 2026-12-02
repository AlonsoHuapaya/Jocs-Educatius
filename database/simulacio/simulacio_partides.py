"""
SIMULACIÓ DE PARTIDES (Data Augmentation)
=========================================

Genera entre 200 i 500 partides simulades a partir dels rangs del playtest
(playtest.csv, exportat de la taula PARTIDA) i les desa en dos fitxers:

  - inserts-simulacio.sql   → per executar a SQL Server (crea usuaris i partides)
  - partides_simulades.csv  → per provar l'anàlisi en local sense base de dades

Execució:
    python simulacio_partides.py

Com funciona:
  - Cada partida (un intent de nivell) és una SESSIÓ.
  - Tots els jugadors comencen pel joc 1, nivell 1.
  - Hi ha dos tipus de jugador: RÀPID i LENT.
      · Ràpid: tarda entre el mínim i la mitjana del playtest, guanya més i fa menys errors.
      · Lent:  tarda entre la mitjana i el màxim del playtest.
  - Regles del joc (les de motor-joc.js): 3 intents, el nivell 3 té 180 s,
    punts = 1000 - segons - 100 * errors (0 si es perd).

REGLES DE FRUSTRACIÓ (el que el model hauria de descobrir):
  Després de cada partida el jugador pot deixar de jugar.
  La probabilitat base és del 30 % i augmenta si:
    R1. Fa 2 o més errors                 → +75 %
    R2. Perd la partida                   → +50 %
    R3. Perd perquè s'acaba el temps       → +100 % (en lloc de R2)
"""

import csv
import random
from datetime import datetime, timedelta
from pathlib import Path

random.seed(42)   # mateixa llavor = mateixes dades cada cop

CARPETA = Path(__file__).parent
OBJECTIU_PARTIDES = 480      # màxim 500
MAX_PARTIDES_PER_JUGADOR = 8

TEMPS_LIMIT_NIVELL_3 = 180
PROB_GUANYAR = {1: 0.80, 2: 0.65, 3: 0.40}   # per nivell; el 3 és el més difícil
PROB_ABANDONAR = 0.30

DATA_INICI = datetime(2026, 11, 3)
DATA_FI = datetime(2026, 12, 2, 23, 59)

# Contrasenya "simulacio" xifrada amb bcrypt (els jugadors simulats no fan login)
CONTRASENYA = "$2y$10$lI86bUIHvIPNGyQY60j4ce7z9jIUD2.oQJwuuvnZAgT/E7o8cb8Vy"


# =========================================================
# 1. Rangs del playtest
# =========================================================
def llegir_playtest(fitxer):
    """
    Calcula el mínim, la mitjana i el màxim de la durada de les partides
    guanyades de cada nivell (1, 2 o 3).
    Columnes del CSV: id;data;durada;numErrors;puntuacio;guanyada;id_Usuari;id_Joc;id_Nivell
    """
    durades = {1: [], 2: [], 3: []}
    with open(fitxer, encoding="utf-8") as f:
        for fila in csv.reader(f, delimiter=";"):
            if len(fila) < 9:
                continue
            durada = int(fila[2])
            guanyada = int(fila[5])
            # A la BD els nivells són 1-2-3 (joc 1), 4-5-6 (joc 2) i 7-8-9 (joc 3)
            nivell = (int(fila[8]) - 1) % 3 + 1
            if guanyada == 1:
                durades[nivell].append(durada)

    rangs = {}
    for nivell, llista in durades.items():
        rangs[nivell] = {
            "min": min(llista),
            "mitjana": round(sum(llista) / len(llista)),
            "max": max(llista),
        }
        print(f"  Nivell {nivell}: {rangs[nivell]}")
    return rangs


# =========================================================
# 2. Una partida
# =========================================================
def simular_partida(nivell, tipus, rangs):
    """Retorna un diccionari amb la durada, els errors, els punts i com ha acabat."""
    rang = rangs[nivell]

    # Durada segons el tipus de jugador
    if tipus == "rapid":
        durada = random.randint(rang["min"], rang["mitjana"])
    else:
        durada = random.randint(rang["mitjana"], rang["max"])

    # Probabilitat de guanyar: el jugador ràpid té un 10 % més
    prob_guanyar = PROB_GUANYAR[nivell]
    if tipus == "rapid":
        prob_guanyar += 0.10
    else:
        prob_guanyar -= 0.10

    if random.random() < prob_guanyar:
        if tipus == "rapid":
            errors = random.randint(0, 1)
        else:
            errors = random.randint(0, 2)
        if nivell == 3:
            durada = min(durada, TEMPS_LIMIT_NIVELL_3 - 1)
        punts = 1000 - durada - 100 * errors
        return {"durada": durada, "errors": errors, "punts": punts, "guanyada": 1, "per_temps": False}

    # Perd: al nivell 3 pot ser per temps; si no, per haver fet 3 errors
    if nivell == 3 and random.random() < 0.5:
        return {"durada": TEMPS_LIMIT_NIVELL_3, "errors": random.randint(0, 2),
                "punts": 0, "guanyada": 0, "per_temps": True}

    return {"durada": random.randint(rang["min"], durada), "errors": 3,
            "punts": 0, "guanyada": 0, "per_temps": False}


def probabilitat_abandonar(partida):
    """Regles de frustració R1, R2 i R3."""
    prob = PROB_ABANDONAR
    if partida["errors"] >= 2:
        prob = prob * 1.75     # R1
    if partida["per_temps"]:
        prob = prob * 2.0      # R3
    elif partida["guanyada"] == 0:
        prob = prob * 1.5      # R2
    return min(prob, 0.95)


# =========================================================
# 3. Un jugador
# =========================================================
def simular_jugador(numero, rangs):
    tipus = random.choice(["rapid", "lent"])
    joc, nivell = 1, 1
    moment = DATA_INICI + timedelta(days=random.randint(0, 27), hours=random.randint(9, 21),
                                    minutes=random.randint(0, 59))
    partides = []

    while len(partides) < MAX_PARTIDES_PER_JUGADOR and moment <= DATA_FI:
        partida = simular_partida(nivell, tipus, rangs)
        partida["data"] = moment.strftime("%Y-%m-%d %H:%M:%S")
        partida["joc"] = joc
        partida["nivell"] = nivell
        partides.append(partida)

        if random.random() < probabilitat_abandonar(partida):
            break   # no torna a jugar

        # Si guanya passa al nivell següent (o al joc següent); si perd, repeteix
        if partida["guanyada"] == 1:
            if nivell < 3:
                nivell += 1
            elif joc < 3:
                joc, nivell = joc + 1, 1
            else:
                break   # ha acabat els tres jocs

        # La següent partida: uns minuts després o uns dies més tard
        if random.random() < 0.65:
            moment += timedelta(minutes=random.randint(1, 10))
        else:
            moment += timedelta(days=random.randint(1, 6))

    return {
        "nom": f"jugador_sim_{numero:03d}",
        "correu": f"jugador{numero:03d}@simulacio.test",
        "progresJoc": joc,
        "partides": partides,
    }


# =========================================================
# 4. Fitxers de sortida
# =========================================================
def escriure_sql(jugadors, fitxer):
    linies = [
        "/* Partides simulades generades per simulacio_partides.py */",
        "SET NOCOUNT ON;",
        "BEGIN TRANSACTION;",
        "",
        "/* Esborra la simulació anterior (es pot executar tants cops com calgui) */",
        "DELETE FROM PARTIDA WHERE id_Usuari IN (SELECT id FROM USUARI WHERE correu LIKE '%@simulacio.test');",
        "DELETE FROM USUARI WHERE correu LIKE '%@simulacio.test';",
        "",
        "DECLARE @usuari INT;",
        "",
    ]
    for j in jugadors:
        linies.append(
            "INSERT INTO USUARI (correu, nom, contrasenya, progresJoc, rol) "
            f"VALUES ('{j['correu']}', '{j['nom']}', '{CONTRASENYA}', {j['progresJoc']}, 'usuari');"
        )
        # SCOPE_IDENTITY() = id que SQL Server acaba de donar al jugador
        linies.append("SET @usuari = SCOPE_IDENTITY();")
        for p in j["partides"]:
            linies.append(
                "INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) "
                f"VALUES ('{p['data']}', {p['durada']}, {p['errors']}, {p['punts']}, {p['guanyada']}, @usuari, {p['joc']}, "
                f"(SELECT id FROM NIVELL WHERE id_joc = {p['joc']} AND ordreDesbloqueig = {p['nivell']}));"
            )
        linies.append("")
    linies.append("COMMIT;")
    fitxer.write_text("\n".join(linies) + "\n", encoding="utf-8")


def escriure_csv(jugadors, fitxer):
    """Mateix format que retorna la ruta /metriques/dades de Laravel."""
    with open(fitxer, "w", newline="", encoding="utf-8") as f:
        escriptor = csv.writer(f)
        escriptor.writerow(["session_id", "username", "date_time", "session_length",
                            "errors_made", "score", "completed", "game", "level_reached"])
        id_sessio = 1
        for j in jugadors:
            for p in j["partides"]:
                escriptor.writerow([id_sessio, j["nom"], p["data"], p["durada"], p["errors"],
                                    p["punts"], p["guanyada"], p["joc"], p["nivell"]])
                id_sessio += 1


# =========================================================
# Programa principal
# =========================================================
if __name__ == "__main__":
    print("Rangs del playtest (partides guanyades):")
    rangs = llegir_playtest(CARPETA / "playtest.csv")

    jugadors = []
    total = 0
    while total < OBJECTIU_PARTIDES:
        jugador = simular_jugador(len(jugadors) + 1, rangs)
        jugadors.append(jugador)
        total += len(jugador["partides"])

    escriure_sql(jugadors, CARPETA / "inserts-simulacio.sql")
    escriure_csv(jugadors, CARPETA / "partides_simulades.csv")

    tornen = sum(1 for j in jugadors if len(j["partides"]) >= 2)
    print(f"\n{len(jugadors)} jugadors i {total} partides simulades")
    print(f"Tornen a jugar: {tornen} ({100 * tornen / len(jugadors):.0f} %)")
