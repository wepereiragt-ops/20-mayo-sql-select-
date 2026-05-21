/*1. Mostrar los datos de todas las regiones.*/
SELECT 
	regiones.cod_region AS código_región,
	regiones.nombre AS nombre_región,
	regiones.descripcion AS descripción_región
FROM
	regiones;
/*2. Obtener los datos de todos los municipios.*/
SELECT
	municipios.cod_muni AS código_municipio,
	municipios.nombre_municipio,
	municipios.cod_depto AS código_departamento
FROM 
	municipios
/*3. Mostrar todos los municipios ordenados por código de departamento.*/
SELECT 
	municipios.cod_depto,
	municipios.nombre_municipio
FROM 
	municipios
ORDER BY
	municipios.cod_depto ASC;
/*4. Listar los datos de todos los departamentos que pertenecen a la región con nombre
SurOriental.*/
SELECT 
	departamentos.*,
	regiones.nombre
FROM
	departamentos
	INNER JOIN regiones
	ON departamentos.cod_region = regiones.cod_region
WHERE
	regiones.nombre = "SurOriental";
/*5. Seleccionar a los ciudadanos que pertenecen al municipio con nombre Quetzaltenango, Los
datos a mostrar son DPI, nombre, apellido, dirección y teléfono móvil.*/
SELECT
	ciudadanos.dpi,
	CONCAT(ciudadanos.apellido, ", ", ciudadanos.nombre) AS nombre_ciudadano,
	ciudadanos.direccion,
	ciudadanos.tel_movil,
	municipios.nombre_municipio
FROM
	ciudadanos
	INNER JOIN municipios
	ON ciudadanos.cod_muni = municipios.cod_muni
WHERE
	municipios.nombre_municipio = "Quetzaltenango";
/*6. Mostrar todos los datos de los ciudadanos que tiene el apellido Pérez.*/
SELECT 
	*
FROM
	ciudadanos
WHERE
	ciudadanos.apellido LIKE '%Pérez%' OR ciudadanos.apellido LIKE '%Perez%';
/*7. Listar a todos los departamentos ordenados por código de región.*/
SELECT
	departamentos.cod_region,
	departamentos.cod_depto,
	departamentos.nombre_depto
FROM
	departamentos
ORDER BY departamentos.cod_region ASC;
/*8. Mostrar los datos de todos los ciudadanos que pertenecen al departamento Escuintla, ordenar
los datos por código de municipio y apellido.*/
SELECT
	municipios.cod_muni,
	departamentos.nombre_depto,
	ciudadanos.*
FROM
	ciudadanos
	INNER JOIN municipios
	ON ciudadanos.cod_muni = municipios.cod_muni
	INNER JOIN departamentos
	ON municipios.cod_depto = departamentos.cod_depto
WHERE
	departamentos.nombre_depto = "Escuintla"
ORDER BY
	municipios.cod_muni ASC,
	ciudadanos.apellido ASC;
/*9. Obtener todos los municipios que finalizan con la letra z.*/
SELECT 
	municipios.nombre_municipio
FROM 
	municipios
WHERE
	municipios.nombre_municipio LIKE '%z';
/*10. Mostrar dpi, nombre completo (concatenar nombre y apellido) y teléfono móvil de los
ciudadanos del municipio Mixco, ordenar los datos por apellido de forma descendente.*/
SELECT
	ciudadanos.apellido,
	municipios.nombre_municipio,
	ciudadanos.dpi,
	CONCAT(ciudadanos.nombre, " ", ciudadanos.apellido) AS nombre_ciudadano,
	ciudadanos.tel_movil
FROM
	ciudadanos
	INNER JOIN municipios
	ON ciudadanos.cod_muni = municipios.cod_muni
WHERE
	municipios.nombre_municipio = "Mixco"
ORDER BY ciudadanos.apellido DESC;
/*11 Mostrar todos los ciudadanos que poseen nivel Maestría y pertenecen al departamento
Guatemala, ordenar los datos por código de municipio y apellido.*/
SELECT
	ciudadanos.cod_muni,
	ciudadanos.apellido,
	nivelesacademicos.nombre,
	departamentos.nombre_depto,
	ciudadanos.*
FROM
	ciudadanos
	INNER JOIN nivelesacademicos
	ON ciudadanos.cod_nivel_acad = nivelesacademicos.cod_nivel_acad
	INNER JOIN municipios
	ON municipios.cod_muni = ciudadanos.cod_muni
	INNER JOIN departamentos
	ON departamentos.cod_depto = municipios.cod_depto
WHERE
	nivelesacademicos.nombre = "Magister" AND departamentos.nombre_depto = "Guatemala"
ORDER BY ciudadanos.cod_muni ASC,
			ciudadanos.apellido ASC;



