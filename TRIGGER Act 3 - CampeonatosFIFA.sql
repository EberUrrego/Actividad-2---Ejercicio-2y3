USE CampeonatosFIFA;
GO

CREATE TRIGGER tValidarEncuentroUnico
ON Encuentro
FOR INSERT, UPDATE
AS
BEGIN
    SET NOCOUNT ON;

    -- Verificar si ya existe un partido entre los mismos países
    -- (sin importar el orden: Pais1 vs Pais2 o Pais2 vs Pais1)
    IF EXISTS (
        SELECT 1
        FROM Inserted I
        JOIN Encuentro E
            ON E.IdCampeonato = I.IdCampeonato
           AND E.IdFase = I.IdFase
           AND (
                (E.IdPais1 = I.IdPais1 AND E.IdPais2 = I.IdPais2) OR
                (E.IdPais1 = I.IdPais2 AND E.IdPais2 = I.IdPais1)
           )
           AND E.Id <> I.Id  -- evitar compararse consigo mismo
    )
    BEGIN
        RAISERROR('Este encuentro ya existe en el mismo campeonato y fase.', 16, 1);
        ROLLBACK TRANSACTION;
        RETURN;
    END
END;
GO
