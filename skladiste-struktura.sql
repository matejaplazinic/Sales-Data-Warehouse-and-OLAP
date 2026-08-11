drop database if exists `skladiste`;
create database skladiste;
use skladiste;
DROP TABLE IF EXISTS `Vreme`;
CREATE TABLE Vreme (
    IdVre INT AUTO_INCREMENT PRIMARY KEY,
    Datum DATE,
    Sat INT,
    Mesec INT,
    Godina INT
);
DROP TABLE IF EXISTS `KORISNIK`;
CREATE TABLE KORISNIK (
    IdKor INT PRIMARY KEY AUTO_INCREMENT,
    Ime VARCHAR(50),
    Prezime VARCHAR(50)
);
DROP TABLE IF EXISTS `Pol`;
CREATE TABLE Pol (
    IdPol INT AUTO_INCREMENT PRIMARY KEY,
    Oznaka CHAR(1)
);
DROP TABLE IF EXISTS `Uzrast`;
CREATE TABLE Uzrast (
    IdUzr INT AUTO_INCREMENT PRIMARY KEY,
    Godiste INT
);
DROP TABLE IF EXISTS `MestoKupca`;
CREATE TABLE MestoKupca (
    IdMesK INT PRIMARY KEY,
    Naziv VARCHAR(30)
);
DROP TABLE IF EXISTS `MestoProdavca`;
CREATE TABLE MestoProdavca (
    IdMesP INT PRIMARY KEY,
    Naziv VARCHAR(30)
);
DROP TABLE IF EXISTS `Kategorija`;
CREATE TABLE Kategorija (
    IdKat INT PRIMARY KEY,
    Naziv VARCHAR(100)
);
DROP TABLE IF EXISTS `Artikal`;
CREATE TABLE Artikal (
    IdArt INT PRIMARY KEY,
    Naziv VARCHAR(100),
    Opis TEXT,
    Cena DECIMAL(10,2),
    Popust DECIMAL(5,2),
    Kolicina INT,
    IdKat INT,
    IdKor INT,
    FOREIGN KEY (IdKat) REFERENCES Kategorija(IdKat),
    FOREIGN KEY (IdKor) REFERENCES Korisnik(IdKor)
);
DROP TABLE IF EXISTS `Prodaja`;
CREATE TABLE Prodaja (
    IdProdaja INT NOT NULL,	
    IdKat INT NOT NULL,
    IdVre INT NOT NULL,
    IdPol INT NOT NULL,
    IdUzr INT NOT NULL,
    IdMesK INT NOT NULL,
    IdMesP INT NOT NULL,

    Iznos DECIMAL(10,2),
	BrojProdatih INT,

    PRIMARY KEY (IdKat,IdVre,IdPol,IdUzr,IdMesK,IdMesP)
);
DROP TABLE IF EXISTS `Recenzija`;
CREATE TABLE Recenzija (
    IdRec INT NOT NULL,
    
    IdVre INT NOT NULL,
    IdArt INT NOT NULL,
    IdPol INT NOT NULL,
    IdUzr INT NOT NULL,
    IdMesK INT NOT NULL,
    IdKor INT NOT NULL,
    Ocena INT,

    PRIMARY KEY (IdVre,IdArt,IdPol,IdUzr,IdMesK,IdKor)
);
DROP TABLE IF EXISTS `LASTCHANGE`;
CREATE TABLE LASTCHANGE (
    IdPos INT AUTO_INCREMENT PRIMARY KEY,
    Vreme TIMESTAMP
);
INSERT INTO LASTCHANGE(Vreme) VALUES ('2000-01-01 00:00:00');