/* Partides simulades generades per simulacio_partides.py */
SET NOCOUNT ON;
BEGIN TRANSACTION;

/* Esborra la simulació anterior (es pot executar tants cops com calgui) */
DELETE FROM PARTIDA WHERE id_Usuari IN (SELECT id FROM USUARI WHERE correu LIKE '%@simulacio.test');
DELETE FROM USUARI WHERE correu LIKE '%@simulacio.test';

DECLARE @usuari INT;

INSERT INTO USUARI (correu, nom, contrasenya, progresJoc, rol) VALUES ('jugador001@simulacio.test', 'jugador_sim_001', '$2y$10$lI86bUIHvIPNGyQY60j4ce7z9jIUD2.oQJwuuvnZAgT/E7o8cb8Vy', 1, 'usuari');
SET @usuari = SCOPE_IDENTITY();
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-03 20:17:00', 22, 0, 978, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 1));
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-04 20:17:00', 80, 0, 920, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 2));

INSERT INTO USUARI (correu, nom, contrasenya, progresJoc, rol) VALUES ('jugador002@simulacio.test', 'jugador_sim_002', '$2y$10$lI86bUIHvIPNGyQY60j4ce7z9jIUD2.oQJwuuvnZAgT/E7o8cb8Vy', 1, 'usuari');
SET @usuari = SCOPE_IDENTITY();
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-19 18:01:00', 42, 1, 858, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 1));

INSERT INTO USUARI (correu, nom, contrasenya, progresJoc, rol) VALUES ('jugador003@simulacio.test', 'jugador_sim_003', '$2y$10$lI86bUIHvIPNGyQY60j4ce7z9jIUD2.oQJwuuvnZAgT/E7o8cb8Vy', 1, 'usuari');
SET @usuari = SCOPE_IDENTITY();
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-28 09:48:00', 101, 1, 799, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 1));

INSERT INTO USUARI (correu, nom, contrasenya, progresJoc, rol) VALUES ('jugador004@simulacio.test', 'jugador_sim_004', '$2y$10$lI86bUIHvIPNGyQY60j4ce7z9jIUD2.oQJwuuvnZAgT/E7o8cb8Vy', 1, 'usuari');
SET @usuari = SCOPE_IDENTITY();
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-27 14:06:00', 12, 1, 888, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 1));
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-27 14:07:00', 63, 1, 837, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 2));

INSERT INTO USUARI (correu, nom, contrasenya, progresJoc, rol) VALUES ('jugador005@simulacio.test', 'jugador_sim_005', '$2y$10$lI86bUIHvIPNGyQY60j4ce7z9jIUD2.oQJwuuvnZAgT/E7o8cb8Vy', 1, 'usuari');
SET @usuari = SCOPE_IDENTITY();
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-29 19:39:00', 153, 2, 647, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 1));

INSERT INTO USUARI (correu, nom, contrasenya, progresJoc, rol) VALUES ('jugador006@simulacio.test', 'jugador_sim_006', '$2y$10$lI86bUIHvIPNGyQY60j4ce7z9jIUD2.oQJwuuvnZAgT/E7o8cb8Vy', 1, 'usuari');
SET @usuari = SCOPE_IDENTITY();
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-27 13:05:00', 61, 0, 939, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 1));
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-27 13:11:00', 25, 0, 975, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 2));

INSERT INTO USUARI (correu, nom, contrasenya, progresJoc, rol) VALUES ('jugador007@simulacio.test', 'jugador_sim_007', '$2y$10$lI86bUIHvIPNGyQY60j4ce7z9jIUD2.oQJwuuvnZAgT/E7o8cb8Vy', 1, 'usuari');
SET @usuari = SCOPE_IDENTITY();
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-22 19:10:00', 41, 0, 959, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 1));
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-22 19:19:00', 33, 0, 967, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 2));

INSERT INTO USUARI (correu, nom, contrasenya, progresJoc, rol) VALUES ('jugador008@simulacio.test', 'jugador_sim_008', '$2y$10$lI86bUIHvIPNGyQY60j4ce7z9jIUD2.oQJwuuvnZAgT/E7o8cb8Vy', 1, 'usuari');
SET @usuari = SCOPE_IDENTITY();
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-28 14:25:00', 24, 1, 876, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 1));

INSERT INTO USUARI (correu, nom, contrasenya, progresJoc, rol) VALUES ('jugador009@simulacio.test', 'jugador_sim_009', '$2y$10$lI86bUIHvIPNGyQY60j4ce7z9jIUD2.oQJwuuvnZAgT/E7o8cb8Vy', 1, 'usuari');
SET @usuari = SCOPE_IDENTITY();
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-15 19:29:00', 97, 0, 903, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 1));
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-15 19:39:00', 209, 3, 0, 0, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 2));

INSERT INTO USUARI (correu, nom, contrasenya, progresJoc, rol) VALUES ('jugador010@simulacio.test', 'jugador_sim_010', '$2y$10$lI86bUIHvIPNGyQY60j4ce7z9jIUD2.oQJwuuvnZAgT/E7o8cb8Vy', 1, 'usuari');
SET @usuari = SCOPE_IDENTITY();
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-19 16:05:00', 55, 0, 945, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 1));

INSERT INTO USUARI (correu, nom, contrasenya, progresJoc, rol) VALUES ('jugador011@simulacio.test', 'jugador_sim_011', '$2y$10$lI86bUIHvIPNGyQY60j4ce7z9jIUD2.oQJwuuvnZAgT/E7o8cb8Vy', 1, 'usuari');
SET @usuari = SCOPE_IDENTITY();
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-28 19:27:00', 45, 1, 855, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 1));
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-28 19:32:00', 6, 3, 0, 0, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 2));

INSERT INTO USUARI (correu, nom, contrasenya, progresJoc, rol) VALUES ('jugador012@simulacio.test', 'jugador_sim_012', '$2y$10$lI86bUIHvIPNGyQY60j4ce7z9jIUD2.oQJwuuvnZAgT/E7o8cb8Vy', 1, 'usuari');
SET @usuari = SCOPE_IDENTITY();
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-24 17:48:00', 24, 1, 876, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 1));

INSERT INTO USUARI (correu, nom, contrasenya, progresJoc, rol) VALUES ('jugador013@simulacio.test', 'jugador_sim_013', '$2y$10$lI86bUIHvIPNGyQY60j4ce7z9jIUD2.oQJwuuvnZAgT/E7o8cb8Vy', 1, 'usuari');
SET @usuari = SCOPE_IDENTITY();
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-08 16:00:00', 104, 3, 0, 0, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 1));

INSERT INTO USUARI (correu, nom, contrasenya, progresJoc, rol) VALUES ('jugador014@simulacio.test', 'jugador_sim_014', '$2y$10$lI86bUIHvIPNGyQY60j4ce7z9jIUD2.oQJwuuvnZAgT/E7o8cb8Vy', 1, 'usuari');
SET @usuari = SCOPE_IDENTITY();
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-30 19:19:00', 60, 0, 940, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 1));

INSERT INTO USUARI (correu, nom, contrasenya, progresJoc, rol) VALUES ('jugador015@simulacio.test', 'jugador_sim_015', '$2y$10$lI86bUIHvIPNGyQY60j4ce7z9jIUD2.oQJwuuvnZAgT/E7o8cb8Vy', 1, 'usuari');
SET @usuari = SCOPE_IDENTITY();
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-20 21:59:00', 27, 3, 0, 0, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 1));

INSERT INTO USUARI (correu, nom, contrasenya, progresJoc, rol) VALUES ('jugador016@simulacio.test', 'jugador_sim_016', '$2y$10$lI86bUIHvIPNGyQY60j4ce7z9jIUD2.oQJwuuvnZAgT/E7o8cb8Vy', 1, 'usuari');
SET @usuari = SCOPE_IDENTITY();
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-14 21:19:00', 22, 0, 978, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 1));

INSERT INTO USUARI (correu, nom, contrasenya, progresJoc, rol) VALUES ('jugador017@simulacio.test', 'jugador_sim_017', '$2y$10$lI86bUIHvIPNGyQY60j4ce7z9jIUD2.oQJwuuvnZAgT/E7o8cb8Vy', 1, 'usuari');
SET @usuari = SCOPE_IDENTITY();
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-29 10:48:00', 93, 1, 807, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 1));
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-29 10:57:00', 281, 3, 0, 0, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 2));

INSERT INTO USUARI (correu, nom, contrasenya, progresJoc, rol) VALUES ('jugador018@simulacio.test', 'jugador_sim_018', '$2y$10$lI86bUIHvIPNGyQY60j4ce7z9jIUD2.oQJwuuvnZAgT/E7o8cb8Vy', 1, 'usuari');
SET @usuari = SCOPE_IDENTITY();
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-25 13:25:00', 49, 1, 851, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 1));
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-25 13:29:00', 33, 0, 967, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 2));
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-25 13:33:00', 23, 0, 977, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 3));

INSERT INTO USUARI (correu, nom, contrasenya, progresJoc, rol) VALUES ('jugador019@simulacio.test', 'jugador_sim_019', '$2y$10$lI86bUIHvIPNGyQY60j4ce7z9jIUD2.oQJwuuvnZAgT/E7o8cb8Vy', 1, 'usuari');
SET @usuari = SCOPE_IDENTITY();
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-30 14:04:00', 39, 1, 861, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 1));

INSERT INTO USUARI (correu, nom, contrasenya, progresJoc, rol) VALUES ('jugador020@simulacio.test', 'jugador_sim_020', '$2y$10$lI86bUIHvIPNGyQY60j4ce7z9jIUD2.oQJwuuvnZAgT/E7o8cb8Vy', 1, 'usuari');
SET @usuari = SCOPE_IDENTITY();
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-26 18:36:00', 37, 1, 863, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 1));
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-26 18:38:00', 60, 1, 840, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 2));
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-12-02 18:38:00', 180, 1, 0, 0, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 3));

INSERT INTO USUARI (correu, nom, contrasenya, progresJoc, rol) VALUES ('jugador021@simulacio.test', 'jugador_sim_021', '$2y$10$lI86bUIHvIPNGyQY60j4ce7z9jIUD2.oQJwuuvnZAgT/E7o8cb8Vy', 1, 'usuari');
SET @usuari = SCOPE_IDENTITY();
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-09 12:34:00', 35, 0, 965, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 1));

INSERT INTO USUARI (correu, nom, contrasenya, progresJoc, rol) VALUES ('jugador022@simulacio.test', 'jugador_sim_022', '$2y$10$lI86bUIHvIPNGyQY60j4ce7z9jIUD2.oQJwuuvnZAgT/E7o8cb8Vy', 1, 'usuari');
SET @usuari = SCOPE_IDENTITY();
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-30 10:28:00', 58, 0, 942, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 1));

INSERT INTO USUARI (correu, nom, contrasenya, progresJoc, rol) VALUES ('jugador023@simulacio.test', 'jugador_sim_023', '$2y$10$lI86bUIHvIPNGyQY60j4ce7z9jIUD2.oQJwuuvnZAgT/E7o8cb8Vy', 1, 'usuari');
SET @usuari = SCOPE_IDENTITY();
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-05 21:54:00', 22, 1, 878, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 1));
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-06 21:54:00', 26, 1, 874, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 2));

INSERT INTO USUARI (correu, nom, contrasenya, progresJoc, rol) VALUES ('jugador024@simulacio.test', 'jugador_sim_024', '$2y$10$lI86bUIHvIPNGyQY60j4ce7z9jIUD2.oQJwuuvnZAgT/E7o8cb8Vy', 1, 'usuari');
SET @usuari = SCOPE_IDENTITY();
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-12 15:44:00', 185, 1, 715, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 1));

INSERT INTO USUARI (correu, nom, contrasenya, progresJoc, rol) VALUES ('jugador025@simulacio.test', 'jugador_sim_025', '$2y$10$lI86bUIHvIPNGyQY60j4ce7z9jIUD2.oQJwuuvnZAgT/E7o8cb8Vy', 1, 'usuari');
SET @usuari = SCOPE_IDENTITY();
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-21 20:34:00', 10, 0, 990, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 1));

INSERT INTO USUARI (correu, nom, contrasenya, progresJoc, rol) VALUES ('jugador026@simulacio.test', 'jugador_sim_026', '$2y$10$lI86bUIHvIPNGyQY60j4ce7z9jIUD2.oQJwuuvnZAgT/E7o8cb8Vy', 1, 'usuari');
SET @usuari = SCOPE_IDENTITY();
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-19 17:10:00', 17, 3, 0, 0, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 1));
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-19 17:12:00', 121, 2, 679, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 1));

INSERT INTO USUARI (correu, nom, contrasenya, progresJoc, rol) VALUES ('jugador027@simulacio.test', 'jugador_sim_027', '$2y$10$lI86bUIHvIPNGyQY60j4ce7z9jIUD2.oQJwuuvnZAgT/E7o8cb8Vy', 1, 'usuari');
SET @usuari = SCOPE_IDENTITY();
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-22 10:26:00', 49, 1, 851, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 1));
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-22 10:32:00', 35, 0, 965, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 2));
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-22 10:38:00', 23, 0, 977, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 3));

INSERT INTO USUARI (correu, nom, contrasenya, progresJoc, rol) VALUES ('jugador028@simulacio.test', 'jugador_sim_028', '$2y$10$lI86bUIHvIPNGyQY60j4ce7z9jIUD2.oQJwuuvnZAgT/E7o8cb8Vy', 2, 'usuari');
SET @usuari = SCOPE_IDENTITY();
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-19 13:08:00', 29, 0, 971, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 1));
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-19 13:17:00', 43, 0, 957, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 2));
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-19 13:19:00', 24, 0, 976, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 3));
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-19 13:24:00', 45, 1, 855, 1, @usuari, 2, (SELECT id FROM NIVELL WHERE id_joc = 2 AND ordreDesbloqueig = 1));

INSERT INTO USUARI (correu, nom, contrasenya, progresJoc, rol) VALUES ('jugador029@simulacio.test', 'jugador_sim_029', '$2y$10$lI86bUIHvIPNGyQY60j4ce7z9jIUD2.oQJwuuvnZAgT/E7o8cb8Vy', 1, 'usuari');
SET @usuari = SCOPE_IDENTITY();
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-19 16:16:00', 74, 1, 826, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 1));
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-19 16:22:00', 72, 3, 0, 0, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 2));

INSERT INTO USUARI (correu, nom, contrasenya, progresJoc, rol) VALUES ('jugador030@simulacio.test', 'jugador_sim_030', '$2y$10$lI86bUIHvIPNGyQY60j4ce7z9jIUD2.oQJwuuvnZAgT/E7o8cb8Vy', 1, 'usuari');
SET @usuari = SCOPE_IDENTITY();
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-20 20:27:00', 63, 2, 737, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 1));
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-20 20:33:00', 225, 3, 0, 0, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 2));

INSERT INTO USUARI (correu, nom, contrasenya, progresJoc, rol) VALUES ('jugador031@simulacio.test', 'jugador_sim_031', '$2y$10$lI86bUIHvIPNGyQY60j4ce7z9jIUD2.oQJwuuvnZAgT/E7o8cb8Vy', 1, 'usuari');
SET @usuari = SCOPE_IDENTITY();
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-14 21:55:00', 33, 3, 0, 0, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 1));

INSERT INTO USUARI (correu, nom, contrasenya, progresJoc, rol) VALUES ('jugador032@simulacio.test', 'jugador_sim_032', '$2y$10$lI86bUIHvIPNGyQY60j4ce7z9jIUD2.oQJwuuvnZAgT/E7o8cb8Vy', 1, 'usuari');
SET @usuari = SCOPE_IDENTITY();
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-14 21:35:00', 30, 3, 0, 0, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 1));

INSERT INTO USUARI (correu, nom, contrasenya, progresJoc, rol) VALUES ('jugador033@simulacio.test', 'jugador_sim_033', '$2y$10$lI86bUIHvIPNGyQY60j4ce7z9jIUD2.oQJwuuvnZAgT/E7o8cb8Vy', 1, 'usuari');
SET @usuari = SCOPE_IDENTITY();
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-30 11:51:00', 58, 1, 842, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 1));

INSERT INTO USUARI (correu, nom, contrasenya, progresJoc, rol) VALUES ('jugador034@simulacio.test', 'jugador_sim_034', '$2y$10$lI86bUIHvIPNGyQY60j4ce7z9jIUD2.oQJwuuvnZAgT/E7o8cb8Vy', 1, 'usuari');
SET @usuari = SCOPE_IDENTITY();
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-28 15:51:00', 124, 2, 676, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 1));

INSERT INTO USUARI (correu, nom, contrasenya, progresJoc, rol) VALUES ('jugador035@simulacio.test', 'jugador_sim_035', '$2y$10$lI86bUIHvIPNGyQY60j4ce7z9jIUD2.oQJwuuvnZAgT/E7o8cb8Vy', 2, 'usuari');
SET @usuari = SCOPE_IDENTITY();
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-30 16:14:00', 19, 1, 881, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 1));
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-12-02 16:14:00', 33, 0, 967, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 2));
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-12-02 16:16:00', 25, 1, 875, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 3));

INSERT INTO USUARI (correu, nom, contrasenya, progresJoc, rol) VALUES ('jugador036@simulacio.test', 'jugador_sim_036', '$2y$10$lI86bUIHvIPNGyQY60j4ce7z9jIUD2.oQJwuuvnZAgT/E7o8cb8Vy', 1, 'usuari');
SET @usuari = SCOPE_IDENTITY();
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-06 13:11:00', 23, 3, 0, 0, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 1));

INSERT INTO USUARI (correu, nom, contrasenya, progresJoc, rol) VALUES ('jugador037@simulacio.test', 'jugador_sim_037', '$2y$10$lI86bUIHvIPNGyQY60j4ce7z9jIUD2.oQJwuuvnZAgT/E7o8cb8Vy', 1, 'usuari');
SET @usuari = SCOPE_IDENTITY();
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-14 20:50:00', 141, 2, 659, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 1));

INSERT INTO USUARI (correu, nom, contrasenya, progresJoc, rol) VALUES ('jugador038@simulacio.test', 'jugador_sim_038', '$2y$10$lI86bUIHvIPNGyQY60j4ce7z9jIUD2.oQJwuuvnZAgT/E7o8cb8Vy', 2, 'usuari');
SET @usuari = SCOPE_IDENTITY();
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-11 09:45:00', 34, 0, 966, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 1));
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-11 09:51:00', 84, 0, 916, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 2));
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-11 09:56:00', 28, 1, 872, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 3));
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-11 10:00:00', 33, 1, 867, 1, @usuari, 2, (SELECT id FROM NIVELL WHERE id_joc = 2 AND ordreDesbloqueig = 1));
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-16 10:00:00', 77, 0, 923, 1, @usuari, 2, (SELECT id FROM NIVELL WHERE id_joc = 2 AND ordreDesbloqueig = 2));
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-16 10:10:00', 180, 1, 0, 0, @usuari, 2, (SELECT id FROM NIVELL WHERE id_joc = 2 AND ordreDesbloqueig = 3));
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-16 10:13:00', 28, 1, 872, 1, @usuari, 2, (SELECT id FROM NIVELL WHERE id_joc = 2 AND ordreDesbloqueig = 3));

INSERT INTO USUARI (correu, nom, contrasenya, progresJoc, rol) VALUES ('jugador039@simulacio.test', 'jugador_sim_039', '$2y$10$lI86bUIHvIPNGyQY60j4ce7z9jIUD2.oQJwuuvnZAgT/E7o8cb8Vy', 1, 'usuari');
SET @usuari = SCOPE_IDENTITY();
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-24 13:14:00', 58, 0, 942, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 1));

INSERT INTO USUARI (correu, nom, contrasenya, progresJoc, rol) VALUES ('jugador040@simulacio.test', 'jugador_sim_040', '$2y$10$lI86bUIHvIPNGyQY60j4ce7z9jIUD2.oQJwuuvnZAgT/E7o8cb8Vy', 1, 'usuari');
SET @usuari = SCOPE_IDENTITY();
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-22 21:04:00', 177, 2, 623, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 1));
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-26 21:04:00', 337, 0, 663, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 2));
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-26 21:06:00', 31, 2, 769, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 3));

INSERT INTO USUARI (correu, nom, contrasenya, progresJoc, rol) VALUES ('jugador041@simulacio.test', 'jugador_sim_041', '$2y$10$lI86bUIHvIPNGyQY60j4ce7z9jIUD2.oQJwuuvnZAgT/E7o8cb8Vy', 1, 'usuari');
SET @usuari = SCOPE_IDENTITY();
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-20 12:58:00', 61, 0, 939, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 1));
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-25 12:58:00', 81, 1, 819, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 2));
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-30 12:58:00', 24, 3, 0, 0, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 3));

INSERT INTO USUARI (correu, nom, contrasenya, progresJoc, rol) VALUES ('jugador042@simulacio.test', 'jugador_sim_042', '$2y$10$lI86bUIHvIPNGyQY60j4ce7z9jIUD2.oQJwuuvnZAgT/E7o8cb8Vy', 1, 'usuari');
SET @usuari = SCOPE_IDENTITY();
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-17 13:48:00', 42, 3, 0, 0, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 1));

INSERT INTO USUARI (correu, nom, contrasenya, progresJoc, rol) VALUES ('jugador043@simulacio.test', 'jugador_sim_043', '$2y$10$lI86bUIHvIPNGyQY60j4ce7z9jIUD2.oQJwuuvnZAgT/E7o8cb8Vy', 1, 'usuari');
SET @usuari = SCOPE_IDENTITY();
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-23 12:17:00', 173, 1, 727, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 1));

INSERT INTO USUARI (correu, nom, contrasenya, progresJoc, rol) VALUES ('jugador044@simulacio.test', 'jugador_sim_044', '$2y$10$lI86bUIHvIPNGyQY60j4ce7z9jIUD2.oQJwuuvnZAgT/E7o8cb8Vy', 1, 'usuari');
SET @usuari = SCOPE_IDENTITY();
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-13 17:05:00', 96, 1, 804, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 1));
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-14 17:05:00', 296, 2, 504, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 2));

INSERT INTO USUARI (correu, nom, contrasenya, progresJoc, rol) VALUES ('jugador045@simulacio.test', 'jugador_sim_045', '$2y$10$lI86bUIHvIPNGyQY60j4ce7z9jIUD2.oQJwuuvnZAgT/E7o8cb8Vy', 1, 'usuari');
SET @usuari = SCOPE_IDENTITY();
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-09 15:24:00', 56, 0, 944, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 1));
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-13 15:24:00', 66, 1, 834, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 2));

INSERT INTO USUARI (correu, nom, contrasenya, progresJoc, rol) VALUES ('jugador046@simulacio.test', 'jugador_sim_046', '$2y$10$lI86bUIHvIPNGyQY60j4ce7z9jIUD2.oQJwuuvnZAgT/E7o8cb8Vy', 1, 'usuari');
SET @usuari = SCOPE_IDENTITY();
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-30 15:34:00', 117, 1, 783, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 1));
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-30 15:40:00', 244, 3, 0, 0, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 2));

INSERT INTO USUARI (correu, nom, contrasenya, progresJoc, rol) VALUES ('jugador047@simulacio.test', 'jugador_sim_047', '$2y$10$lI86bUIHvIPNGyQY60j4ce7z9jIUD2.oQJwuuvnZAgT/E7o8cb8Vy', 1, 'usuari');
SET @usuari = SCOPE_IDENTITY();
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-15 18:36:00', 49, 1, 851, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 1));

INSERT INTO USUARI (correu, nom, contrasenya, progresJoc, rol) VALUES ('jugador048@simulacio.test', 'jugador_sim_048', '$2y$10$lI86bUIHvIPNGyQY60j4ce7z9jIUD2.oQJwuuvnZAgT/E7o8cb8Vy', 1, 'usuari');
SET @usuari = SCOPE_IDENTITY();
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-08 09:16:00', 158, 1, 742, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 1));
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-12 09:16:00', 217, 3, 0, 0, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 2));

INSERT INTO USUARI (correu, nom, contrasenya, progresJoc, rol) VALUES ('jugador049@simulacio.test', 'jugador_sim_049', '$2y$10$lI86bUIHvIPNGyQY60j4ce7z9jIUD2.oQJwuuvnZAgT/E7o8cb8Vy', 1, 'usuari');
SET @usuari = SCOPE_IDENTITY();
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-18 09:47:00', 41, 1, 859, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 1));

INSERT INTO USUARI (correu, nom, contrasenya, progresJoc, rol) VALUES ('jugador050@simulacio.test', 'jugador_sim_050', '$2y$10$lI86bUIHvIPNGyQY60j4ce7z9jIUD2.oQJwuuvnZAgT/E7o8cb8Vy', 1, 'usuari');
SET @usuari = SCOPE_IDENTITY();
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-27 19:02:00', 55, 0, 945, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 1));

INSERT INTO USUARI (correu, nom, contrasenya, progresJoc, rol) VALUES ('jugador051@simulacio.test', 'jugador_sim_051', '$2y$10$lI86bUIHvIPNGyQY60j4ce7z9jIUD2.oQJwuuvnZAgT/E7o8cb8Vy', 1, 'usuari');
SET @usuari = SCOPE_IDENTITY();
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-22 11:15:00', 15, 0, 985, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 1));
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-22 11:20:00', 52, 0, 948, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 2));
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-22 11:25:00', 23, 3, 0, 0, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 3));

INSERT INTO USUARI (correu, nom, contrasenya, progresJoc, rol) VALUES ('jugador052@simulacio.test', 'jugador_sim_052', '$2y$10$lI86bUIHvIPNGyQY60j4ce7z9jIUD2.oQJwuuvnZAgT/E7o8cb8Vy', 1, 'usuari');
SET @usuari = SCOPE_IDENTITY();
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-05 18:44:00', 60, 0, 940, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 1));
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-05 18:54:00', 6, 3, 0, 0, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 2));

INSERT INTO USUARI (correu, nom, contrasenya, progresJoc, rol) VALUES ('jugador053@simulacio.test', 'jugador_sim_053', '$2y$10$lI86bUIHvIPNGyQY60j4ce7z9jIUD2.oQJwuuvnZAgT/E7o8cb8Vy', 1, 'usuari');
SET @usuari = SCOPE_IDENTITY();
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-24 14:04:00', 190, 0, 810, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 1));
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-25 14:04:00', 240, 3, 0, 0, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 2));

INSERT INTO USUARI (correu, nom, contrasenya, progresJoc, rol) VALUES ('jugador054@simulacio.test', 'jugador_sim_054', '$2y$10$lI86bUIHvIPNGyQY60j4ce7z9jIUD2.oQJwuuvnZAgT/E7o8cb8Vy', 1, 'usuari');
SET @usuari = SCOPE_IDENTITY();
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-08 20:33:00', 130, 2, 670, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 1));
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-08 20:43:00', 221, 0, 779, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 2));
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-08 20:51:00', 28, 3, 0, 0, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 3));

INSERT INTO USUARI (correu, nom, contrasenya, progresJoc, rol) VALUES ('jugador055@simulacio.test', 'jugador_sim_055', '$2y$10$lI86bUIHvIPNGyQY60j4ce7z9jIUD2.oQJwuuvnZAgT/E7o8cb8Vy', 1, 'usuari');
SET @usuari = SCOPE_IDENTITY();
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-18 14:11:00', 38, 1, 862, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 1));
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-24 14:11:00', 40, 0, 960, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 2));

INSERT INTO USUARI (correu, nom, contrasenya, progresJoc, rol) VALUES ('jugador056@simulacio.test', 'jugador_sim_056', '$2y$10$lI86bUIHvIPNGyQY60j4ce7z9jIUD2.oQJwuuvnZAgT/E7o8cb8Vy', 1, 'usuari');
SET @usuari = SCOPE_IDENTITY();
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-18 17:48:00', 122, 2, 678, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 1));
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-18 17:49:00', 131, 1, 769, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 2));
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-18 17:59:00', 29, 3, 0, 0, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 3));
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-18 18:05:00', 31, 1, 869, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 3));

INSERT INTO USUARI (correu, nom, contrasenya, progresJoc, rol) VALUES ('jugador057@simulacio.test', 'jugador_sim_057', '$2y$10$lI86bUIHvIPNGyQY60j4ce7z9jIUD2.oQJwuuvnZAgT/E7o8cb8Vy', 1, 'usuari');
SET @usuari = SCOPE_IDENTITY();
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-13 10:47:00', 18, 3, 0, 0, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 1));

INSERT INTO USUARI (correu, nom, contrasenya, progresJoc, rol) VALUES ('jugador058@simulacio.test', 'jugador_sim_058', '$2y$10$lI86bUIHvIPNGyQY60j4ce7z9jIUD2.oQJwuuvnZAgT/E7o8cb8Vy', 1, 'usuari');
SET @usuari = SCOPE_IDENTITY();
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-11 20:37:00', 113, 3, 0, 0, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 1));

INSERT INTO USUARI (correu, nom, contrasenya, progresJoc, rol) VALUES ('jugador059@simulacio.test', 'jugador_sim_059', '$2y$10$lI86bUIHvIPNGyQY60j4ce7z9jIUD2.oQJwuuvnZAgT/E7o8cb8Vy', 1, 'usuari');
SET @usuari = SCOPE_IDENTITY();
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-14 11:19:00', 7, 0, 993, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 1));

INSERT INTO USUARI (correu, nom, contrasenya, progresJoc, rol) VALUES ('jugador060@simulacio.test', 'jugador_sim_060', '$2y$10$lI86bUIHvIPNGyQY60j4ce7z9jIUD2.oQJwuuvnZAgT/E7o8cb8Vy', 1, 'usuari');
SET @usuari = SCOPE_IDENTITY();
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-20 13:44:00', 15, 1, 885, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 1));

INSERT INTO USUARI (correu, nom, contrasenya, progresJoc, rol) VALUES ('jugador061@simulacio.test', 'jugador_sim_061', '$2y$10$lI86bUIHvIPNGyQY60j4ce7z9jIUD2.oQJwuuvnZAgT/E7o8cb8Vy', 1, 'usuari');
SET @usuari = SCOPE_IDENTITY();
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-21 13:30:00', 37, 0, 963, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 1));
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-21 13:38:00', 11, 3, 0, 0, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 2));

INSERT INTO USUARI (correu, nom, contrasenya, progresJoc, rol) VALUES ('jugador062@simulacio.test', 'jugador_sim_062', '$2y$10$lI86bUIHvIPNGyQY60j4ce7z9jIUD2.oQJwuuvnZAgT/E7o8cb8Vy', 1, 'usuari');
SET @usuari = SCOPE_IDENTITY();
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-07 11:51:00', 12, 3, 0, 0, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 1));
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-07 11:58:00', 45, 0, 955, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 1));
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-07 12:06:00', 32, 3, 0, 0, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 2));

INSERT INTO USUARI (correu, nom, contrasenya, progresJoc, rol) VALUES ('jugador063@simulacio.test', 'jugador_sim_063', '$2y$10$lI86bUIHvIPNGyQY60j4ce7z9jIUD2.oQJwuuvnZAgT/E7o8cb8Vy', 1, 'usuari');
SET @usuari = SCOPE_IDENTITY();
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-22 20:06:00', 55, 0, 945, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 1));

INSERT INTO USUARI (correu, nom, contrasenya, progresJoc, rol) VALUES ('jugador064@simulacio.test', 'jugador_sim_064', '$2y$10$lI86bUIHvIPNGyQY60j4ce7z9jIUD2.oQJwuuvnZAgT/E7o8cb8Vy', 1, 'usuari');
SET @usuari = SCOPE_IDENTITY();
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-08 12:11:00', 42, 0, 958, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 1));
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-12 12:11:00', 42, 1, 858, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 2));
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-16 12:11:00', 23, 3, 0, 0, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 3));

INSERT INTO USUARI (correu, nom, contrasenya, progresJoc, rol) VALUES ('jugador065@simulacio.test', 'jugador_sim_065', '$2y$10$lI86bUIHvIPNGyQY60j4ce7z9jIUD2.oQJwuuvnZAgT/E7o8cb8Vy', 1, 'usuari');
SET @usuari = SCOPE_IDENTITY();
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-23 11:58:00', 24, 0, 976, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 1));

INSERT INTO USUARI (correu, nom, contrasenya, progresJoc, rol) VALUES ('jugador066@simulacio.test', 'jugador_sim_066', '$2y$10$lI86bUIHvIPNGyQY60j4ce7z9jIUD2.oQJwuuvnZAgT/E7o8cb8Vy', 1, 'usuari');
SET @usuari = SCOPE_IDENTITY();
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-22 20:52:00', 134, 1, 766, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 1));
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-25 20:52:00', 340, 1, 560, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 2));

INSERT INTO USUARI (correu, nom, contrasenya, progresJoc, rol) VALUES ('jugador067@simulacio.test', 'jugador_sim_067', '$2y$10$lI86bUIHvIPNGyQY60j4ce7z9jIUD2.oQJwuuvnZAgT/E7o8cb8Vy', 1, 'usuari');
SET @usuari = SCOPE_IDENTITY();
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-16 20:20:00', 45, 0, 955, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 1));

INSERT INTO USUARI (correu, nom, contrasenya, progresJoc, rol) VALUES ('jugador068@simulacio.test', 'jugador_sim_068', '$2y$10$lI86bUIHvIPNGyQY60j4ce7z9jIUD2.oQJwuuvnZAgT/E7o8cb8Vy', 1, 'usuari');
SET @usuari = SCOPE_IDENTITY();
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-27 19:52:00', 24, 0, 976, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 1));
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-30 19:52:00', 18, 3, 0, 0, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 2));

INSERT INTO USUARI (correu, nom, contrasenya, progresJoc, rol) VALUES ('jugador069@simulacio.test', 'jugador_sim_069', '$2y$10$lI86bUIHvIPNGyQY60j4ce7z9jIUD2.oQJwuuvnZAgT/E7o8cb8Vy', 1, 'usuari');
SET @usuari = SCOPE_IDENTITY();
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-05 16:22:00', 165, 2, 635, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 1));

INSERT INTO USUARI (correu, nom, contrasenya, progresJoc, rol) VALUES ('jugador070@simulacio.test', 'jugador_sim_070', '$2y$10$lI86bUIHvIPNGyQY60j4ce7z9jIUD2.oQJwuuvnZAgT/E7o8cb8Vy', 1, 'usuari');
SET @usuari = SCOPE_IDENTITY();
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-13 15:44:00', 38, 1, 862, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 1));
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-13 15:52:00', 16, 1, 884, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 2));

INSERT INTO USUARI (correu, nom, contrasenya, progresJoc, rol) VALUES ('jugador071@simulacio.test', 'jugador_sim_071', '$2y$10$lI86bUIHvIPNGyQY60j4ce7z9jIUD2.oQJwuuvnZAgT/E7o8cb8Vy', 1, 'usuari');
SET @usuari = SCOPE_IDENTITY();
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-30 17:52:00', 61, 2, 739, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 1));

INSERT INTO USUARI (correu, nom, contrasenya, progresJoc, rol) VALUES ('jugador072@simulacio.test', 'jugador_sim_072', '$2y$10$lI86bUIHvIPNGyQY60j4ce7z9jIUD2.oQJwuuvnZAgT/E7o8cb8Vy', 1, 'usuari');
SET @usuari = SCOPE_IDENTITY();
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-09 17:23:00', 46, 1, 854, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 1));
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-09 17:32:00', 19, 3, 0, 0, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 2));
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-09 17:33:00', 25, 3, 0, 0, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 2));

INSERT INTO USUARI (correu, nom, contrasenya, progresJoc, rol) VALUES ('jugador073@simulacio.test', 'jugador_sim_073', '$2y$10$lI86bUIHvIPNGyQY60j4ce7z9jIUD2.oQJwuuvnZAgT/E7o8cb8Vy', 1, 'usuari');
SET @usuari = SCOPE_IDENTITY();
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-20 15:05:00', 21, 3, 0, 0, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 1));

INSERT INTO USUARI (correu, nom, contrasenya, progresJoc, rol) VALUES ('jugador074@simulacio.test', 'jugador_sim_074', '$2y$10$lI86bUIHvIPNGyQY60j4ce7z9jIUD2.oQJwuuvnZAgT/E7o8cb8Vy', 1, 'usuari');
SET @usuari = SCOPE_IDENTITY();
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-23 11:31:00', 52, 1, 848, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 1));
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-23 11:39:00', 36, 0, 964, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 2));
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-28 11:39:00', 25, 3, 0, 0, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 3));

INSERT INTO USUARI (correu, nom, contrasenya, progresJoc, rol) VALUES ('jugador075@simulacio.test', 'jugador_sim_075', '$2y$10$lI86bUIHvIPNGyQY60j4ce7z9jIUD2.oQJwuuvnZAgT/E7o8cb8Vy', 1, 'usuari');
SET @usuari = SCOPE_IDENTITY();
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-13 21:32:00', 43, 3, 0, 0, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 1));

INSERT INTO USUARI (correu, nom, contrasenya, progresJoc, rol) VALUES ('jugador076@simulacio.test', 'jugador_sim_076', '$2y$10$lI86bUIHvIPNGyQY60j4ce7z9jIUD2.oQJwuuvnZAgT/E7o8cb8Vy', 1, 'usuari');
SET @usuari = SCOPE_IDENTITY();
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-30 11:28:00', 184, 2, 616, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 1));
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-30 11:34:00', 66, 3, 0, 0, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 2));

INSERT INTO USUARI (correu, nom, contrasenya, progresJoc, rol) VALUES ('jugador077@simulacio.test', 'jugador_sim_077', '$2y$10$lI86bUIHvIPNGyQY60j4ce7z9jIUD2.oQJwuuvnZAgT/E7o8cb8Vy', 1, 'usuari');
SET @usuari = SCOPE_IDENTITY();
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-30 21:26:00', 9, 1, 891, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 1));

INSERT INTO USUARI (correu, nom, contrasenya, progresJoc, rol) VALUES ('jugador078@simulacio.test', 'jugador_sim_078', '$2y$10$lI86bUIHvIPNGyQY60j4ce7z9jIUD2.oQJwuuvnZAgT/E7o8cb8Vy', 1, 'usuari');
SET @usuari = SCOPE_IDENTITY();
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-18 09:08:00', 28, 3, 0, 0, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 1));
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-22 09:08:00', 13, 1, 887, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 1));

INSERT INTO USUARI (correu, nom, contrasenya, progresJoc, rol) VALUES ('jugador079@simulacio.test', 'jugador_sim_079', '$2y$10$lI86bUIHvIPNGyQY60j4ce7z9jIUD2.oQJwuuvnZAgT/E7o8cb8Vy', 1, 'usuari');
SET @usuari = SCOPE_IDENTITY();
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-16 19:09:00', 11, 1, 889, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 1));
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-22 19:09:00', 15, 3, 0, 0, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 2));
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-22 19:15:00', 7, 3, 0, 0, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 2));

INSERT INTO USUARI (correu, nom, contrasenya, progresJoc, rol) VALUES ('jugador080@simulacio.test', 'jugador_sim_080', '$2y$10$lI86bUIHvIPNGyQY60j4ce7z9jIUD2.oQJwuuvnZAgT/E7o8cb8Vy', 1, 'usuari');
SET @usuari = SCOPE_IDENTITY();
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-23 19:58:00', 9, 3, 0, 0, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 1));

INSERT INTO USUARI (correu, nom, contrasenya, progresJoc, rol) VALUES ('jugador081@simulacio.test', 'jugador_sim_081', '$2y$10$lI86bUIHvIPNGyQY60j4ce7z9jIUD2.oQJwuuvnZAgT/E7o8cb8Vy', 1, 'usuari');
SET @usuari = SCOPE_IDENTITY();
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-27 19:45:00', 13, 1, 887, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 1));
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-27 19:46:00', 42, 1, 858, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 2));

INSERT INTO USUARI (correu, nom, contrasenya, progresJoc, rol) VALUES ('jugador082@simulacio.test', 'jugador_sim_082', '$2y$10$lI86bUIHvIPNGyQY60j4ce7z9jIUD2.oQJwuuvnZAgT/E7o8cb8Vy', 1, 'usuari');
SET @usuari = SCOPE_IDENTITY();
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-21 19:50:00', 107, 0, 893, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 1));
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-21 19:54:00', 78, 3, 0, 0, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 2));

INSERT INTO USUARI (correu, nom, contrasenya, progresJoc, rol) VALUES ('jugador083@simulacio.test', 'jugador_sim_083', '$2y$10$lI86bUIHvIPNGyQY60j4ce7z9jIUD2.oQJwuuvnZAgT/E7o8cb8Vy', 1, 'usuari');
SET @usuari = SCOPE_IDENTITY();
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-17 13:42:00', 36, 3, 0, 0, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 1));
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-19 13:42:00', 79, 1, 821, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 1));
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-19 13:49:00', 212, 1, 688, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 2));

INSERT INTO USUARI (correu, nom, contrasenya, progresJoc, rol) VALUES ('jugador084@simulacio.test', 'jugador_sim_084', '$2y$10$lI86bUIHvIPNGyQY60j4ce7z9jIUD2.oQJwuuvnZAgT/E7o8cb8Vy', 1, 'usuari');
SET @usuari = SCOPE_IDENTITY();
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-30 16:06:00', 121, 1, 779, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 1));

INSERT INTO USUARI (correu, nom, contrasenya, progresJoc, rol) VALUES ('jugador085@simulacio.test', 'jugador_sim_085', '$2y$10$lI86bUIHvIPNGyQY60j4ce7z9jIUD2.oQJwuuvnZAgT/E7o8cb8Vy', 1, 'usuari');
SET @usuari = SCOPE_IDENTITY();
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-29 19:25:00', 24, 0, 976, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 1));
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-12-02 19:25:00', 34, 1, 866, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 2));

INSERT INTO USUARI (correu, nom, contrasenya, progresJoc, rol) VALUES ('jugador086@simulacio.test', 'jugador_sim_086', '$2y$10$lI86bUIHvIPNGyQY60j4ce7z9jIUD2.oQJwuuvnZAgT/E7o8cb8Vy', 1, 'usuari');
SET @usuari = SCOPE_IDENTITY();
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-22 13:43:00', 55, 0, 945, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 1));
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-28 13:43:00', 10, 1, 890, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 2));

INSERT INTO USUARI (correu, nom, contrasenya, progresJoc, rol) VALUES ('jugador087@simulacio.test', 'jugador_sim_087', '$2y$10$lI86bUIHvIPNGyQY60j4ce7z9jIUD2.oQJwuuvnZAgT/E7o8cb8Vy', 1, 'usuari');
SET @usuari = SCOPE_IDENTITY();
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-26 11:05:00', 136, 1, 764, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 1));

INSERT INTO USUARI (correu, nom, contrasenya, progresJoc, rol) VALUES ('jugador088@simulacio.test', 'jugador_sim_088', '$2y$10$lI86bUIHvIPNGyQY60j4ce7z9jIUD2.oQJwuuvnZAgT/E7o8cb8Vy', 1, 'usuari');
SET @usuari = SCOPE_IDENTITY();
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-28 17:56:00', 30, 1, 870, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 1));
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-28 18:04:00', 42, 1, 858, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 2));
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-28 18:06:00', 180, 2, 0, 0, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 3));

INSERT INTO USUARI (correu, nom, contrasenya, progresJoc, rol) VALUES ('jugador089@simulacio.test', 'jugador_sim_089', '$2y$10$lI86bUIHvIPNGyQY60j4ce7z9jIUD2.oQJwuuvnZAgT/E7o8cb8Vy', 1, 'usuari');
SET @usuari = SCOPE_IDENTITY();
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-30 21:35:00', 154, 1, 746, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 1));

INSERT INTO USUARI (correu, nom, contrasenya, progresJoc, rol) VALUES ('jugador090@simulacio.test', 'jugador_sim_090', '$2y$10$lI86bUIHvIPNGyQY60j4ce7z9jIUD2.oQJwuuvnZAgT/E7o8cb8Vy', 1, 'usuari');
SET @usuari = SCOPE_IDENTITY();
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-17 14:43:00', 54, 1, 846, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 1));
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-18 14:43:00', 34, 1, 866, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 2));
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-18 14:45:00', 25, 3, 0, 0, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 3));

INSERT INTO USUARI (correu, nom, contrasenya, progresJoc, rol) VALUES ('jugador091@simulacio.test', 'jugador_sim_091', '$2y$10$lI86bUIHvIPNGyQY60j4ce7z9jIUD2.oQJwuuvnZAgT/E7o8cb8Vy', 1, 'usuari');
SET @usuari = SCOPE_IDENTITY();
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-07 09:02:00', 10, 3, 0, 0, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 1));

INSERT INTO USUARI (correu, nom, contrasenya, progresJoc, rol) VALUES ('jugador092@simulacio.test', 'jugador_sim_092', '$2y$10$lI86bUIHvIPNGyQY60j4ce7z9jIUD2.oQJwuuvnZAgT/E7o8cb8Vy', 1, 'usuari');
SET @usuari = SCOPE_IDENTITY();
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-15 16:23:00', 41, 3, 0, 0, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 1));

INSERT INTO USUARI (correu, nom, contrasenya, progresJoc, rol) VALUES ('jugador093@simulacio.test', 'jugador_sim_093', '$2y$10$lI86bUIHvIPNGyQY60j4ce7z9jIUD2.oQJwuuvnZAgT/E7o8cb8Vy', 1, 'usuari');
SET @usuari = SCOPE_IDENTITY();
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-16 19:06:00', 60, 1, 840, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 1));
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-16 19:12:00', 32, 0, 968, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 2));
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-16 19:18:00', 23, 3, 0, 0, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 3));

INSERT INTO USUARI (correu, nom, contrasenya, progresJoc, rol) VALUES ('jugador094@simulacio.test', 'jugador_sim_094', '$2y$10$lI86bUIHvIPNGyQY60j4ce7z9jIUD2.oQJwuuvnZAgT/E7o8cb8Vy', 1, 'usuari');
SET @usuari = SCOPE_IDENTITY();
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-06 16:05:00', 49, 0, 951, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 1));

INSERT INTO USUARI (correu, nom, contrasenya, progresJoc, rol) VALUES ('jugador095@simulacio.test', 'jugador_sim_095', '$2y$10$lI86bUIHvIPNGyQY60j4ce7z9jIUD2.oQJwuuvnZAgT/E7o8cb8Vy', 1, 'usuari');
SET @usuari = SCOPE_IDENTITY();
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-10 11:50:00', 113, 2, 687, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 1));

INSERT INTO USUARI (correu, nom, contrasenya, progresJoc, rol) VALUES ('jugador096@simulacio.test', 'jugador_sim_096', '$2y$10$lI86bUIHvIPNGyQY60j4ce7z9jIUD2.oQJwuuvnZAgT/E7o8cb8Vy', 1, 'usuari');
SET @usuari = SCOPE_IDENTITY();
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-29 12:21:00', 56, 0, 944, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 1));

INSERT INTO USUARI (correu, nom, contrasenya, progresJoc, rol) VALUES ('jugador097@simulacio.test', 'jugador_sim_097', '$2y$10$lI86bUIHvIPNGyQY60j4ce7z9jIUD2.oQJwuuvnZAgT/E7o8cb8Vy', 1, 'usuari');
SET @usuari = SCOPE_IDENTITY();
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-07 17:16:00', 58, 0, 942, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 1));

INSERT INTO USUARI (correu, nom, contrasenya, progresJoc, rol) VALUES ('jugador098@simulacio.test', 'jugador_sim_098', '$2y$10$lI86bUIHvIPNGyQY60j4ce7z9jIUD2.oQJwuuvnZAgT/E7o8cb8Vy', 1, 'usuari');
SET @usuari = SCOPE_IDENTITY();
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-28 21:15:00', 143, 1, 757, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 1));

INSERT INTO USUARI (correu, nom, contrasenya, progresJoc, rol) VALUES ('jugador099@simulacio.test', 'jugador_sim_099', '$2y$10$lI86bUIHvIPNGyQY60j4ce7z9jIUD2.oQJwuuvnZAgT/E7o8cb8Vy', 1, 'usuari');
SET @usuari = SCOPE_IDENTITY();
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-19 10:47:00', 77, 1, 823, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 1));
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-19 10:56:00', 16, 3, 0, 0, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 2));

INSERT INTO USUARI (correu, nom, contrasenya, progresJoc, rol) VALUES ('jugador100@simulacio.test', 'jugador_sim_100', '$2y$10$lI86bUIHvIPNGyQY60j4ce7z9jIUD2.oQJwuuvnZAgT/E7o8cb8Vy', 1, 'usuari');
SET @usuari = SCOPE_IDENTITY();
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-17 19:01:00', 58, 3, 0, 0, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 1));

INSERT INTO USUARI (correu, nom, contrasenya, progresJoc, rol) VALUES ('jugador101@simulacio.test', 'jugador_sim_101', '$2y$10$lI86bUIHvIPNGyQY60j4ce7z9jIUD2.oQJwuuvnZAgT/E7o8cb8Vy', 1, 'usuari');
SET @usuari = SCOPE_IDENTITY();
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-18 20:58:00', 35, 0, 965, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 1));
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-18 21:01:00', 40, 1, 860, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 2));
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-18 21:06:00', 180, 2, 0, 0, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 3));

INSERT INTO USUARI (correu, nom, contrasenya, progresJoc, rol) VALUES ('jugador102@simulacio.test', 'jugador_sim_102', '$2y$10$lI86bUIHvIPNGyQY60j4ce7z9jIUD2.oQJwuuvnZAgT/E7o8cb8Vy', 1, 'usuari');
SET @usuari = SCOPE_IDENTITY();
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-16 16:56:00', 21, 1, 879, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 1));
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-19 16:56:00', 59, 1, 841, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 2));
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-19 17:04:00', 23, 0, 977, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 3));

INSERT INTO USUARI (correu, nom, contrasenya, progresJoc, rol) VALUES ('jugador103@simulacio.test', 'jugador_sim_103', '$2y$10$lI86bUIHvIPNGyQY60j4ce7z9jIUD2.oQJwuuvnZAgT/E7o8cb8Vy', 2, 'usuari');
SET @usuari = SCOPE_IDENTITY();
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-26 20:23:00', 58, 0, 942, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 1));
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-26 20:29:00', 20, 1, 880, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 2));
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-29 20:29:00', 27, 0, 973, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 3));
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-29 20:37:00', 21, 1, 879, 1, @usuari, 2, (SELECT id FROM NIVELL WHERE id_joc = 2 AND ordreDesbloqueig = 1));
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-29 20:42:00', 78, 1, 822, 1, @usuari, 2, (SELECT id FROM NIVELL WHERE id_joc = 2 AND ordreDesbloqueig = 2));

INSERT INTO USUARI (correu, nom, contrasenya, progresJoc, rol) VALUES ('jugador104@simulacio.test', 'jugador_sim_104', '$2y$10$lI86bUIHvIPNGyQY60j4ce7z9jIUD2.oQJwuuvnZAgT/E7o8cb8Vy', 1, 'usuari');
SET @usuari = SCOPE_IDENTITY();
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-22 19:53:00', 51, 0, 949, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 1));

INSERT INTO USUARI (correu, nom, contrasenya, progresJoc, rol) VALUES ('jugador105@simulacio.test', 'jugador_sim_105', '$2y$10$lI86bUIHvIPNGyQY60j4ce7z9jIUD2.oQJwuuvnZAgT/E7o8cb8Vy', 1, 'usuari');
SET @usuari = SCOPE_IDENTITY();
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-13 14:00:00', 79, 3, 0, 0, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 1));

INSERT INTO USUARI (correu, nom, contrasenya, progresJoc, rol) VALUES ('jugador106@simulacio.test', 'jugador_sim_106', '$2y$10$lI86bUIHvIPNGyQY60j4ce7z9jIUD2.oQJwuuvnZAgT/E7o8cb8Vy', 2, 'usuari');
SET @usuari = SCOPE_IDENTITY();
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-07 20:40:00', 8, 0, 992, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 1));
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-07 20:43:00', 52, 1, 848, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 2));
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-07 20:45:00', 23, 0, 977, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 3));
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-07 20:52:00', 38, 1, 862, 1, @usuari, 2, (SELECT id FROM NIVELL WHERE id_joc = 2 AND ordreDesbloqueig = 1));

INSERT INTO USUARI (correu, nom, contrasenya, progresJoc, rol) VALUES ('jugador107@simulacio.test', 'jugador_sim_107', '$2y$10$lI86bUIHvIPNGyQY60j4ce7z9jIUD2.oQJwuuvnZAgT/E7o8cb8Vy', 1, 'usuari');
SET @usuari = SCOPE_IDENTITY();
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-14 15:07:00', 25, 1, 875, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 1));
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-14 15:11:00', 8, 3, 0, 0, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 2));

INSERT INTO USUARI (correu, nom, contrasenya, progresJoc, rol) VALUES ('jugador108@simulacio.test', 'jugador_sim_108', '$2y$10$lI86bUIHvIPNGyQY60j4ce7z9jIUD2.oQJwuuvnZAgT/E7o8cb8Vy', 1, 'usuari');
SET @usuari = SCOPE_IDENTITY();
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-09 21:08:00', 126, 0, 874, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 1));

INSERT INTO USUARI (correu, nom, contrasenya, progresJoc, rol) VALUES ('jugador109@simulacio.test', 'jugador_sim_109', '$2y$10$lI86bUIHvIPNGyQY60j4ce7z9jIUD2.oQJwuuvnZAgT/E7o8cb8Vy', 1, 'usuari');
SET @usuari = SCOPE_IDENTITY();
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-08 11:24:00', 119, 2, 681, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 1));
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-08 11:25:00', 307, 0, 693, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 2));
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-08 11:35:00', 180, 0, 0, 0, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 3));

INSERT INTO USUARI (correu, nom, contrasenya, progresJoc, rol) VALUES ('jugador110@simulacio.test', 'jugador_sim_110', '$2y$10$lI86bUIHvIPNGyQY60j4ce7z9jIUD2.oQJwuuvnZAgT/E7o8cb8Vy', 1, 'usuari');
SET @usuari = SCOPE_IDENTITY();
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-08 21:39:00', 99, 3, 0, 0, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 1));

INSERT INTO USUARI (correu, nom, contrasenya, progresJoc, rol) VALUES ('jugador111@simulacio.test', 'jugador_sim_111', '$2y$10$lI86bUIHvIPNGyQY60j4ce7z9jIUD2.oQJwuuvnZAgT/E7o8cb8Vy', 1, 'usuari');
SET @usuari = SCOPE_IDENTITY();
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-10 15:37:00', 32, 1, 868, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 1));
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-12 15:37:00', 9, 3, 0, 0, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 2));

INSERT INTO USUARI (correu, nom, contrasenya, progresJoc, rol) VALUES ('jugador112@simulacio.test', 'jugador_sim_112', '$2y$10$lI86bUIHvIPNGyQY60j4ce7z9jIUD2.oQJwuuvnZAgT/E7o8cb8Vy', 1, 'usuari');
SET @usuari = SCOPE_IDENTITY();
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-19 17:12:00', 56, 0, 944, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 1));

INSERT INTO USUARI (correu, nom, contrasenya, progresJoc, rol) VALUES ('jugador113@simulacio.test', 'jugador_sim_113', '$2y$10$lI86bUIHvIPNGyQY60j4ce7z9jIUD2.oQJwuuvnZAgT/E7o8cb8Vy', 1, 'usuari');
SET @usuari = SCOPE_IDENTITY();
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-11 12:11:00', 45, 0, 955, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 1));

INSERT INTO USUARI (correu, nom, contrasenya, progresJoc, rol) VALUES ('jugador114@simulacio.test', 'jugador_sim_114', '$2y$10$lI86bUIHvIPNGyQY60j4ce7z9jIUD2.oQJwuuvnZAgT/E7o8cb8Vy', 1, 'usuari');
SET @usuari = SCOPE_IDENTITY();
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-17 21:36:00', 175, 2, 625, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 1));
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-20 21:36:00', 245, 0, 755, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 2));
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-20 21:41:00', 32, 2, 768, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 3));

INSERT INTO USUARI (correu, nom, contrasenya, progresJoc, rol) VALUES ('jugador115@simulacio.test', 'jugador_sim_115', '$2y$10$lI86bUIHvIPNGyQY60j4ce7z9jIUD2.oQJwuuvnZAgT/E7o8cb8Vy', 1, 'usuari');
SET @usuari = SCOPE_IDENTITY();
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-17 09:03:00', 26, 3, 0, 0, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 1));

INSERT INTO USUARI (correu, nom, contrasenya, progresJoc, rol) VALUES ('jugador116@simulacio.test', 'jugador_sim_116', '$2y$10$lI86bUIHvIPNGyQY60j4ce7z9jIUD2.oQJwuuvnZAgT/E7o8cb8Vy', 1, 'usuari');
SET @usuari = SCOPE_IDENTITY();
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-22 18:32:00', 31, 0, 969, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 1));
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-28 18:32:00', 29, 1, 871, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 2));
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-12-02 18:32:00', 23, 3, 0, 0, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 3));

INSERT INTO USUARI (correu, nom, contrasenya, progresJoc, rol) VALUES ('jugador117@simulacio.test', 'jugador_sim_117', '$2y$10$lI86bUIHvIPNGyQY60j4ce7z9jIUD2.oQJwuuvnZAgT/E7o8cb8Vy', 1, 'usuari');
SET @usuari = SCOPE_IDENTITY();
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-04 12:45:00', 23, 3, 0, 0, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 1));

INSERT INTO USUARI (correu, nom, contrasenya, progresJoc, rol) VALUES ('jugador118@simulacio.test', 'jugador_sim_118', '$2y$10$lI86bUIHvIPNGyQY60j4ce7z9jIUD2.oQJwuuvnZAgT/E7o8cb8Vy', 1, 'usuari');
SET @usuari = SCOPE_IDENTITY();
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-14 14:58:00', 25, 1, 875, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 1));
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-14 15:04:00', 13, 1, 887, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 2));

INSERT INTO USUARI (correu, nom, contrasenya, progresJoc, rol) VALUES ('jugador119@simulacio.test', 'jugador_sim_119', '$2y$10$lI86bUIHvIPNGyQY60j4ce7z9jIUD2.oQJwuuvnZAgT/E7o8cb8Vy', 1, 'usuari');
SET @usuari = SCOPE_IDENTITY();
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-13 10:37:00', 49, 1, 851, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 1));
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-19 10:37:00', 55, 0, 945, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 2));
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-19 10:43:00', 23, 3, 0, 0, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 3));

INSERT INTO USUARI (correu, nom, contrasenya, progresJoc, rol) VALUES ('jugador120@simulacio.test', 'jugador_sim_120', '$2y$10$lI86bUIHvIPNGyQY60j4ce7z9jIUD2.oQJwuuvnZAgT/E7o8cb8Vy', 1, 'usuari');
SET @usuari = SCOPE_IDENTITY();
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-19 14:01:00', 153, 0, 847, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 1));
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-21 14:01:00', 44, 3, 0, 0, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 2));

INSERT INTO USUARI (correu, nom, contrasenya, progresJoc, rol) VALUES ('jugador121@simulacio.test', 'jugador_sim_121', '$2y$10$lI86bUIHvIPNGyQY60j4ce7z9jIUD2.oQJwuuvnZAgT/E7o8cb8Vy', 1, 'usuari');
SET @usuari = SCOPE_IDENTITY();
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-19 21:34:00', 60, 0, 940, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 1));
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-24 21:34:00', 21, 0, 979, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 2));

INSERT INTO USUARI (correu, nom, contrasenya, progresJoc, rol) VALUES ('jugador122@simulacio.test', 'jugador_sim_122', '$2y$10$lI86bUIHvIPNGyQY60j4ce7z9jIUD2.oQJwuuvnZAgT/E7o8cb8Vy', 1, 'usuari');
SET @usuari = SCOPE_IDENTITY();
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-26 16:02:00', 33, 0, 967, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 1));
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-26 16:10:00', 34, 1, 866, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 2));
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-28 16:10:00', 24, 3, 0, 0, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 3));

INSERT INTO USUARI (correu, nom, contrasenya, progresJoc, rol) VALUES ('jugador123@simulacio.test', 'jugador_sim_123', '$2y$10$lI86bUIHvIPNGyQY60j4ce7z9jIUD2.oQJwuuvnZAgT/E7o8cb8Vy', 1, 'usuari');
SET @usuari = SCOPE_IDENTITY();
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-27 15:32:00', 58, 3, 0, 0, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 1));
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-27 15:37:00', 74, 1, 826, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 1));
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-27 15:46:00', 147, 0, 853, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 2));

INSERT INTO USUARI (correu, nom, contrasenya, progresJoc, rol) VALUES ('jugador124@simulacio.test', 'jugador_sim_124', '$2y$10$lI86bUIHvIPNGyQY60j4ce7z9jIUD2.oQJwuuvnZAgT/E7o8cb8Vy', 1, 'usuari');
SET @usuari = SCOPE_IDENTITY();
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-29 15:05:00', 21, 1, 879, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 1));
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-29 15:12:00', 69, 1, 831, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 2));
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-29 15:13:00', 25, 3, 0, 0, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 3));

INSERT INTO USUARI (correu, nom, contrasenya, progresJoc, rol) VALUES ('jugador125@simulacio.test', 'jugador_sim_125', '$2y$10$lI86bUIHvIPNGyQY60j4ce7z9jIUD2.oQJwuuvnZAgT/E7o8cb8Vy', 1, 'usuari');
SET @usuari = SCOPE_IDENTITY();
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-07 09:18:00', 60, 0, 940, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 1));
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-07 09:28:00', 5, 3, 0, 0, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 2));

INSERT INTO USUARI (correu, nom, contrasenya, progresJoc, rol) VALUES ('jugador126@simulacio.test', 'jugador_sim_126', '$2y$10$lI86bUIHvIPNGyQY60j4ce7z9jIUD2.oQJwuuvnZAgT/E7o8cb8Vy', 1, 'usuari');
SET @usuari = SCOPE_IDENTITY();
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-20 20:38:00', 40, 1, 860, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 1));

INSERT INTO USUARI (correu, nom, contrasenya, progresJoc, rol) VALUES ('jugador127@simulacio.test', 'jugador_sim_127', '$2y$10$lI86bUIHvIPNGyQY60j4ce7z9jIUD2.oQJwuuvnZAgT/E7o8cb8Vy', 1, 'usuari');
SET @usuari = SCOPE_IDENTITY();
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-04 12:26:00', 47, 1, 853, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 1));

INSERT INTO USUARI (correu, nom, contrasenya, progresJoc, rol) VALUES ('jugador128@simulacio.test', 'jugador_sim_128', '$2y$10$lI86bUIHvIPNGyQY60j4ce7z9jIUD2.oQJwuuvnZAgT/E7o8cb8Vy', 1, 'usuari');
SET @usuari = SCOPE_IDENTITY();
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-22 17:01:00', 192, 2, 608, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 1));

INSERT INTO USUARI (correu, nom, contrasenya, progresJoc, rol) VALUES ('jugador129@simulacio.test', 'jugador_sim_129', '$2y$10$lI86bUIHvIPNGyQY60j4ce7z9jIUD2.oQJwuuvnZAgT/E7o8cb8Vy', 1, 'usuari');
SET @usuari = SCOPE_IDENTITY();
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-03 18:22:00', 122, 0, 878, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 1));
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-03 18:28:00', 74, 3, 0, 0, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 2));

INSERT INTO USUARI (correu, nom, contrasenya, progresJoc, rol) VALUES ('jugador130@simulacio.test', 'jugador_sim_130', '$2y$10$lI86bUIHvIPNGyQY60j4ce7z9jIUD2.oQJwuuvnZAgT/E7o8cb8Vy', 1, 'usuari');
SET @usuari = SCOPE_IDENTITY();
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-15 16:02:00', 47, 1, 853, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 1));

INSERT INTO USUARI (correu, nom, contrasenya, progresJoc, rol) VALUES ('jugador131@simulacio.test', 'jugador_sim_131', '$2y$10$lI86bUIHvIPNGyQY60j4ce7z9jIUD2.oQJwuuvnZAgT/E7o8cb8Vy', 2, 'usuari');
SET @usuari = SCOPE_IDENTITY();
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-14 21:04:00', 29, 0, 971, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 1));
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-17 21:04:00', 22, 1, 878, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 2));
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-17 21:12:00', 28, 0, 972, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 3));
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-17 21:20:00', 9, 0, 991, 1, @usuari, 2, (SELECT id FROM NIVELL WHERE id_joc = 2 AND ordreDesbloqueig = 1));
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-20 21:20:00', 44, 1, 856, 1, @usuari, 2, (SELECT id FROM NIVELL WHERE id_joc = 2 AND ordreDesbloqueig = 2));

INSERT INTO USUARI (correu, nom, contrasenya, progresJoc, rol) VALUES ('jugador132@simulacio.test', 'jugador_sim_132', '$2y$10$lI86bUIHvIPNGyQY60j4ce7z9jIUD2.oQJwuuvnZAgT/E7o8cb8Vy', 1, 'usuari');
SET @usuari = SCOPE_IDENTITY();
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-12 14:55:00', 56, 1, 844, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 1));

INSERT INTO USUARI (correu, nom, contrasenya, progresJoc, rol) VALUES ('jugador133@simulacio.test', 'jugador_sim_133', '$2y$10$lI86bUIHvIPNGyQY60j4ce7z9jIUD2.oQJwuuvnZAgT/E7o8cb8Vy', 1, 'usuari');
SET @usuari = SCOPE_IDENTITY();
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-16 15:47:00', 105, 3, 0, 0, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 1));

INSERT INTO USUARI (correu, nom, contrasenya, progresJoc, rol) VALUES ('jugador134@simulacio.test', 'jugador_sim_134', '$2y$10$lI86bUIHvIPNGyQY60j4ce7z9jIUD2.oQJwuuvnZAgT/E7o8cb8Vy', 1, 'usuari');
SET @usuari = SCOPE_IDENTITY();
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-18 20:31:00', 23, 3, 0, 0, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 1));

INSERT INTO USUARI (correu, nom, contrasenya, progresJoc, rol) VALUES ('jugador135@simulacio.test', 'jugador_sim_135', '$2y$10$lI86bUIHvIPNGyQY60j4ce7z9jIUD2.oQJwuuvnZAgT/E7o8cb8Vy', 1, 'usuari');
SET @usuari = SCOPE_IDENTITY();
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-26 15:05:00', 34, 0, 966, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 1));
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-26 15:07:00', 46, 1, 854, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 2));
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-28 15:07:00', 28, 1, 872, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 3));

INSERT INTO USUARI (correu, nom, contrasenya, progresJoc, rol) VALUES ('jugador136@simulacio.test', 'jugador_sim_136', '$2y$10$lI86bUIHvIPNGyQY60j4ce7z9jIUD2.oQJwuuvnZAgT/E7o8cb8Vy', 1, 'usuari');
SET @usuari = SCOPE_IDENTITY();
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-22 15:17:00', 75, 2, 725, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 1));

INSERT INTO USUARI (correu, nom, contrasenya, progresJoc, rol) VALUES ('jugador137@simulacio.test', 'jugador_sim_137', '$2y$10$lI86bUIHvIPNGyQY60j4ce7z9jIUD2.oQJwuuvnZAgT/E7o8cb8Vy', 1, 'usuari');
SET @usuari = SCOPE_IDENTITY();
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-03 11:54:00', 45, 1, 855, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 1));

INSERT INTO USUARI (correu, nom, contrasenya, progresJoc, rol) VALUES ('jugador138@simulacio.test', 'jugador_sim_138', '$2y$10$lI86bUIHvIPNGyQY60j4ce7z9jIUD2.oQJwuuvnZAgT/E7o8cb8Vy', 1, 'usuari');
SET @usuari = SCOPE_IDENTITY();
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-10 21:41:00', 30, 0, 970, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 1));
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-13 21:41:00', 52, 0, 948, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 2));
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-13 21:48:00', 180, 0, 0, 0, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 3));

INSERT INTO USUARI (correu, nom, contrasenya, progresJoc, rol) VALUES ('jugador139@simulacio.test', 'jugador_sim_139', '$2y$10$lI86bUIHvIPNGyQY60j4ce7z9jIUD2.oQJwuuvnZAgT/E7o8cb8Vy', 1, 'usuari');
SET @usuari = SCOPE_IDENTITY();
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-18 17:24:00', 42, 1, 858, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 1));
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-18 17:34:00', 41, 1, 859, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 2));

INSERT INTO USUARI (correu, nom, contrasenya, progresJoc, rol) VALUES ('jugador140@simulacio.test', 'jugador_sim_140', '$2y$10$lI86bUIHvIPNGyQY60j4ce7z9jIUD2.oQJwuuvnZAgT/E7o8cb8Vy', 1, 'usuari');
SET @usuari = SCOPE_IDENTITY();
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-30 10:28:00', 18, 1, 882, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 1));

INSERT INTO USUARI (correu, nom, contrasenya, progresJoc, rol) VALUES ('jugador141@simulacio.test', 'jugador_sim_141', '$2y$10$lI86bUIHvIPNGyQY60j4ce7z9jIUD2.oQJwuuvnZAgT/E7o8cb8Vy', 1, 'usuari');
SET @usuari = SCOPE_IDENTITY();
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-25 10:35:00', 47, 3, 0, 0, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 1));

INSERT INTO USUARI (correu, nom, contrasenya, progresJoc, rol) VALUES ('jugador142@simulacio.test', 'jugador_sim_142', '$2y$10$lI86bUIHvIPNGyQY60j4ce7z9jIUD2.oQJwuuvnZAgT/E7o8cb8Vy', 1, 'usuari');
SET @usuari = SCOPE_IDENTITY();
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-28 14:32:00', 21, 0, 979, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 1));
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-28 14:40:00', 8, 1, 892, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 2));
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-30 14:40:00', 180, 1, 0, 0, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 3));

INSERT INTO USUARI (correu, nom, contrasenya, progresJoc, rol) VALUES ('jugador143@simulacio.test', 'jugador_sim_143', '$2y$10$lI86bUIHvIPNGyQY60j4ce7z9jIUD2.oQJwuuvnZAgT/E7o8cb8Vy', 1, 'usuari');
SET @usuari = SCOPE_IDENTITY();
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-27 15:52:00', 79, 1, 821, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 1));
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-27 16:01:00', 260, 2, 540, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 2));
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-27 16:04:00', 24, 3, 0, 0, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 3));

INSERT INTO USUARI (correu, nom, contrasenya, progresJoc, rol) VALUES ('jugador144@simulacio.test', 'jugador_sim_144', '$2y$10$lI86bUIHvIPNGyQY60j4ce7z9jIUD2.oQJwuuvnZAgT/E7o8cb8Vy', 1, 'usuari');
SET @usuari = SCOPE_IDENTITY();
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-08 11:20:00', 118, 2, 682, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 1));
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-11 11:20:00', 146, 3, 0, 0, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 2));

INSERT INTO USUARI (correu, nom, contrasenya, progresJoc, rol) VALUES ('jugador145@simulacio.test', 'jugador_sim_145', '$2y$10$lI86bUIHvIPNGyQY60j4ce7z9jIUD2.oQJwuuvnZAgT/E7o8cb8Vy', 1, 'usuari');
SET @usuari = SCOPE_IDENTITY();
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-22 17:05:00', 189, 2, 611, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 1));
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-22 17:15:00', 149, 3, 0, 0, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 2));

INSERT INTO USUARI (correu, nom, contrasenya, progresJoc, rol) VALUES ('jugador146@simulacio.test', 'jugador_sim_146', '$2y$10$lI86bUIHvIPNGyQY60j4ce7z9jIUD2.oQJwuuvnZAgT/E7o8cb8Vy', 1, 'usuari');
SET @usuari = SCOPE_IDENTITY();
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-05 09:41:00', 56, 0, 944, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 1));
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-05 09:42:00', 42, 3, 0, 0, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 2));

INSERT INTO USUARI (correu, nom, contrasenya, progresJoc, rol) VALUES ('jugador147@simulacio.test', 'jugador_sim_147', '$2y$10$lI86bUIHvIPNGyQY60j4ce7z9jIUD2.oQJwuuvnZAgT/E7o8cb8Vy', 1, 'usuari');
SET @usuari = SCOPE_IDENTITY();
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-18 12:51:00', 164, 0, 836, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 1));
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-18 12:58:00', 331, 1, 569, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 2));
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-18 13:04:00', 180, 1, 0, 0, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 3));

INSERT INTO USUARI (correu, nom, contrasenya, progresJoc, rol) VALUES ('jugador148@simulacio.test', 'jugador_sim_148', '$2y$10$lI86bUIHvIPNGyQY60j4ce7z9jIUD2.oQJwuuvnZAgT/E7o8cb8Vy', 1, 'usuari');
SET @usuari = SCOPE_IDENTITY();
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-13 12:29:00', 14, 0, 986, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 1));

INSERT INTO USUARI (correu, nom, contrasenya, progresJoc, rol) VALUES ('jugador149@simulacio.test', 'jugador_sim_149', '$2y$10$lI86bUIHvIPNGyQY60j4ce7z9jIUD2.oQJwuuvnZAgT/E7o8cb8Vy', 2, 'usuari');
SET @usuari = SCOPE_IDENTITY();
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-12 15:55:00', 46, 0, 954, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 1));
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-18 15:55:00', 45, 0, 955, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 2));
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-18 16:03:00', 25, 0, 975, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 3));
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-18 16:07:00', 20, 0, 980, 1, @usuari, 2, (SELECT id FROM NIVELL WHERE id_joc = 2 AND ordreDesbloqueig = 1));

INSERT INTO USUARI (correu, nom, contrasenya, progresJoc, rol) VALUES ('jugador150@simulacio.test', 'jugador_sim_150', '$2y$10$lI86bUIHvIPNGyQY60j4ce7z9jIUD2.oQJwuuvnZAgT/E7o8cb8Vy', 1, 'usuari');
SET @usuari = SCOPE_IDENTITY();
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-22 19:43:00', 181, 0, 819, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 1));
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-22 19:48:00', 192, 3, 0, 0, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 2));

INSERT INTO USUARI (correu, nom, contrasenya, progresJoc, rol) VALUES ('jugador151@simulacio.test', 'jugador_sim_151', '$2y$10$lI86bUIHvIPNGyQY60j4ce7z9jIUD2.oQJwuuvnZAgT/E7o8cb8Vy', 1, 'usuari');
SET @usuari = SCOPE_IDENTITY();
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-21 17:12:00', 30, 0, 970, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 1));
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-21 17:21:00', 12, 3, 0, 0, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 2));

INSERT INTO USUARI (correu, nom, contrasenya, progresJoc, rol) VALUES ('jugador152@simulacio.test', 'jugador_sim_152', '$2y$10$lI86bUIHvIPNGyQY60j4ce7z9jIUD2.oQJwuuvnZAgT/E7o8cb8Vy', 1, 'usuari');
SET @usuari = SCOPE_IDENTITY();
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-15 14:50:00', 28, 1, 872, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 1));
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-15 14:59:00', 56, 0, 944, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 2));

INSERT INTO USUARI (correu, nom, contrasenya, progresJoc, rol) VALUES ('jugador153@simulacio.test', 'jugador_sim_153', '$2y$10$lI86bUIHvIPNGyQY60j4ce7z9jIUD2.oQJwuuvnZAgT/E7o8cb8Vy', 1, 'usuari');
SET @usuari = SCOPE_IDENTITY();
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-28 16:33:00', 177, 2, 623, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 1));

INSERT INTO USUARI (correu, nom, contrasenya, progresJoc, rol) VALUES ('jugador154@simulacio.test', 'jugador_sim_154', '$2y$10$lI86bUIHvIPNGyQY60j4ce7z9jIUD2.oQJwuuvnZAgT/E7o8cb8Vy', 1, 'usuari');
SET @usuari = SCOPE_IDENTITY();
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-08 15:39:00', 137, 2, 663, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 1));
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-08 15:49:00', 237, 0, 763, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 2));
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-12 15:49:00', 23, 3, 0, 0, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 3));

INSERT INTO USUARI (correu, nom, contrasenya, progresJoc, rol) VALUES ('jugador155@simulacio.test', 'jugador_sim_155', '$2y$10$lI86bUIHvIPNGyQY60j4ce7z9jIUD2.oQJwuuvnZAgT/E7o8cb8Vy', 1, 'usuari');
SET @usuari = SCOPE_IDENTITY();
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-23 21:49:00', 81, 3, 0, 0, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 1));

INSERT INTO USUARI (correu, nom, contrasenya, progresJoc, rol) VALUES ('jugador156@simulacio.test', 'jugador_sim_156', '$2y$10$lI86bUIHvIPNGyQY60j4ce7z9jIUD2.oQJwuuvnZAgT/E7o8cb8Vy', 1, 'usuari');
SET @usuari = SCOPE_IDENTITY();
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-07 19:15:00', 69, 2, 731, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 1));

INSERT INTO USUARI (correu, nom, contrasenya, progresJoc, rol) VALUES ('jugador157@simulacio.test', 'jugador_sim_157', '$2y$10$lI86bUIHvIPNGyQY60j4ce7z9jIUD2.oQJwuuvnZAgT/E7o8cb8Vy', 3, 'usuari');
SET @usuari = SCOPE_IDENTITY();
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-17 14:26:00', 16, 0, 984, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 1));
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-21 14:26:00', 12, 0, 988, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 2));
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-25 14:26:00', 27, 0, 973, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 3));
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-25 14:35:00', 29, 1, 871, 1, @usuari, 2, (SELECT id FROM NIVELL WHERE id_joc = 2 AND ordreDesbloqueig = 1));
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-25 14:39:00', 40, 0, 960, 1, @usuari, 2, (SELECT id FROM NIVELL WHERE id_joc = 2 AND ordreDesbloqueig = 2));
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-28 14:39:00', 28, 1, 872, 1, @usuari, 2, (SELECT id FROM NIVELL WHERE id_joc = 2 AND ordreDesbloqueig = 3));
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-28 14:44:00', 25, 1, 875, 1, @usuari, 3, (SELECT id FROM NIVELL WHERE id_joc = 3 AND ordreDesbloqueig = 1));
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-28 14:50:00', 23, 1, 877, 1, @usuari, 3, (SELECT id FROM NIVELL WHERE id_joc = 3 AND ordreDesbloqueig = 2));

INSERT INTO USUARI (correu, nom, contrasenya, progresJoc, rol) VALUES ('jugador158@simulacio.test', 'jugador_sim_158', '$2y$10$lI86bUIHvIPNGyQY60j4ce7z9jIUD2.oQJwuuvnZAgT/E7o8cb8Vy', 1, 'usuari');
SET @usuari = SCOPE_IDENTITY();
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-26 16:13:00', 41, 3, 0, 0, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 1));
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-28 16:13:00', 88, 2, 712, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 1));

INSERT INTO USUARI (correu, nom, contrasenya, progresJoc, rol) VALUES ('jugador159@simulacio.test', 'jugador_sim_159', '$2y$10$lI86bUIHvIPNGyQY60j4ce7z9jIUD2.oQJwuuvnZAgT/E7o8cb8Vy', 1, 'usuari');
SET @usuari = SCOPE_IDENTITY();
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-24 17:14:00', 47, 0, 953, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 1));
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-25 17:14:00', 22, 0, 978, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 2));
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-29 17:14:00', 25, 3, 0, 0, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 3));

INSERT INTO USUARI (correu, nom, contrasenya, progresJoc, rol) VALUES ('jugador160@simulacio.test', 'jugador_sim_160', '$2y$10$lI86bUIHvIPNGyQY60j4ce7z9jIUD2.oQJwuuvnZAgT/E7o8cb8Vy', 2, 'usuari');
SET @usuari = SCOPE_IDENTITY();
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-27 10:41:00', 43, 0, 957, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 1));
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-27 10:44:00', 8, 3, 0, 0, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 2));
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-27 10:49:00', 9, 0, 991, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 2));
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-27 10:57:00', 180, 0, 0, 0, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 3));
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-27 11:01:00', 23, 1, 877, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 3));
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-28 11:01:00', 54, 1, 846, 1, @usuari, 2, (SELECT id FROM NIVELL WHERE id_joc = 2 AND ordreDesbloqueig = 1));
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-30 11:01:00', 56, 3, 0, 0, @usuari, 2, (SELECT id FROM NIVELL WHERE id_joc = 2 AND ordreDesbloqueig = 2));
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-30 11:03:00', 56, 0, 944, 1, @usuari, 2, (SELECT id FROM NIVELL WHERE id_joc = 2 AND ordreDesbloqueig = 2));

INSERT INTO USUARI (correu, nom, contrasenya, progresJoc, rol) VALUES ('jugador161@simulacio.test', 'jugador_sim_161', '$2y$10$lI86bUIHvIPNGyQY60j4ce7z9jIUD2.oQJwuuvnZAgT/E7o8cb8Vy', 1, 'usuari');
SET @usuari = SCOPE_IDENTITY();
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-11 15:15:00', 35, 1, 865, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 1));
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-12 15:15:00', 38, 0, 962, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 2));

INSERT INTO USUARI (correu, nom, contrasenya, progresJoc, rol) VALUES ('jugador162@simulacio.test', 'jugador_sim_162', '$2y$10$lI86bUIHvIPNGyQY60j4ce7z9jIUD2.oQJwuuvnZAgT/E7o8cb8Vy', 1, 'usuari');
SET @usuari = SCOPE_IDENTITY();
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-17 13:10:00', 32, 1, 868, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 1));
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-17 13:15:00', 52, 0, 948, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 2));
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-17 13:23:00', 180, 2, 0, 0, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 3));

INSERT INTO USUARI (correu, nom, contrasenya, progresJoc, rol) VALUES ('jugador163@simulacio.test', 'jugador_sim_163', '$2y$10$lI86bUIHvIPNGyQY60j4ce7z9jIUD2.oQJwuuvnZAgT/E7o8cb8Vy', 1, 'usuari');
SET @usuari = SCOPE_IDENTITY();
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-27 17:51:00', 94, 3, 0, 0, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 1));

INSERT INTO USUARI (correu, nom, contrasenya, progresJoc, rol) VALUES ('jugador164@simulacio.test', 'jugador_sim_164', '$2y$10$lI86bUIHvIPNGyQY60j4ce7z9jIUD2.oQJwuuvnZAgT/E7o8cb8Vy', 1, 'usuari');
SET @usuari = SCOPE_IDENTITY();
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-19 16:33:00', 52, 0, 948, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 1));

INSERT INTO USUARI (correu, nom, contrasenya, progresJoc, rol) VALUES ('jugador165@simulacio.test', 'jugador_sim_165', '$2y$10$lI86bUIHvIPNGyQY60j4ce7z9jIUD2.oQJwuuvnZAgT/E7o8cb8Vy', 1, 'usuari');
SET @usuari = SCOPE_IDENTITY();
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-21 17:09:00', 17, 1, 883, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 1));

INSERT INTO USUARI (correu, nom, contrasenya, progresJoc, rol) VALUES ('jugador166@simulacio.test', 'jugador_sim_166', '$2y$10$lI86bUIHvIPNGyQY60j4ce7z9jIUD2.oQJwuuvnZAgT/E7o8cb8Vy', 2, 'usuari');
SET @usuari = SCOPE_IDENTITY();
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-25 18:31:00', 12, 1, 888, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 1));
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-25 18:40:00', 58, 0, 942, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 2));
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-28 18:40:00', 28, 1, 872, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 3));

INSERT INTO USUARI (correu, nom, contrasenya, progresJoc, rol) VALUES ('jugador167@simulacio.test', 'jugador_sim_167', '$2y$10$lI86bUIHvIPNGyQY60j4ce7z9jIUD2.oQJwuuvnZAgT/E7o8cb8Vy', 1, 'usuari');
SET @usuari = SCOPE_IDENTITY();
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-04 15:22:00', 51, 0, 949, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 1));
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-04 15:30:00', 9, 0, 991, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 2));
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-10 15:30:00', 180, 1, 0, 0, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 3));

INSERT INTO USUARI (correu, nom, contrasenya, progresJoc, rol) VALUES ('jugador168@simulacio.test', 'jugador_sim_168', '$2y$10$lI86bUIHvIPNGyQY60j4ce7z9jIUD2.oQJwuuvnZAgT/E7o8cb8Vy', 1, 'usuari');
SET @usuari = SCOPE_IDENTITY();
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-15 10:43:00', 95, 1, 805, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 1));

INSERT INTO USUARI (correu, nom, contrasenya, progresJoc, rol) VALUES ('jugador169@simulacio.test', 'jugador_sim_169', '$2y$10$lI86bUIHvIPNGyQY60j4ce7z9jIUD2.oQJwuuvnZAgT/E7o8cb8Vy', 1, 'usuari');
SET @usuari = SCOPE_IDENTITY();
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-19 11:46:00', 103, 3, 0, 0, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 1));

INSERT INTO USUARI (correu, nom, contrasenya, progresJoc, rol) VALUES ('jugador170@simulacio.test', 'jugador_sim_170', '$2y$10$lI86bUIHvIPNGyQY60j4ce7z9jIUD2.oQJwuuvnZAgT/E7o8cb8Vy', 1, 'usuari');
SET @usuari = SCOPE_IDENTITY();
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-17 19:46:00', 169, 0, 831, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 1));

INSERT INTO USUARI (correu, nom, contrasenya, progresJoc, rol) VALUES ('jugador171@simulacio.test', 'jugador_sim_171', '$2y$10$lI86bUIHvIPNGyQY60j4ce7z9jIUD2.oQJwuuvnZAgT/E7o8cb8Vy', 1, 'usuari');
SET @usuari = SCOPE_IDENTITY();
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-07 13:12:00', 89, 2, 711, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 1));

INSERT INTO USUARI (correu, nom, contrasenya, progresJoc, rol) VALUES ('jugador172@simulacio.test', 'jugador_sim_172', '$2y$10$lI86bUIHvIPNGyQY60j4ce7z9jIUD2.oQJwuuvnZAgT/E7o8cb8Vy', 1, 'usuari');
SET @usuari = SCOPE_IDENTITY();
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-10 12:04:00', 13, 1, 887, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 1));
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-11 12:04:00', 36, 1, 864, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 2));
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-11 12:05:00', 180, 2, 0, 0, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 3));

INSERT INTO USUARI (correu, nom, contrasenya, progresJoc, rol) VALUES ('jugador173@simulacio.test', 'jugador_sim_173', '$2y$10$lI86bUIHvIPNGyQY60j4ce7z9jIUD2.oQJwuuvnZAgT/E7o8cb8Vy', 1, 'usuari');
SET @usuari = SCOPE_IDENTITY();
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-10 13:56:00', 73, 3, 0, 0, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 1));

INSERT INTO USUARI (correu, nom, contrasenya, progresJoc, rol) VALUES ('jugador174@simulacio.test', 'jugador_sim_174', '$2y$10$lI86bUIHvIPNGyQY60j4ce7z9jIUD2.oQJwuuvnZAgT/E7o8cb8Vy', 1, 'usuari');
SET @usuari = SCOPE_IDENTITY();
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-11 09:35:00', 105, 1, 795, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 1));
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-11 09:41:00', 168, 3, 0, 0, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 2));

INSERT INTO USUARI (correu, nom, contrasenya, progresJoc, rol) VALUES ('jugador175@simulacio.test', 'jugador_sim_175', '$2y$10$lI86bUIHvIPNGyQY60j4ce7z9jIUD2.oQJwuuvnZAgT/E7o8cb8Vy', 1, 'usuari');
SET @usuari = SCOPE_IDENTITY();
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-07 13:24:00', 67, 3, 0, 0, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 1));

INSERT INTO USUARI (correu, nom, contrasenya, progresJoc, rol) VALUES ('jugador176@simulacio.test', 'jugador_sim_176', '$2y$10$lI86bUIHvIPNGyQY60j4ce7z9jIUD2.oQJwuuvnZAgT/E7o8cb8Vy', 1, 'usuari');
SET @usuari = SCOPE_IDENTITY();
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-12 20:09:00', 58, 0, 942, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 1));
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-17 20:09:00', 72, 0, 928, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 2));

INSERT INTO USUARI (correu, nom, contrasenya, progresJoc, rol) VALUES ('jugador177@simulacio.test', 'jugador_sim_177', '$2y$10$lI86bUIHvIPNGyQY60j4ce7z9jIUD2.oQJwuuvnZAgT/E7o8cb8Vy', 1, 'usuari');
SET @usuari = SCOPE_IDENTITY();
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-23 10:59:00', 30, 3, 0, 0, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 1));

INSERT INTO USUARI (correu, nom, contrasenya, progresJoc, rol) VALUES ('jugador178@simulacio.test', 'jugador_sim_178', '$2y$10$lI86bUIHvIPNGyQY60j4ce7z9jIUD2.oQJwuuvnZAgT/E7o8cb8Vy', 1, 'usuari');
SET @usuari = SCOPE_IDENTITY();
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-04 13:24:00', 50, 0, 950, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 1));
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-04 13:34:00', 76, 0, 924, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 2));
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-04 13:35:00', 23, 3, 0, 0, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 3));

INSERT INTO USUARI (correu, nom, contrasenya, progresJoc, rol) VALUES ('jugador179@simulacio.test', 'jugador_sim_179', '$2y$10$lI86bUIHvIPNGyQY60j4ce7z9jIUD2.oQJwuuvnZAgT/E7o8cb8Vy', 1, 'usuari');
SET @usuari = SCOPE_IDENTITY();
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-10 20:38:00', 113, 0, 887, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 1));
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-14 20:38:00', 322, 1, 578, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 2));
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-14 20:46:00', 31, 2, 769, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 3));

INSERT INTO USUARI (correu, nom, contrasenya, progresJoc, rol) VALUES ('jugador180@simulacio.test', 'jugador_sim_180', '$2y$10$lI86bUIHvIPNGyQY60j4ce7z9jIUD2.oQJwuuvnZAgT/E7o8cb8Vy', 1, 'usuari');
SET @usuari = SCOPE_IDENTITY();
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-09 14:20:00', 166, 0, 834, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 1));
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-09 14:29:00', 218, 3, 0, 0, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 2));

INSERT INTO USUARI (correu, nom, contrasenya, progresJoc, rol) VALUES ('jugador181@simulacio.test', 'jugador_sim_181', '$2y$10$lI86bUIHvIPNGyQY60j4ce7z9jIUD2.oQJwuuvnZAgT/E7o8cb8Vy', 1, 'usuari');
SET @usuari = SCOPE_IDENTITY();
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-13 12:24:00', 43, 1, 857, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 1));
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-16 12:24:00', 36, 3, 0, 0, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 2));
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-16 12:32:00', 63, 1, 837, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 2));

INSERT INTO USUARI (correu, nom, contrasenya, progresJoc, rol) VALUES ('jugador182@simulacio.test', 'jugador_sim_182', '$2y$10$lI86bUIHvIPNGyQY60j4ce7z9jIUD2.oQJwuuvnZAgT/E7o8cb8Vy', 1, 'usuari');
SET @usuari = SCOPE_IDENTITY();
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-08 17:41:00', 76, 0, 924, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 1));
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-09 17:41:00', 295, 2, 505, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 2));

INSERT INTO USUARI (correu, nom, contrasenya, progresJoc, rol) VALUES ('jugador183@simulacio.test', 'jugador_sim_183', '$2y$10$lI86bUIHvIPNGyQY60j4ce7z9jIUD2.oQJwuuvnZAgT/E7o8cb8Vy', 1, 'usuari');
SET @usuari = SCOPE_IDENTITY();
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-03 12:32:00', 36, 1, 864, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 1));
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-03 12:41:00', 75, 0, 925, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 2));
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-03 12:46:00', 23, 3, 0, 0, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 3));
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-04 12:46:00', 180, 2, 0, 0, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 3));

INSERT INTO USUARI (correu, nom, contrasenya, progresJoc, rol) VALUES ('jugador184@simulacio.test', 'jugador_sim_184', '$2y$10$lI86bUIHvIPNGyQY60j4ce7z9jIUD2.oQJwuuvnZAgT/E7o8cb8Vy', 1, 'usuari');
SET @usuari = SCOPE_IDENTITY();
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-11 21:25:00', 81, 1, 819, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 1));
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-11 21:29:00', 222, 3, 0, 0, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 2));

INSERT INTO USUARI (correu, nom, contrasenya, progresJoc, rol) VALUES ('jugador185@simulacio.test', 'jugador_sim_185', '$2y$10$lI86bUIHvIPNGyQY60j4ce7z9jIUD2.oQJwuuvnZAgT/E7o8cb8Vy', 1, 'usuari');
SET @usuari = SCOPE_IDENTITY();
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-05 15:24:00', 31, 0, 969, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 1));
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-06 15:24:00', 47, 3, 0, 0, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 2));

INSERT INTO USUARI (correu, nom, contrasenya, progresJoc, rol) VALUES ('jugador186@simulacio.test', 'jugador_sim_186', '$2y$10$lI86bUIHvIPNGyQY60j4ce7z9jIUD2.oQJwuuvnZAgT/E7o8cb8Vy', 1, 'usuari');
SET @usuari = SCOPE_IDENTITY();
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-19 09:14:00', 18, 3, 0, 0, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 1));
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-19 09:15:00', 11, 1, 889, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 1));
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-19 09:16:00', 15, 3, 0, 0, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 2));

INSERT INTO USUARI (correu, nom, contrasenya, progresJoc, rol) VALUES ('jugador187@simulacio.test', 'jugador_sim_187', '$2y$10$lI86bUIHvIPNGyQY60j4ce7z9jIUD2.oQJwuuvnZAgT/E7o8cb8Vy', 2, 'usuari');
SET @usuari = SCOPE_IDENTITY();
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-21 11:48:00', 59, 1, 841, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 1));
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-21 11:58:00', 35, 1, 865, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 2));
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-21 12:05:00', 28, 0, 972, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 3));
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-22 12:05:00', 13, 0, 987, 1, @usuari, 2, (SELECT id FROM NIVELL WHERE id_joc = 2 AND ordreDesbloqueig = 1));
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-27 12:05:00', 25, 3, 0, 0, @usuari, 2, (SELECT id FROM NIVELL WHERE id_joc = 2 AND ordreDesbloqueig = 2));

INSERT INTO USUARI (correu, nom, contrasenya, progresJoc, rol) VALUES ('jugador188@simulacio.test', 'jugador_sim_188', '$2y$10$lI86bUIHvIPNGyQY60j4ce7z9jIUD2.oQJwuuvnZAgT/E7o8cb8Vy', 1, 'usuari');
SET @usuari = SCOPE_IDENTITY();
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-28 16:31:00', 119, 1, 781, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 1));

INSERT INTO USUARI (correu, nom, contrasenya, progresJoc, rol) VALUES ('jugador189@simulacio.test', 'jugador_sim_189', '$2y$10$lI86bUIHvIPNGyQY60j4ce7z9jIUD2.oQJwuuvnZAgT/E7o8cb8Vy', 1, 'usuari');
SET @usuari = SCOPE_IDENTITY();
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-05 21:39:00', 25, 3, 0, 0, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 1));

INSERT INTO USUARI (correu, nom, contrasenya, progresJoc, rol) VALUES ('jugador190@simulacio.test', 'jugador_sim_190', '$2y$10$lI86bUIHvIPNGyQY60j4ce7z9jIUD2.oQJwuuvnZAgT/E7o8cb8Vy', 1, 'usuari');
SET @usuari = SCOPE_IDENTITY();
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-15 20:50:00', 47, 1, 853, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 1));
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-15 20:51:00', 44, 1, 856, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 2));

INSERT INTO USUARI (correu, nom, contrasenya, progresJoc, rol) VALUES ('jugador191@simulacio.test', 'jugador_sim_191', '$2y$10$lI86bUIHvIPNGyQY60j4ce7z9jIUD2.oQJwuuvnZAgT/E7o8cb8Vy', 1, 'usuari');
SET @usuari = SCOPE_IDENTITY();
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-08 15:28:00', 42, 1, 858, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 1));

INSERT INTO USUARI (correu, nom, contrasenya, progresJoc, rol) VALUES ('jugador192@simulacio.test', 'jugador_sim_192', '$2y$10$lI86bUIHvIPNGyQY60j4ce7z9jIUD2.oQJwuuvnZAgT/E7o8cb8Vy', 1, 'usuari');
SET @usuari = SCOPE_IDENTITY();
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-14 17:05:00', 45, 1, 855, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 1));
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-14 17:12:00', 51, 3, 0, 0, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 2));
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-16 17:12:00', 78, 1, 822, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 2));

INSERT INTO USUARI (correu, nom, contrasenya, progresJoc, rol) VALUES ('jugador193@simulacio.test', 'jugador_sim_193', '$2y$10$lI86bUIHvIPNGyQY60j4ce7z9jIUD2.oQJwuuvnZAgT/E7o8cb8Vy', 1, 'usuari');
SET @usuari = SCOPE_IDENTITY();
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-12 13:31:00', 98, 1, 802, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 1));

INSERT INTO USUARI (correu, nom, contrasenya, progresJoc, rol) VALUES ('jugador194@simulacio.test', 'jugador_sim_194', '$2y$10$lI86bUIHvIPNGyQY60j4ce7z9jIUD2.oQJwuuvnZAgT/E7o8cb8Vy', 1, 'usuari');
SET @usuari = SCOPE_IDENTITY();
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-18 21:04:00', 153, 0, 847, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 1));
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-18 21:14:00', 184, 0, 816, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 2));
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-21 21:14:00', 30, 3, 0, 0, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 3));

INSERT INTO USUARI (correu, nom, contrasenya, progresJoc, rol) VALUES ('jugador195@simulacio.test', 'jugador_sim_195', '$2y$10$lI86bUIHvIPNGyQY60j4ce7z9jIUD2.oQJwuuvnZAgT/E7o8cb8Vy', 1, 'usuari');
SET @usuari = SCOPE_IDENTITY();
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-12 14:38:00', 51, 1, 849, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 1));

INSERT INTO USUARI (correu, nom, contrasenya, progresJoc, rol) VALUES ('jugador196@simulacio.test', 'jugador_sim_196', '$2y$10$lI86bUIHvIPNGyQY60j4ce7z9jIUD2.oQJwuuvnZAgT/E7o8cb8Vy', 1, 'usuari');
SET @usuari = SCOPE_IDENTITY();
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-13 13:47:00', 69, 3, 0, 0, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 1));

INSERT INTO USUARI (correu, nom, contrasenya, progresJoc, rol) VALUES ('jugador197@simulacio.test', 'jugador_sim_197', '$2y$10$lI86bUIHvIPNGyQY60j4ce7z9jIUD2.oQJwuuvnZAgT/E7o8cb8Vy', 1, 'usuari');
SET @usuari = SCOPE_IDENTITY();
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-29 21:25:00', 154, 2, 646, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 1));

INSERT INTO USUARI (correu, nom, contrasenya, progresJoc, rol) VALUES ('jugador198@simulacio.test', 'jugador_sim_198', '$2y$10$lI86bUIHvIPNGyQY60j4ce7z9jIUD2.oQJwuuvnZAgT/E7o8cb8Vy', 1, 'usuari');
SET @usuari = SCOPE_IDENTITY();
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-24 21:35:00', 8, 3, 0, 0, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 1));
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-24 21:40:00', 60, 1, 840, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 1));
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-24 21:45:00', 35, 0, 965, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 2));
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-25 21:45:00', 180, 1, 0, 0, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 3));

INSERT INTO USUARI (correu, nom, contrasenya, progresJoc, rol) VALUES ('jugador199@simulacio.test', 'jugador_sim_199', '$2y$10$lI86bUIHvIPNGyQY60j4ce7z9jIUD2.oQJwuuvnZAgT/E7o8cb8Vy', 1, 'usuari');
SET @usuari = SCOPE_IDENTITY();
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-20 09:50:00', 144, 3, 0, 0, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 1));

INSERT INTO USUARI (correu, nom, contrasenya, progresJoc, rol) VALUES ('jugador200@simulacio.test', 'jugador_sim_200', '$2y$10$lI86bUIHvIPNGyQY60j4ce7z9jIUD2.oQJwuuvnZAgT/E7o8cb8Vy', 1, 'usuari');
SET @usuari = SCOPE_IDENTITY();
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-06 21:15:00', 49, 0, 951, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 1));
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-06 21:22:00', 32, 3, 0, 0, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 2));

INSERT INTO USUARI (correu, nom, contrasenya, progresJoc, rol) VALUES ('jugador201@simulacio.test', 'jugador_sim_201', '$2y$10$lI86bUIHvIPNGyQY60j4ce7z9jIUD2.oQJwuuvnZAgT/E7o8cb8Vy', 1, 'usuari');
SET @usuari = SCOPE_IDENTITY();
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-11 12:32:00', 54, 0, 946, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 1));
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-11 12:42:00', 69, 0, 931, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 2));
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-11 12:44:00', 23, 3, 0, 0, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 3));

INSERT INTO USUARI (correu, nom, contrasenya, progresJoc, rol) VALUES ('jugador202@simulacio.test', 'jugador_sim_202', '$2y$10$lI86bUIHvIPNGyQY60j4ce7z9jIUD2.oQJwuuvnZAgT/E7o8cb8Vy', 1, 'usuari');
SET @usuari = SCOPE_IDENTITY();
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-28 12:33:00', 184, 0, 816, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 1));
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-12-01 12:33:00', 118, 2, 682, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 2));

INSERT INTO USUARI (correu, nom, contrasenya, progresJoc, rol) VALUES ('jugador203@simulacio.test', 'jugador_sim_203', '$2y$10$lI86bUIHvIPNGyQY60j4ce7z9jIUD2.oQJwuuvnZAgT/E7o8cb8Vy', 1, 'usuari');
SET @usuari = SCOPE_IDENTITY();
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-23 10:43:00', 101, 3, 0, 0, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 1));

INSERT INTO USUARI (correu, nom, contrasenya, progresJoc, rol) VALUES ('jugador204@simulacio.test', 'jugador_sim_204', '$2y$10$lI86bUIHvIPNGyQY60j4ce7z9jIUD2.oQJwuuvnZAgT/E7o8cb8Vy', 1, 'usuari');
SET @usuari = SCOPE_IDENTITY();
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-20 11:21:00', 42, 1, 858, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 1));

INSERT INTO USUARI (correu, nom, contrasenya, progresJoc, rol) VALUES ('jugador205@simulacio.test', 'jugador_sim_205', '$2y$10$lI86bUIHvIPNGyQY60j4ce7z9jIUD2.oQJwuuvnZAgT/E7o8cb8Vy', 1, 'usuari');
SET @usuari = SCOPE_IDENTITY();
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-23 11:11:00', 171, 2, 629, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 1));
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-23 11:21:00', 303, 2, 497, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 2));

INSERT INTO USUARI (correu, nom, contrasenya, progresJoc, rol) VALUES ('jugador206@simulacio.test', 'jugador_sim_206', '$2y$10$lI86bUIHvIPNGyQY60j4ce7z9jIUD2.oQJwuuvnZAgT/E7o8cb8Vy', 1, 'usuari');
SET @usuari = SCOPE_IDENTITY();
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-27 20:51:00', 77, 2, 723, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 1));

INSERT INTO USUARI (correu, nom, contrasenya, progresJoc, rol) VALUES ('jugador207@simulacio.test', 'jugador_sim_207', '$2y$10$lI86bUIHvIPNGyQY60j4ce7z9jIUD2.oQJwuuvnZAgT/E7o8cb8Vy', 1, 'usuari');
SET @usuari = SCOPE_IDENTITY();
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-09 16:07:00', 128, 1, 772, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 1));
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-09 16:17:00', 63, 3, 0, 0, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 2));

INSERT INTO USUARI (correu, nom, contrasenya, progresJoc, rol) VALUES ('jugador208@simulacio.test', 'jugador_sim_208', '$2y$10$lI86bUIHvIPNGyQY60j4ce7z9jIUD2.oQJwuuvnZAgT/E7o8cb8Vy', 1, 'usuari');
SET @usuari = SCOPE_IDENTITY();
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-22 11:52:00', 28, 3, 0, 0, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 1));

INSERT INTO USUARI (correu, nom, contrasenya, progresJoc, rol) VALUES ('jugador209@simulacio.test', 'jugador_sim_209', '$2y$10$lI86bUIHvIPNGyQY60j4ce7z9jIUD2.oQJwuuvnZAgT/E7o8cb8Vy', 1, 'usuari');
SET @usuari = SCOPE_IDENTITY();
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-06 12:19:00', 90, 2, 710, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 1));

INSERT INTO USUARI (correu, nom, contrasenya, progresJoc, rol) VALUES ('jugador210@simulacio.test', 'jugador_sim_210', '$2y$10$lI86bUIHvIPNGyQY60j4ce7z9jIUD2.oQJwuuvnZAgT/E7o8cb8Vy', 1, 'usuari');
SET @usuari = SCOPE_IDENTITY();
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-16 18:08:00', 159, 1, 741, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 1));
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-22 18:08:00', 130, 3, 0, 0, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 2));

INSERT INTO USUARI (correu, nom, contrasenya, progresJoc, rol) VALUES ('jugador211@simulacio.test', 'jugador_sim_211', '$2y$10$lI86bUIHvIPNGyQY60j4ce7z9jIUD2.oQJwuuvnZAgT/E7o8cb8Vy', 2, 'usuari');
SET @usuari = SCOPE_IDENTITY();
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-13 16:39:00', 10, 0, 990, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 1));
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-13 16:46:00', 76, 1, 824, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 2));
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-13 16:54:00', 26, 0, 974, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 3));
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-13 16:55:00', 24, 1, 876, 1, @usuari, 2, (SELECT id FROM NIVELL WHERE id_joc = 2 AND ordreDesbloqueig = 1));

INSERT INTO USUARI (correu, nom, contrasenya, progresJoc, rol) VALUES ('jugador212@simulacio.test', 'jugador_sim_212', '$2y$10$lI86bUIHvIPNGyQY60j4ce7z9jIUD2.oQJwuuvnZAgT/E7o8cb8Vy', 2, 'usuari');
SET @usuari = SCOPE_IDENTITY();
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-21 20:49:00', 187, 0, 813, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 1));
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-21 20:58:00', 271, 0, 729, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 2));
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-21 21:02:00', 31, 2, 769, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 3));
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-21 21:03:00', 176, 0, 824, 1, @usuari, 2, (SELECT id FROM NIVELL WHERE id_joc = 2 AND ordreDesbloqueig = 1));
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-23 21:03:00', 155, 3, 0, 0, @usuari, 2, (SELECT id FROM NIVELL WHERE id_joc = 2 AND ordreDesbloqueig = 2));

INSERT INTO USUARI (correu, nom, contrasenya, progresJoc, rol) VALUES ('jugador213@simulacio.test', 'jugador_sim_213', '$2y$10$lI86bUIHvIPNGyQY60j4ce7z9jIUD2.oQJwuuvnZAgT/E7o8cb8Vy', 1, 'usuari');
SET @usuari = SCOPE_IDENTITY();
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-08 18:08:00', 110, 3, 0, 0, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 1));

INSERT INTO USUARI (correu, nom, contrasenya, progresJoc, rol) VALUES ('jugador214@simulacio.test', 'jugador_sim_214', '$2y$10$lI86bUIHvIPNGyQY60j4ce7z9jIUD2.oQJwuuvnZAgT/E7o8cb8Vy', 1, 'usuari');
SET @usuari = SCOPE_IDENTITY();
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-20 13:38:00', 104, 2, 696, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 1));

INSERT INTO USUARI (correu, nom, contrasenya, progresJoc, rol) VALUES ('jugador215@simulacio.test', 'jugador_sim_215', '$2y$10$lI86bUIHvIPNGyQY60j4ce7z9jIUD2.oQJwuuvnZAgT/E7o8cb8Vy', 1, 'usuari');
SET @usuari = SCOPE_IDENTITY();
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-30 17:57:00', 85, 1, 815, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 1));

INSERT INTO USUARI (correu, nom, contrasenya, progresJoc, rol) VALUES ('jugador216@simulacio.test', 'jugador_sim_216', '$2y$10$lI86bUIHvIPNGyQY60j4ce7z9jIUD2.oQJwuuvnZAgT/E7o8cb8Vy', 1, 'usuari');
SET @usuari = SCOPE_IDENTITY();
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-25 11:15:00', 16, 0, 984, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 1));
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-29 11:15:00', 23, 1, 877, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 2));
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-29 11:17:00', 26, 3, 0, 0, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 3));

INSERT INTO USUARI (correu, nom, contrasenya, progresJoc, rol) VALUES ('jugador217@simulacio.test', 'jugador_sim_217', '$2y$10$lI86bUIHvIPNGyQY60j4ce7z9jIUD2.oQJwuuvnZAgT/E7o8cb8Vy', 1, 'usuari');
SET @usuari = SCOPE_IDENTITY();
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-25 14:29:00', 185, 0, 815, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 1));
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-26 14:29:00', 188, 3, 0, 0, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 2));
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-30 14:29:00', 59, 3, 0, 0, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 2));

INSERT INTO USUARI (correu, nom, contrasenya, progresJoc, rol) VALUES ('jugador218@simulacio.test', 'jugador_sim_218', '$2y$10$lI86bUIHvIPNGyQY60j4ce7z9jIUD2.oQJwuuvnZAgT/E7o8cb8Vy', 1, 'usuari');
SET @usuari = SCOPE_IDENTITY();
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-29 13:21:00', 94, 1, 806, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 1));
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-30 13:21:00', 107, 1, 793, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 2));

INSERT INTO USUARI (correu, nom, contrasenya, progresJoc, rol) VALUES ('jugador219@simulacio.test', 'jugador_sim_219', '$2y$10$lI86bUIHvIPNGyQY60j4ce7z9jIUD2.oQJwuuvnZAgT/E7o8cb8Vy', 1, 'usuari');
SET @usuari = SCOPE_IDENTITY();
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-17 16:00:00', 34, 0, 966, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 1));
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-17 16:05:00', 16, 1, 884, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 2));

INSERT INTO USUARI (correu, nom, contrasenya, progresJoc, rol) VALUES ('jugador220@simulacio.test', 'jugador_sim_220', '$2y$10$lI86bUIHvIPNGyQY60j4ce7z9jIUD2.oQJwuuvnZAgT/E7o8cb8Vy', 1, 'usuari');
SET @usuari = SCOPE_IDENTITY();
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-04 15:40:00', 26, 0, 974, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 1));
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-04 15:42:00', 5, 0, 995, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 2));

INSERT INTO USUARI (correu, nom, contrasenya, progresJoc, rol) VALUES ('jugador221@simulacio.test', 'jugador_sim_221', '$2y$10$lI86bUIHvIPNGyQY60j4ce7z9jIUD2.oQJwuuvnZAgT/E7o8cb8Vy', 1, 'usuari');
SET @usuari = SCOPE_IDENTITY();
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-19 19:28:00', 7, 1, 893, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 1));
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-23 19:28:00', 21, 0, 979, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 2));
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-24 19:28:00', 23, 1, 877, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 3));

INSERT INTO USUARI (correu, nom, contrasenya, progresJoc, rol) VALUES ('jugador222@simulacio.test', 'jugador_sim_222', '$2y$10$lI86bUIHvIPNGyQY60j4ce7z9jIUD2.oQJwuuvnZAgT/E7o8cb8Vy', 1, 'usuari');
SET @usuari = SCOPE_IDENTITY();
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-23 19:09:00', 11, 0, 989, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 1));
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-23 19:15:00', 32, 0, 968, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 2));
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-23 19:23:00', 24, 0, 976, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 3));

INSERT INTO USUARI (correu, nom, contrasenya, progresJoc, rol) VALUES ('jugador223@simulacio.test', 'jugador_sim_223', '$2y$10$lI86bUIHvIPNGyQY60j4ce7z9jIUD2.oQJwuuvnZAgT/E7o8cb8Vy', 1, 'usuari');
SET @usuari = SCOPE_IDENTITY();
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-21 20:24:00', 17, 3, 0, 0, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 1));
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-21 20:26:00', 22, 1, 878, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 1));
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-27 20:26:00', 43, 0, 957, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 2));
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-27 20:27:00', 24, 0, 976, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 3));

INSERT INTO USUARI (correu, nom, contrasenya, progresJoc, rol) VALUES ('jugador224@simulacio.test', 'jugador_sim_224', '$2y$10$lI86bUIHvIPNGyQY60j4ce7z9jIUD2.oQJwuuvnZAgT/E7o8cb8Vy', 1, 'usuari');
SET @usuari = SCOPE_IDENTITY();
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-19 09:23:00', 27, 1, 873, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 1));
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-23 09:23:00', 14, 0, 986, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 2));

INSERT INTO USUARI (correu, nom, contrasenya, progresJoc, rol) VALUES ('jugador225@simulacio.test', 'jugador_sim_225', '$2y$10$lI86bUIHvIPNGyQY60j4ce7z9jIUD2.oQJwuuvnZAgT/E7o8cb8Vy', 1, 'usuari');
SET @usuari = SCOPE_IDENTITY();
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-04 09:50:00', 32, 1, 868, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 1));
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-04 09:59:00', 73, 1, 827, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 2));

INSERT INTO USUARI (correu, nom, contrasenya, progresJoc, rol) VALUES ('jugador226@simulacio.test', 'jugador_sim_226', '$2y$10$lI86bUIHvIPNGyQY60j4ce7z9jIUD2.oQJwuuvnZAgT/E7o8cb8Vy', 1, 'usuari');
SET @usuari = SCOPE_IDENTITY();
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-19 12:51:00', 16, 1, 884, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 1));
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-25 12:51:00', 13, 1, 887, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 2));
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-26 12:51:00', 24, 1, 876, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 3));

INSERT INTO USUARI (correu, nom, contrasenya, progresJoc, rol) VALUES ('jugador227@simulacio.test', 'jugador_sim_227', '$2y$10$lI86bUIHvIPNGyQY60j4ce7z9jIUD2.oQJwuuvnZAgT/E7o8cb8Vy', 1, 'usuari');
SET @usuari = SCOPE_IDENTITY();
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-12 19:47:00', 49, 0, 951, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 1));

INSERT INTO USUARI (correu, nom, contrasenya, progresJoc, rol) VALUES ('jugador228@simulacio.test', 'jugador_sim_228', '$2y$10$lI86bUIHvIPNGyQY60j4ce7z9jIUD2.oQJwuuvnZAgT/E7o8cb8Vy', 1, 'usuari');
SET @usuari = SCOPE_IDENTITY();
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-25 09:10:00', 23, 3, 0, 0, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 1));

INSERT INTO USUARI (correu, nom, contrasenya, progresJoc, rol) VALUES ('jugador229@simulacio.test', 'jugador_sim_229', '$2y$10$lI86bUIHvIPNGyQY60j4ce7z9jIUD2.oQJwuuvnZAgT/E7o8cb8Vy', 1, 'usuari');
SET @usuari = SCOPE_IDENTITY();
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-26 21:55:00', 24, 0, 976, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 1));
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-26 22:02:00', 39, 1, 861, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 2));
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-26 22:04:00', 26, 1, 874, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 3));

INSERT INTO USUARI (correu, nom, contrasenya, progresJoc, rol) VALUES ('jugador230@simulacio.test', 'jugador_sim_230', '$2y$10$lI86bUIHvIPNGyQY60j4ce7z9jIUD2.oQJwuuvnZAgT/E7o8cb8Vy', 1, 'usuari');
SET @usuari = SCOPE_IDENTITY();
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-14 11:16:00', 56, 0, 944, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 1));

INSERT INTO USUARI (correu, nom, contrasenya, progresJoc, rol) VALUES ('jugador231@simulacio.test', 'jugador_sim_231', '$2y$10$lI86bUIHvIPNGyQY60j4ce7z9jIUD2.oQJwuuvnZAgT/E7o8cb8Vy', 1, 'usuari');
SET @usuari = SCOPE_IDENTITY();
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-04 09:15:00', 9, 1, 891, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 1));
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-04 09:16:00', 58, 3, 0, 0, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 2));

INSERT INTO USUARI (correu, nom, contrasenya, progresJoc, rol) VALUES ('jugador232@simulacio.test', 'jugador_sim_232', '$2y$10$lI86bUIHvIPNGyQY60j4ce7z9jIUD2.oQJwuuvnZAgT/E7o8cb8Vy', 1, 'usuari');
SET @usuari = SCOPE_IDENTITY();
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-16 20:20:00', 24, 1, 876, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 1));

INSERT INTO USUARI (correu, nom, contrasenya, progresJoc, rol) VALUES ('jugador233@simulacio.test', 'jugador_sim_233', '$2y$10$lI86bUIHvIPNGyQY60j4ce7z9jIUD2.oQJwuuvnZAgT/E7o8cb8Vy', 1, 'usuari');
SET @usuari = SCOPE_IDENTITY();
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-08 12:51:00', 32, 3, 0, 0, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 1));

INSERT INTO USUARI (correu, nom, contrasenya, progresJoc, rol) VALUES ('jugador234@simulacio.test', 'jugador_sim_234', '$2y$10$lI86bUIHvIPNGyQY60j4ce7z9jIUD2.oQJwuuvnZAgT/E7o8cb8Vy', 1, 'usuari');
SET @usuari = SCOPE_IDENTITY();
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-30 13:49:00', 140, 2, 660, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 1));

INSERT INTO USUARI (correu, nom, contrasenya, progresJoc, rol) VALUES ('jugador235@simulacio.test', 'jugador_sim_235', '$2y$10$lI86bUIHvIPNGyQY60j4ce7z9jIUD2.oQJwuuvnZAgT/E7o8cb8Vy', 1, 'usuari');
SET @usuari = SCOPE_IDENTITY();
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-09 13:36:00', 69, 3, 0, 0, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 1));

INSERT INTO USUARI (correu, nom, contrasenya, progresJoc, rol) VALUES ('jugador236@simulacio.test', 'jugador_sim_236', '$2y$10$lI86bUIHvIPNGyQY60j4ce7z9jIUD2.oQJwuuvnZAgT/E7o8cb8Vy', 1, 'usuari');
SET @usuari = SCOPE_IDENTITY();
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-27 21:12:00', 123, 1, 777, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 1));

INSERT INTO USUARI (correu, nom, contrasenya, progresJoc, rol) VALUES ('jugador237@simulacio.test', 'jugador_sim_237', '$2y$10$lI86bUIHvIPNGyQY60j4ce7z9jIUD2.oQJwuuvnZAgT/E7o8cb8Vy', 1, 'usuari');
SET @usuari = SCOPE_IDENTITY();
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-23 20:56:00', 7, 3, 0, 0, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 1));

INSERT INTO USUARI (correu, nom, contrasenya, progresJoc, rol) VALUES ('jugador238@simulacio.test', 'jugador_sim_238', '$2y$10$lI86bUIHvIPNGyQY60j4ce7z9jIUD2.oQJwuuvnZAgT/E7o8cb8Vy', 1, 'usuari');
SET @usuari = SCOPE_IDENTITY();
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-30 20:46:00', 139, 2, 661, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 1));
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-30 20:47:00', 28, 3, 0, 0, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 2));

INSERT INTO USUARI (correu, nom, contrasenya, progresJoc, rol) VALUES ('jugador239@simulacio.test', 'jugador_sim_239', '$2y$10$lI86bUIHvIPNGyQY60j4ce7z9jIUD2.oQJwuuvnZAgT/E7o8cb8Vy', 1, 'usuari');
SET @usuari = SCOPE_IDENTITY();
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-30 17:26:00', 51, 1, 849, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 1));
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-30 17:28:00', 69, 1, 831, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 2));

INSERT INTO USUARI (correu, nom, contrasenya, progresJoc, rol) VALUES ('jugador240@simulacio.test', 'jugador_sim_240', '$2y$10$lI86bUIHvIPNGyQY60j4ce7z9jIUD2.oQJwuuvnZAgT/E7o8cb8Vy', 1, 'usuari');
SET @usuari = SCOPE_IDENTITY();
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-16 19:08:00', 22, 1, 878, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 1));
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-16 19:14:00', 45, 0, 955, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 2));

INSERT INTO USUARI (correu, nom, contrasenya, progresJoc, rol) VALUES ('jugador241@simulacio.test', 'jugador_sim_241', '$2y$10$lI86bUIHvIPNGyQY60j4ce7z9jIUD2.oQJwuuvnZAgT/E7o8cb8Vy', 1, 'usuari');
SET @usuari = SCOPE_IDENTITY();
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-07 21:49:00', 44, 0, 956, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 1));

INSERT INTO USUARI (correu, nom, contrasenya, progresJoc, rol) VALUES ('jugador242@simulacio.test', 'jugador_sim_242', '$2y$10$lI86bUIHvIPNGyQY60j4ce7z9jIUD2.oQJwuuvnZAgT/E7o8cb8Vy', 1, 'usuari');
SET @usuari = SCOPE_IDENTITY();
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-13 15:07:00', 60, 3, 0, 0, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 1));

INSERT INTO USUARI (correu, nom, contrasenya, progresJoc, rol) VALUES ('jugador243@simulacio.test', 'jugador_sim_243', '$2y$10$lI86bUIHvIPNGyQY60j4ce7z9jIUD2.oQJwuuvnZAgT/E7o8cb8Vy', 1, 'usuari');
SET @usuari = SCOPE_IDENTITY();
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-11 10:05:00', 45, 3, 0, 0, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 1));
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-12 10:05:00', 48, 3, 0, 0, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 1));

INSERT INTO USUARI (correu, nom, contrasenya, progresJoc, rol) VALUES ('jugador244@simulacio.test', 'jugador_sim_244', '$2y$10$lI86bUIHvIPNGyQY60j4ce7z9jIUD2.oQJwuuvnZAgT/E7o8cb8Vy', 1, 'usuari');
SET @usuari = SCOPE_IDENTITY();
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-14 15:32:00', 10, 1, 890, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 1));
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-14 15:39:00', 62, 0, 938, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 2));

INSERT INTO USUARI (correu, nom, contrasenya, progresJoc, rol) VALUES ('jugador245@simulacio.test', 'jugador_sim_245', '$2y$10$lI86bUIHvIPNGyQY60j4ce7z9jIUD2.oQJwuuvnZAgT/E7o8cb8Vy', 1, 'usuari');
SET @usuari = SCOPE_IDENTITY();
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-28 21:08:00', 14, 0, 986, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 1));

INSERT INTO USUARI (correu, nom, contrasenya, progresJoc, rol) VALUES ('jugador246@simulacio.test', 'jugador_sim_246', '$2y$10$lI86bUIHvIPNGyQY60j4ce7z9jIUD2.oQJwuuvnZAgT/E7o8cb8Vy', 1, 'usuari');
SET @usuari = SCOPE_IDENTITY();
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-14 19:40:00', 82, 1, 818, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 1));
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-14 19:42:00', 118, 3, 0, 0, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 2));
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-14 19:48:00', 146, 1, 754, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 2));

INSERT INTO USUARI (correu, nom, contrasenya, progresJoc, rol) VALUES ('jugador247@simulacio.test', 'jugador_sim_247', '$2y$10$lI86bUIHvIPNGyQY60j4ce7z9jIUD2.oQJwuuvnZAgT/E7o8cb8Vy', 1, 'usuari');
SET @usuari = SCOPE_IDENTITY();
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-29 20:25:00', 188, 2, 612, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 1));

INSERT INTO USUARI (correu, nom, contrasenya, progresJoc, rol) VALUES ('jugador248@simulacio.test', 'jugador_sim_248', '$2y$10$lI86bUIHvIPNGyQY60j4ce7z9jIUD2.oQJwuuvnZAgT/E7o8cb8Vy', 1, 'usuari');
SET @usuari = SCOPE_IDENTITY();
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-09 11:17:00', 132, 0, 868, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 1));

INSERT INTO USUARI (correu, nom, contrasenya, progresJoc, rol) VALUES ('jugador249@simulacio.test', 'jugador_sim_249', '$2y$10$lI86bUIHvIPNGyQY60j4ce7z9jIUD2.oQJwuuvnZAgT/E7o8cb8Vy', 1, 'usuari');
SET @usuari = SCOPE_IDENTITY();
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-23 13:31:00', 33, 1, 867, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 1));

INSERT INTO USUARI (correu, nom, contrasenya, progresJoc, rol) VALUES ('jugador250@simulacio.test', 'jugador_sim_250', '$2y$10$lI86bUIHvIPNGyQY60j4ce7z9jIUD2.oQJwuuvnZAgT/E7o8cb8Vy', 1, 'usuari');
SET @usuari = SCOPE_IDENTITY();
INSERT INTO PARTIDA (data, durada, numErrors, puntuacio, guanyada, id_Usuari, id_Joc, id_Nivell) VALUES ('2026-11-15 11:26:00', 112, 2, 688, 1, @usuari, 1, (SELECT id FROM NIVELL WHERE id_joc = 1 AND ordreDesbloqueig = 1));

COMMIT;
