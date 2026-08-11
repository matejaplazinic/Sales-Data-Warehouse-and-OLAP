
INSERT INTO MESTO (IdMes, Mesto) VALUES
(11,'Zrenjanin'),
(12,'Valjevo'),
(13,'Vranje'),
(14,'Leskovac'),
(15,'Sombor');
INSERT INTO KORISNIK VALUES
(11,'Marko','Markovic','061111111','marko@gmail.com',1995,'M',11),
(12,'Teodora','Simic','061111112','teodora@gmail.com',2002,'Z',12),
(13,'Vladimir','Ilic','061111113','vladimir@gmail.com',1985,'M',13),
(14,'Marija','Petrovic','061111114','marija@gmail.com',1999,'Z',14),
(15,'Nenad','Jankovic','061111115','nenad@gmail.com',1991,'M',15);
INSERT INTO KATEGORIJA VALUES
(11,'Gaming'),
(12,'Foto'),
(13,'Auto oprema'),
(14,'Kuhinja'),
(15,'Bašta');
INSERT INTO ARTIKAL VALUES
(11,'Gaming miš','RGB',50,5,25,11,11),
(12,'Canon EOS','Fotoaparat',900,10,4,12,12),
(13,'Auto kamera','Dash cam',130,0,10,13,13),
(14,'Blender','Kuhinjski',70,15,12,14,14),
(15,'Kosilica','Električna',220,5,3,15,15);
INSERT INTO NARUDZBINA VALUES
(11,11,'2026-02-05','09:10:00',50),
(12,12,'2026-02-06','10:20:00',900),
(13,13,'2026-02-07','11:30:00',130),
(14,14,'2026-02-08','12:40:00',70),
(15,15,'2026-02-09','13:50:00',220);
INSERT INTO STAVKA VALUES
(11,11,50,1),
(12,12,900,1),
(13,13,130,1),
(14,14,70,1),
(15,15,220,1);
INSERT INTO KORPA VALUES
(11,1,1),
(12,2,2),
(13,3,1),
(14,4,1),
(15,5,3);
INSERT INTO RECENZIJA VALUES
(11,11,5,'Odličan miš','2026-02-06','14:00:00'),
(12,12,4,'Super kamera','2026-02-07','15:00:00'),
(13,13,4,'Korisno','2026-02-07','16:00:00'),
(14,14,5,'Odličan blender','2026-02-08','17:00:00'),
(15,15,5,'Radi savršeno','2026-02-09','18:00:00');
