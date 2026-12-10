-- Created by Redgate Data Modeler (https://datamodeler.redgate-platform.com)
-- Last modification date: 2026-12-10 13:57:37.667




Create database AgroconectaV2;
go
use AgroconectaV2;
go

-- tables
-- Table: Products
CREATE TABLE Products (
    id int  Identity(1,1) Primary Key,
    code_product nchar(8)  NOT NULL,
    name nvarchar(50)  NOT NULL,
    extent int  NOT NULL,
    id_suppliers int  NOT NULL,
    suppliers_id int  NOT NULL,
    clients_id int  NOT NULL,
);

-- Table: category
CREATE TABLE category (
    id int  NOT NULL,
    name nvarchar  NOT NULL,
    products_id int  NOT NULL,
    CONSTRAINT category_pk PRIMARY KEY  (id)
);

-- Table: clients
CREATE TABLE clients (
    id int  NOT NULL,
    code_clients char(9)  NOT NULL,
    names nvarchar(50)  NOT NULL,
    firts_lastaname nvarchar(50)  NOT NULL,
    second_lastname nvarchar(50)  NOT NULL,
    type_document char(3)  NOT NULL,
    number_document char(11)  NOT NULL,
    cellphone char(9)  NOT NULL,
    email nvarchar(200)  NOT NULL,
    address nvarchar(200)  NOT NULL,
    ubigeo_id int  NOT NULL,
    CONSTRAINT clients_pk PRIMARY KEY  (id)
);

-- Table: orders
CREATE TABLE orders (
    id int  NOT NULL,
    code_orders char(12)  NOT NULL,
    id_clients int  NOT NULL,
    id_products int  NOT NULL,
    date datetime  NOT NULL,
    Products_id int  NOT NULL,
    CONSTRAINT orders_pk PRIMARY KEY  (id)
);

-- Table: suppliers
CREATE TABLE suppliers (
    id int  NOT NULL,
    code_supllier int  NOT NULL,
    names nvarchar(100)  NOT NULL,
    firts_lastname nvarchar(100)  NOT NULL,
    second_lastnames nvarchar(100)  NOT NULL,
    type_document char(3)  NOT NULL,
    number_document char(11)  NOT NULL,
    cellphone char(9)  NOT NULL,
    id_ranch int  NOT NULL,
    deleted_at int  NOT NULL,
    updated_at int  NOT NULL,
    CONSTRAINT suppliers_pk PRIMARY KEY  (id)
);

-- Table: ubigeo
CREATE TABLE ubigeo (
    id int  NOT NULL,
    district nchar(40)  NOT NULL,
    province nchar(20)  NOT NULL,
    departament nchar(30)  NOT NULL,
    CONSTRAINT ubigeo_pk PRIMARY KEY  (id)
);

-- foreign keys
-- Reference: Products_clients (table: Products)
ALTER TABLE Products ADD CONSTRAINT Products_clients
    FOREIGN KEY (clients_id)
    REFERENCES clients (id);

-- Reference: Products_suppliers (table: Products)
ALTER TABLE Products ADD CONSTRAINT Products_suppliers
    FOREIGN KEY (suppliers_id)
    REFERENCES suppliers (id);

-- Reference: category_Products (table: category)
ALTER TABLE category ADD CONSTRAINT category_Products
    FOREIGN KEY (products_id)
    REFERENCES Products (id);

-- Reference: clients_ubigeo (table: clients)
ALTER TABLE clients ADD CONSTRAINT clients_ubigeo
    FOREIGN KEY (ubigeo_id)
    REFERENCES ubigeo (id);

-- Reference: orders_Products (table: orders)
ALTER TABLE orders ADD CONSTRAINT orders_Products
    FOREIGN KEY (Products_id)
    REFERENCES Products (id);

-- End of file.
Insert Into dbo.ubigeo (district, province, departament ) values 
('Imperial', 'Canete', 'Lima');




Insert into dbo.clients (id,code_clients,names,firts_lastaname, second_lastname,type_document, number_document,cellphone,email,address, ubigeo_id) Values
('1','Env123451', 'Daniel', 'Leyva', 'Cespedes', 'Dni', '73832119', '974987291', 'danielleyvacespedes25@gmail.com', 'Urb.TercerMundo', '1')


update dbo.clients set names = 'Cesia' where id = 1

delete from dbo.clients where id= 1;

