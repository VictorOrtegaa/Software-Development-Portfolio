-- 14. Crea un procedimiento almacenado llamado sp_PiezasPorMarca que reciba el nombre de una marca y muestre qué piezas se han usado en las reparaciones de autos de esa marca: nombre de la pieza, total de unidades y número de órdenes distintas en que se usó. Salida esperada (Marca, Pieza, Unidades_utilizadas, Órdenes)

CREATE OR ALTER PROCEDURE PiezasPorMarca_sp (@NombreMarca varchar(50))
AS
BEGIN 

SELECT MA.NombreMarca, P.Nombre, 
SUM(Cantidad) as total, 
COUNT(DISTINCT Ord.IdOrdenReparacion) as NumOrdenes

FROM Automovil A
JOIN Modelo M
ON M.IdModelo = A.IdModelo_fk
JOIN Marca MA
ON MA.IdMarca = M.IdMarca_fk
JOIN OrdenReparacion Ord
ON A.IdAuto = Ord.IdAuto_fk
JOIN OrdenPieza OP
ON OP.IdOrdenReparacion_fk = Ord.IdOrdenReparacion
JOIN Pieza P
ON P.IdPieza = OP.IdPieza_fk

WHERE @NombreMarca = MA.NombreMarca
GROUP BY MA.NombreMarca, P.Nombre

END 

EXEC PiezasPorMarca_sp 'Toyota';
EXEC PiezasPorMarca_sp 'Chevrolet';
GO

-- 18. Crea un procedimiento almacenado llamado sp_FichaAuto que reciba el IdAuto y regrese dos resultados: (1) una ficha con marca, modelo, año, color, transmisión, agencia, ciudad, estatus, número de fotos, número de publicaciones, número de reparaciones y monto total de reparaciones; (2) el historial de reparaciones del auto con número de orden, fecha, cliente, total y unidades de piezas usadas

CREATE OR ALTER PROCEDURE FichaAuto_sp (@IdAuto int) 
AS

BEGIN
 
 SELECT MA.NombreMarca, M.NombreModelo, A.Anio,C.NombreColor,
 T.NombreTransmision,Ag.NombreAgencia,Ciu.NombreCiudad,EA.DescripconEstatusAuto,
 (SELECT COUNT(*)
 FROM FotoAuto
 WHERE IdAuto_fk = A.IdAuto) AS NumeroFotos,

 (SELECT COUNT(*)
 FROM AutoPublicacion AP
 JOIN Publicacion P
 ON P.IdPublicacion = AP.IdPublicacion_fk
 WHERE AP.IdAuto_fk = A.IdAuto
 ) AS NumeroPublicaciones,

(SELECT COUNT(*)
FROM OrdenReparacion OP
WHERE A.IdAuto = OP.IdAuto_fk
) AS NumReparaciones,

(SELECT SUM(OP.Total)
 FROM OrdenReparacion OP
 WHERE A.IdAuto = OP.IdAuto_fk
) AS MontoTotalReparaciones


 FROM Automovil A
 JOIN Modelo M
 ON M.IdModelo = A.IdModelo_fk
 JOIN Marca MA
 ON MA.IdMarca = M.IdMarca_fk
 JOIN Color C
 ON C.IdColor = A.IdColor_fk
 JOIN Transmision T
 ON T.IdTransmision = A.IdTransmision_fk
 JOIN Agencia Ag
 ON Ag.IdAgencia = A.IdAgencia_fk
 JOIN Ciudad Ciu
 ON Ciu.IdCiudad = Ag.IdCiudad_fk
 JOIN EstatusAuto EA
 ON EA.IdEstatusAuto = A.IdEstatusAuto_fk

 WHERE @IdAuto = A.IdAuto

 SELECT OP.IdOrdenReparacion, OP.Fecha,C.Nombre, C.ApellidoPaterno,OP.Total,
 SUM(OPZ.Cantidad) AS Cantidad

 FROM OrdenReparacion OP
 JOIN Cliente C
 ON C.IdCliente = OP.IdCliente_fk
 LEFT JOIN OrdenPieza OPZ
 ON OP.IdOrdenReparacion = OPZ.IdOrdenReparacion_fk

 WHERE OP.IdAuto_fk = @IdAuto
 GROUP BY
    OP.IdOrdenReparacion,
    OP.Fecha,
    C.Nombre,
    C.ApellidoPaterno,
    OP.Total

END

EXEC FichaAuto_sp 2;
GO

--3.  Crea un procedimiento almacenado llamado sp_AgregarPiezaOrden que permita agregar una pieza a una orden de reparación existente. Debe recibir como parámetros el número de serie del automóvil, la fecha de la orden, el nombre de la pieza y la cantidad utilizada. 

--El procedimiento deberá obtener automáticamente el identificador del automóvil, el de la orden de reparación (a partir del auto y la fecha) y el de la pieza (a partir de su nombre). 

--El registro deberá realizarse dentro de una transacción: si el automóvil, la orden y la pieza existen, se inserta el registro en OrdenPieza y se confirma con COMMIT; si alguno no existe, se cancela con ROLLBACK. Al finalizar, deberá mostrar las piezas de esa orden (nombre de la pieza y cantidad) incluyendo la recién agregada, o un mensaje indicando el motivo por el que no se registró.

CREATE OR ALTER PROCEDURE AgregarPiezaOrden_sp
(@Numserie varchar(50), @FechaOrden date, @NombrePieza varchar(50), @Cantidad int)
AS

BEGIN
    
    DECLARE @IdAuto INT
    DECLARE @IdOrden INT
    DECLARE @IdPieza INT
    DECLARE @IdOrdenPieza INT

    BEGIN TRANSACTION


    SELECT @IdAuto = IdAuto
    FROM Automovil
    WHERE Nserie = @NumSerie

    
    SELECT @IdOrden = IdOrdenReparacion
    FROM OrdenReparacion
    WHERE IdAuto_fk = @IdAuto
    AND Fecha = @FechaOrden

    SELECT @IdPieza = IdPieza
    FROM Pieza
    WHERE Nombre = @NombrePieza

    
    SELECT @IdOrdenPieza = ISNULL(MAX(IdOrdenPieza), 0) + 1
    FROM OrdenPieza

    IF @IdAuto IS NOT NULL AND @IdOrden IS NOT NULL
       AND @IdPieza IS NOT NULL
    BEGIN
        
        INSERT INTO OrdenPieza(IdOrdenPieza, IdOrdenReparacion_fk, IdPieza_fk, Cantidad)
        VALUES (@IdOrdenPieza, @IdOrden, @IdPieza, @Cantidad)

        COMMIT TRANSACTION

        PRINT 'La pieza se registro correctamente'

        
        SELECT P.Nombre, OP.Cantidad
        FROM OrdenPieza OP
        INNER JOIN Pieza P
        ON P.IdPieza = OP.IdPieza_fk
        WHERE OP.IdOrdenReparacion_fk = @IdOrden

        END
    ELSE
    BEGIN

        ROLLBACK TRANSACTION

        IF @IdAuto IS NULL
            PRINT 'No existe el automovil'

        ELSE IF @IdOrden IS NULL
            PRINT 'No existe la orden de reparacion'

        ELSE IF @IdPieza IS NULL
            PRINT 'No existe la pieza'

    END
END
GO

EXEC AgregarPiezaOrden_sp 'AUT000001', '2026-01-05', 'Radiador', 2
EXEC AgregarPiezaOrden_sp 'AUT000001', '2026-01-05', 'PiezaInventada', 1




--4. Crea un procedimiento almacenado llamado sp_QuitarPublicacionAuto que permita quitar la publicación de un automóvil. Debe recibir como parámetros el número de serie del automóvil y el título de la publicación. 

--El procedimiento deberá obtener automáticamente el identificador del automóvil (en Automovil) y el de la publicación (en Publicacion), y verificar que exista la relación entre ambos en AutoPublicacion. Si existe, se elimina ese registro de AutoPublicacion y se muestra un mensaje de confirmación; si el automóvil, la publicación o la relación no existen, se muestra un mensaje indicando cuál no se encontró. 

--Al finalizar, deberá mostrar las publicaciones que le quedan al automóvil (título, precio publicado y estatus), o un mensaje indicando que ya no tiene ninguna.

CREATE OR ALTER PROCEDURE QuitaPublicacionAuto_sp
(@Numserie varchar(50), @Titulo varchar(50)) AS

BEGIN

DECLARE @IdAuto int
DECLARE @IdPublicacion int 
DECLARE @IdAutoPublic int


SELECT @IdAuto = IdAuto
FROM Automovil
WHERE Nserie = @Numserie

SELECT @IdPublicacion = IdPublicacion 
FROM Publicacion
WHERE @Titulo = Titulo

SELECT @IdAutoPublic = IdAutoPublicacion
FROM AutoPublicacion
WHERE IdAuto_fk = @IdAuto AND IdPublicacion_fk = @IdPublicacion

IF @IdAuto IS NULL 
    BEGIN
        Print 'No existe auto'
    END 
ELSE IF @IdPublicacion IS NULL
    BEGIN
        PRINT 'No existe publicacion'
    END
ELSE IF @IdAutoPublic IS NULL
    BEGIN   
        PRINT 'No hay relacion'
    END
ELSE
    BEGIN
        DELETE FROM AutoPublicacion
        WHERE IdAutoPublicacion = @IdAutoPublic
        PRINT 'Sq euito la publicacion'
    END 


IF @IdAuto IS NOT NULL
    BEGIN
        IF EXISTS (SELECT 1 FROM AutoPublicacion WHERE IdAuto_fk = @IdAuto)
            BEGIN
                SELECT P.Titulo, P.PrecioPublicado, P.Estatus
                FROM AutoPublicacion AP
                INNER JOIN Publicacion P
                ON AP.IdPublicacion_fk = P.IdPublicacion
                WHERE AP.IdAuto_fk = @IdAuto
            END
        ELSE
            BEGIN
                PRINT 'El automovil ya no tiene publicaciones'
            END

    END

END 

EXEC QuitaPublicacionAuto_sp 'AUT000001', 'Corolla 2022'

SELECT * FROM AutoPublicacion WHERE IdAuto_fk = 1 
GO



-- 5. Crea un procedimiento almacenado llamado sp_CambiarEstatusAuto que permita cambiar el estatus de un automóvil (por ejemplo, de Disponible a Vendido). Debe recibir como parámetros el número de serie del automóvil y la descripción del nuevo estatus. El procedimiento deberá obtener el identificador del automóvil y el del estatus (en EstatusAuto). 

--Si ambos existen, se actualiza IdEstatusAuto_fk en Automovil y se muestra un mensaje de confirmación; si alguno no existe, se muestra un mensaje indicando cuál no se encontró. 

--Al finalizar, deberá mostrar el automóvil (marca, modelo, año y el estatus ya actualizado).


CREATE OR ALTER PROCEDURE CambiarEstatusAuto_sp
(@Nuserie varchar(50), @NuevoEstatus varchar(50)) AS
BEGIN
    DECLARE @IdAUTO INT
    DECLARE @IdESTATUS INT


    SELECT @IdAUTO = IdAuto
    FROM Automovil
    WHERE @Nuserie = Nserie

    SELECT @IdESTATUS = IdEstatusAuto
    FROM EstatusAuto
    WHERE @NuevoEstatus = DescripconEstatusAuto


    IF @IdAUTO IS NULL
       BEGIN
            PRINT 'No existe auto'
        END
    ELSE IF @IdESTATUS IS NULL
        BEGIN
            PRINT 'No existe estatus'
        END
    ELSE
        BEGIN
            UPDATE Automovil
            SET IdEstatusAuto_fk = @IdESTATUS
            WHERE IdAuto = @IdAUTO 
            PRINT 'Estatus actualizado'
        END

SELECT MA.NombreMarca, M.NombreModelo, A.Anio, EA.DescripconEstatusAuto 
FROM Automovil A
JOIN Modelo M
ON A.IdModelo_fk = M.IdModelo
JOIN Marca MA
ON M.IdMarca_fk = MA.IdMarca
JOIN EstatusAuto EA
ON EA.IdEstatusAuto = A.IdEstatusAuto_fk
WHERE @IdAUTO = IdAuto

END


SELECT A.IdAuto, A.Nserie, EA.DescripconEstatusAuto           -- ANTES
FROM Automovil A JOIN EstatusAuto EA ON EA.IdEstatusAuto = A.IdEstatusAuto_fk
WHERE A.Nserie = 'AUT000001'

EXEC CambiarEstatusAuto_sp 'AUT000001', 'Vendido' 



-- 6. Crea un procedimiento almacenado llamado sp_CambiarColorAuto que permita cambiar el color de un automóvil. Debe recibir como parámetros el número de serie del automóvil y el nombre del nuevo color. 

--El procedimiento deberá obtener el identificador del automóvil (en Automovil) y el del color (en Color). Si ambos existen, se actualiza IdColor_fk en Automovil y se muestra un mensaje de confirmación; si alguno no existe, se muestra un mensaje indicando cuál no se encontró. 

--Al finalizar, deberá mostrar el automóvil (marca, modelo, año y el color ya actualizado).

CREATE OR ALTER PROCEDURE CambiarColorAuto_sp
(@NumSERIE varchar(50), @NuevoColor varchar(50)) AS
BEGIN
    
    DECLARE @IDAUTO INT
    DECLARE @IDCOLOR INT 

    SELECT @IDAUTO = IdAuto
    FROM Automovil
    WHERE @NumSERIE = Nserie

    SELECT @IDCOLOR = IdColor
    FROM Color
    WHERE @NuevoColor = NombreColor

    IF @IdAUTO IS NULL
       BEGIN
            PRINT 'No existe auto'
        END
    ELSE IF @IDCOLOR IS NULL
        BEGIN
            PRINT 'No existe Color'
        END
    ELSE
        BEGIN
            UPDATE Automovil
            SET IdColor_fk = @IDCOLOR
            WHERE IdAuto = @IdAUTO 
            PRINT 'Color actualizado'
        END

    SELECT MA.NombreMarca, M.NombreModelo, A.Anio, C.NombreColor
    FROM Automovil A
    JOIN Modelo M
    ON M.IdModelo = A.IdModelo_fk
    JOIN Marca MA
    ON MA.IdMarca = M.IdMarca_fk
    JOIN Color C 
    ON C.IdColor = A.IdColor_fk
    WHERE A.IdAuto = @IDAUTO


END

SELECT A.IdAuto, A.Nserie, C.NombreColor                      -- ANTES
FROM Automovil A JOIN Color C ON C.IdColor = A.IdColor_fk
WHERE A.Nserie = 'AUT000001'

EXEC CambiarColorAuto_sp 'AUT000001', 'Rojo'

GO

-- 7. Crea un procedimiento almacenado llamado sp_RegistrarFotoAuto que permita agregar una foto a un automóvil. Debe recibir como parámetros el número de serie del automóvil y la URL de la foto. 

--El procedimiento deberá obtener el identificador del automóvil (en Automovil), calcular el nuevo identificador de la foto y calcular el número de orden de la foto (el número de fotos que ya tiene el auto más uno). Si el automóvil existe, se inserta el registro en FotoAuto y se muestra un mensaje de confirmación; si no existe, se muestra un mensaje indicando que no se encontró. 

--Al finalizar, deberá mostrar las fotos del automóvil (URL y orden), incluyendo la recién agregada.


CREATE OR ALTER PROCEDURE RegistrarFotoAuto_sp
(@NUMSERIE varchar(50), @URL varchar(50)) AS
BEGIN
    DECLARE @IDAUTO INT 
    DECLARE @IDFOTO INT
    DECLARE @ORDEN INT 

    SELECT @IDAUTO = IdAuto
    FROM Automovil
    WHERE @NUMSERIE = Nserie

    SELECT @IDFOTO = ISNULL(MAX(IdFotoAuto),0)+1
    FROM FotoAuto

    SELECT @Orden = COUNT(*) + 1
    FROM FotoAuto
    WHERE IdAuto_fk = @IDAUTO
   
   IF @IdAUTO IS NULL
       BEGIN
            PRINT 'No existe auto'
        END
   ELSE
    BEGIN
        INSERT INTO FotoAuto
        VALUES (@IDFOTO, @URL, @ORDEN, @IDAUTO)
        PRINT 'Registro nuevo'
    END

    SELECT FA.UrlFoto, FA.Orden
    FROM Automovil A
    JOIN FotoAuto FA
    ON FA.IdAuto_fk = A.IdAuto
    WHERE @IDAUTO = IdAuto


END


SELECT * FROM FotoAuto WHERE IdAuto_fk = 1      -- ANTES
EXEC RegistrarFotoAuto_sp 'AUT000001', 'https://ejemplo.com/autos/1/interior.jpg'
