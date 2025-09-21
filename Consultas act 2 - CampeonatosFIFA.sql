-- ✅ Caso válido: insertar un país en un grupo
INSERT INTO GrupoPais (IdGrupo, IdPais) VALUES (2, 15);

-- Caso inválido: intentar insertar el mismo país en otro grupo del mismo campeonato
INSERT INTO GrupoPais (IdGrupo, IdPais) VALUES (3, 15);

-- Caso válido: insertar el mismo país en un grupo de OTRO campeonato
-- (debes tener otro campeonato en tu DML para probarlo)
INSERT INTO GrupoPais (IdGrupo, IdPais) VALUES (5, 15);