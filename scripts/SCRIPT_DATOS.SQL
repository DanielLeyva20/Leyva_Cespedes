

-- End of file.
Insert Into dbo.ubigeo (district, province, departament ) values 
('Imperial', 'Canete', 'Lima');




Insert into dbo.clients (id,code_clients,names,firts_lastaname, second_lastname,type_document, number_document,cellphone,email,address, ubigeo_id) Values
('1','Env123451', 'Daniel', 'Leyva', 'Cespedes', 'Dni', '73832119', '974987291', 'danielleyvacespedes25@gmail.com', 'Urb.TercerMundo', '1')


update dbo.clients set names = 'Cesia' where id = 1

delete from dbo.clients where id= 1;