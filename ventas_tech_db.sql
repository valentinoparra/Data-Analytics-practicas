--Crear DataBase para la entrega

create database Pre_entrega_M3;

--Usar DataBase
use Pre_entrega_M3;

--DROP para borrar tablas que pueden ser repetidas (la consulta da error ya que no existen estas tablas en esta database   )

drop table if exists ventas;
drop table if exists productos;
drop table if exists clientes;
drop table if exists categorias;

--crear las primeras tablas y su estructura

create table categorias ( 
ID_categoria int not null identity (1,1) primary key,
nombre_categoria varchar (50) not null,
descripcion varchar (200));

select * from categorias ;

create table clientes (
ID_clientes int not null identity (1,1) primary key,
nombre varchar (100) not null,
email varchar(100) unique,
ciudad varchar (50),
fecha_registro date not null );

select*from clientes;

create table productos (
ID_producto int not null identity (1,1) primary key,
nombre_producto varchar (100) not null,
ID_categoria int foreign key references categorias (ID_categoria),
precio decimal (10,2) not null,
stock int default 0,
activo bit default 1);

select*from productos;

create table ventas (
ID_ventas int not null identity (1,1) primary key,
ID_clientes int foreign key references clientes (ID_clientes),
ID_productos int foreign key references productos (ID_producto),
cantidad int not null,
precio_unitario decimal (10,2) not null,
fecha_venta date not null );

select*from ventas;

-- INSER INTO  para agregar datos a las tablas

INSERT INTO categorias (nombre_categoria, descripcion)
VALUES
  ('Computación',    'Laptops, PCs y monitores'),
  ( 'Accesorios',     'Periféricos y complementos'),
  ( 'Audio',          'Auriculares y parlantes'),
  ( 'Almacenamiento', 'Discos y memorias');

INSERT INTO clientes (nombre, email, ciudad, fecha_registro)
VALUES
  ('María López',  'maria@mail.com',  'Buenos Aires', '2024-01-05'),
  ('Carlos Ruiz',  'carlos@mail.com', 'Córdoba',      '2024-01-10'),
  ('Ana Gómez',    'ana@mail.com',    'Rosario',      '2024-02-01'),
  ('Pedro Sanz',   'pedro@mail.com',  'Mendoza',      '2024-02-15'),
  ('Laura Torres', 'laura@mail.com',  'Tucumán',      '2024-03-01');

INSERT INTO productos (nombre_producto, id_categoria, precio, stock, activo)
VALUES
  ('Laptop Pro 15',      1, 1200.00, 15, 1),
  ('Mouse Inalámbrico',  2,   28.00, 80, 1),
  ('Monitor 4K 27',      1,  450.00, 12, 1),
  ('Auriculares BT Pro', 3,  120.00, 35, 1),
  ('SSD Externo 1TB',    4,  130.00, 18, 1),
  ('Teclado Mecánico',   2,   95.00, 40, 1);

INSERT INTO ventas (id_clientes, id_productos, cantidad, precio_unitario, fecha_venta)
VALUES
  (  1, 1, 2, 1200.00, '2024-03-05'),
  (  2, 2, 5,   28.00, '2024-03-06'),
  (  3, 3, 1,  450.00, '2024-03-07'),
  (  1, 4, 2,  120.00, '2024-03-08'),
  (  4, 5, 3,  130.00, '2024-03-10'),
  (  2, 6, 4,   95.00, '2024-03-11'),
  (  5, 1, 1, 1200.00, '2024-03-12'),
  (  3, 2, 8,   28.00, '2024-03-13'),
  (  4, 4, 1,  120.00, '2024-03-14'),
  ( 5, 3, 2,  450.00, '2024-03-15');







