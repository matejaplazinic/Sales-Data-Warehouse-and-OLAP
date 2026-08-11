USE operativna_baza;

INSERT INTO MESTO (IdMes, Mesto) VALUES
(1,'Beograd'),
(2,'Novi Sad'),
(3,'Čačak'),
(4,'Kragujevac'),
(5,'Subotica'),
(6,'Niš'),
(7,'Kraljevo'),
(8,'Ub'),
(9,'Pirot'),
(10,'Kopaonik');


INSERT INTO KORISNIK VALUES
(1,'Mateja','Plazinic','0638448897','mateja@gmail.com',2003,'M',3),
(2,'Jovana','Jovanovic','062222222','jovana@gmail.com',1998,'Z',6),
(3,'Petar','Petrovic','063333333','petar@gmail.com',1990,'M',1),
(4,'Ana','Anic','064444444','ana@gmail.com',2000,'Z',4),
(5,'Nikola','Nikolic','065555555','nikola@gmail.com',1988,'M',5),
(6,'Selena','Pavlovic','066666666','selena@gmail.com',1997,'Z',2),
(7,'Luka','Lukic','067777777','luka@gmail.com',2001,'M',7),
(8,'Ivana','Ivanovic','068888888','ivana@gmail.com',1993,'Z',8),
(9,'Stefan','Stefanovic','069999999','stefan@gmail.com',1996,'M',9),
(10,'Milena','Milenkovic','060000000','milena@gmail.com',1999,'Z',10);

INSERT INTO KATEGORIJA VALUES
(1,'Telefon'),
(2,'Laptop'),
(3,'TV'),
(4,'Knjige'),
(5,'Sport'),
(6,'Igračke'),
(7,'Nameštaj'),
(8,'Odeća'),
(9,'Alat'),
(10,'Audio');

INSERT INTO ARTIKAL VALUES
(1,'iPhone 17','Nov',800,0,5,1,1),
(2,'Samsung S22','Nov',700,5,10,2,1),
(3,'Dell XPS','Laptop',1200,10,3,3,2),
(4,'LG OLED','Televizor',1500,15,2,4,3),
(5,'Clean Code','Knjiga',40,0,20,5,4),
(6,'Tegovi','Set tegova',120,5,8,6,5),
(7,'Lego set','Kocke',60,0,15,7,6),
(8,'Sto','Radni sto',200,10,4,8,7),
(9,'Jakna','Zimska',90,20,12,9,8),
(10,'Bušilica','Električna',110,0,6,10,9);

INSERT INTO NARUDZBINA VALUES
(1,2,'2026-01-10','10:15:00',800),
(2,3,'2026-01-11','11:20:00',700),
(3,4,'2026-01-12','12:30:00',1200),
(4,5,'2026-01-13','13:00:00',1500),
(5,6,'2026-01-14','14:45:00',40),
(6,7,'2026-01-15','15:10:00',120),
(7,8,'2026-01-16','16:25:00',60),
(8,9,'2026-01-17','17:40:00',200),
(9,10,'2026-01-18','18:05:00',90),
(10,1,'2026-01-20','10:00:00',110);

INSERT INTO STAVKA VALUES
(1,1,800,1),
(2,2,700,1),
(3,3,1200,1),
(4,4,1500,1),
(5,5,40,1),
(6,6,120,1),
(7,7,60,1),
(8,8,200,1),
(9,9,90,1),
(10,10,110,1),
(1,5,40,1),
(2,7,60,1);

INSERT INTO KORPA VALUES
(1,2,1),
(1,3,1),
(2,1,1),
(3,4,1),
(4,5,2),
(5,6,1),
(6,7,3),
(7,8,1),
(8,9,2),
(9,10,1);

INSERT INTO RECENZIJA VALUES
(2,1,5,'Odličan telefon','2026-01-20','10:00:00'),
(3,2,4,'Vrlo dobar','2026-01-20','11:00:00'),
(4,3,5,'Top laptop','2026-01-21','12:00:00'),
(5,4,3,'Skup ali dobar','2026-01-21','13:00:00'),
(6,5,5,'Sjajna knjiga','2026-01-22','14:00:00'),
(7,6,4,'Kvalitetno','2026-01-22','15:00:00'),
(8,7,5,'Deca oduševljena','2026-01-23','16:00:00'),
(9,8,4,'Stabilan sto','2026-01-23','17:00:00'),
(10,9,3,'Može bolje','2026-01-24','18:00:00'),
(1,10,5,'Radi super','2026-01-24','19:00:00');
