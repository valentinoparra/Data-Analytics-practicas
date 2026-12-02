--modulo2_unidad1_diseno.sql--

create database modulo3;

use modulo3;

CREATE TABLE cliente (
ID_clientes INT NOT NULL IDENTITY(1,1)PRIMARY KEY, 
nombre varchar (100) not null,
perfil_bio text not null,
fecha_registro date not null);

 SELECT * FROM cliente;


CREATE TABLE producto (
IDproducto INT NOT NULL IDENTITY (1,1)PRIMARY KEY,
descripcion varchar (255) not null,
precio decimal (10,2) not null,
esta_activo varchar (2) not null );
 
 SELECT * FROM producto;

-- int para los datos que son numeros enteros y sin decimales--
-- not null para que en las columnas no se acepten espacios vacios--
-- identity (1,1) para que exista una serie y se vaya aumentando de a uno cada vez que se agregue otra fila--
-- primarey key para identificar ese atributo como unico--
-- varchar para escribir un texto/ dato con un numero de caracteres limitado
-- text un espacio para textos muy largos--
-- date para solo identifcar solo como fecha (año,mes,dia)
-- decimal para la seccion del precio donde acepta hasta 10  digitos y dos decimales--
-- De aquí hacia abajo puedes ejecutar tranquilo:
USE modulo3;
SELECT * FROM cliente;
SELECT * FROM producto;


