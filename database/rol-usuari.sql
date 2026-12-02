/* =========================================================
   ROLS D'USUARI · Columna USUARI.rol
   ---------------------------------------------------------
   La columna rol ja existeix, però no tenia valor per defecte
   i acceptava NULL. Aquest script:
     1. posa 'usuari' a tots els comptes que tenen rol NULL;
     2. afegeix el valor per defecte 'usuari';
     3. la fa obligatòria (NOT NULL);
     4. només deixa els 3 valors vàlids.
   Es pot executar més d'una vegada.
   ========================================================= */

USE jocsDaw_02;
GO

/* 0. Comprovació prèvia: tipus de la columna i valors que hi ha ara.
      Si surt algun valor diferent dels 3 vàlids, corregeix-lo abans
      del pas 4 o el CHECK fallarà. */
SELECT DATA_TYPE, CHARACTER_MAXIMUM_LENGTH, COLUMN_DEFAULT, IS_NULLABLE
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_NAME = 'USUARI' AND COLUMN_NAME = 'rol';

SELECT rol, COUNT(*) AS total FROM USUARI GROUP BY rol;
GO

/* 1. Els comptes antics sense rol passen a ser jugadors */
UPDATE USUARI SET rol = 'usuari' WHERE rol IS NULL;
GO

/* 2. Valor per defecte */
IF NOT EXISTS (SELECT 1 FROM sys.default_constraints WHERE name = 'DF_USUARI_rol')
    ALTER TABLE USUARI ADD CONSTRAINT DF_USUARI_rol DEFAULT 'usuari' FOR rol;
GO

/* 3. Obligatòria. ATENCIÓ: posa-hi el mateix tipus que ha sortit al pas 0
      (aquí s'ha suposat VARCHAR(20)). */
ALTER TABLE USUARI ALTER COLUMN rol VARCHAR(20) NOT NULL;
GO

/* 4. Només els 3 rols vàlids */
IF NOT EXISTS (SELECT 1 FROM sys.check_constraints WHERE name = 'CK_USUARI_rol')
    ALTER TABLE USUARI ADD CONSTRAINT CK_USUARI_rol
    CHECK (rol IN ('usuari', 'administrador', 'superadministrador'));
GO

/* Comprovació final: COLUMN_DEFAULT = ('usuari') i IS_NULLABLE = NO */
SELECT COLUMN_NAME, COLUMN_DEFAULT, IS_NULLABLE
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_NAME = 'USUARI' AND COLUMN_NAME = 'rol';
GO

/* =========================================================
   ASSIGNAR ROLS (només el desenvolupador, mai des de la web)
   Canvia el correu i executa la línia que toqui.
   ========================================================= */

-- UPDATE USUARI SET rol = 'administrador'      WHERE correu = 'correu@exemple.cat';
-- UPDATE USUARI SET rol = 'superadministrador' WHERE correu = 'correu@exemple.cat';
-- UPDATE USUARI SET rol = 'usuari'             WHERE correu = 'correu@exemple.cat';
