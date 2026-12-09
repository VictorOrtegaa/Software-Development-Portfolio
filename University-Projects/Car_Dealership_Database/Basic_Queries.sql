
--¿Cuáles son las fotografías de los automóviles del año 2021 en adelante, que están disponibles y tienen menos de 50,000 kilómetros?

	SELECT F.UrlFoto, A.Anio, A.KM
	FROM Automovil A
	JOIN FotoAuto F
	ON A.IdAuto = F.IdAuto_fk 
	JOIN EstatusAuto EA 
	ON A.IdEstatusAuto_fk = EA.IdEstatusAuto
	WHERE A.Anio >= 2021 AND A.KM < 50000 AND EA.DescripconEstatusAuto = 'Disponible'


--¿Cuáles son los avalúos que fueron realizados por empleados cuyo tipo es administrador y qué calificación obtuvieron en sus revisiones?
	
	SELECT E.nombre, TE.nombretipo, A.idavaluo, RA.calificacion
	FROM Avaluo A
	JOIN EMPLEADO E
	ON A.IdEmpleado_fk = E.IdEmpleado
	JOIN TipoEmpleado TE
	ON E.IdEmpleado = TE.IdEmpleado_fk
	JOIN RevisionAvaluo RA
	ON A.IdAvaluo = RA.IdAvaluo_fk
	WHERE TE.NombreTipo = 'Administrador' 
	AND RA.Calificacion >= 8 AND A.FechaAvaluo >= '2026' 

--¿Qué automóviles tuvieron reparaciones mayores a $2,000 durante 2026, qué piezas se utilizaron en cantidades mayores a una unidad y qué empleado realizó el servicio?

SELECT A.IdAuto, ORE.Total, P.Nombre, E.Nombre
FROM Automovil A
JOIN OrdenReparacion ORE 
ON A.IdAuto = ORE.IdAuto_fk
JOIN OrdenPieza OP
ON ORE.IdOrdenReparacion = OP.IdOrdenReparacion_fk
JOIN Pieza P
ON P.IdPieza = OP.IdPieza_fk
JOIN Empleado E
ON E.IdEmpleado = ORE.IdEmpleado_fk
WHERE ORE.Total > 2000 AND OP.Cantidad > 1 AND ORE.Fecha >= '2026'

--¿Cuáles son los automóviles publicados, junto con el título y la descripción de sus publicaciones finalizadas, que tienen un precio mayor a $200,000 y comenzaron a publicarse durante 2026?

SELECT Automovil.IdAuto, AutoPublicacion.IdAutoPublicacion,Publicacion.Titulo,
	Publicacion.Descripcion
FROM Automovil 
INNER JOIN AutoPublicacion 
ON Automovil.IdAuto = AutoPublicacion.IdAuto_fk
INNER JOIN Publicacion 
ON Publicacion.IdPublicacion = AutoPublicacion.IdPublicacion_fk
WHERE Publicacion.PrecioPublicado > 200000 
AND Publicacion.FechaInicio >= '2026' 
AND Publicacion.Estatus = 'Finalizada'

--¿Qué agencias tienen presencia fuera de México y Estados Unidos, en qué ciudades y países operan, y cuáles son sus números telefónicos?

SELECT AGENCIA.NombreAgencia, Ciudad.NombreCiudad, Pais.NombrePais,
	Agencia.Telefono
FROM Agencia
INNER JOIN Ciudad
ON Ciudad.IdCiudad = Agencia.IdCiudad_fk
INNER JOIN Estado
ON Estado.IdEstado = Ciudad.IdEstado_fk
INNER JOIN Pais
ON PAIS.IdPais = Estado.IdPais_fk
WHERE Pais.NombrePais <> 'Mexico' 
AND Pais.NombrePais <> 'Estados Unidos'
AND Agencia.Telefono IS NOT NULL
