USE CampeonatosFIFA;
GO

-- Caso válido: insertar un partido nuevo
INSERT INTO Encuentro (IdPais1, IdPais2, IdCampeonato, IdFase, IdEstadio, Fecha, Goles1, Goles2)
VALUES (1, 2, 1, 1, 1, '2025-09-20', 0, 0);

-- Caso inválido: intentar registrar el mismo partido de nuevo
INSERT INTO Encuentro (IdPais1, IdPais2, IdCampeonato, IdFase, IdEstadio, Fecha, Goles1, Goles2)
VALUES (1, 2, 1, 1, 1, '2025-09-21', 1, 1);

--  Caso inválido: mismo partido pero invertido (2 vs 1)
INSERT INTO Encuentro (IdPais1, IdPais2, IdCampeonato, IdFase, IdEstadio, Fecha, Goles1, Goles2)
VALUES (2, 1, 1, 1, 1, '2025-09-22', 2, 2);

--  Caso válido: el mismo partido pero en otro campeonato
INSERT INTO Encuentro (IdPais1, IdPais2, IdCampeonato, IdFase, IdEstadio, Fecha, Goles1, Goles2)
VALUES (1, 2, 2, 1, 1, '2025-09-23', 0, 0);
