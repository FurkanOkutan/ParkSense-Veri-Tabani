-- Furkan OKUTAN

-- Veri tabanı
DROP DATABASE IF EXISTS ParkSenseDB;
CREATE DATABASE ParkSenseDB;
USE ParkSenseDB;

-- Otoparklar
CREATE TABLE Otopark (
    OtoparkID INT PRIMARY KEY,
    OtoparkAdi VARCHAR(50),
    Ilce VARCHAR(30),
    Kapasite SMALLINT,
    SaatlikUcret DECIMAL(6,2)
);

-- Park yerleri (bir otoparkın çok park yeri var)
CREATE TABLE ParkYeri (
    ParkYeriID INT PRIMARY KEY,
    OtoparkID INT,
    YerKodu VARCHAR(10),
    Kat TINYINT,
    YerTuru VARCHAR(20),
    DoluMu BOOL,
    FOREIGN KEY (OtoparkID) REFERENCES Otopark(OtoparkID)
);

-- Sensörler (her park yerinde bir sensör)
CREATE TABLE Sensor (
    ParkYeriID INT PRIMARY KEY,
    SeriNo VARCHAR(20),
    PilSeviyesi TINYINT,
    SonSinyal DATETIME,
    Durum VARCHAR(10),
    FOREIGN KEY (ParkYeriID) REFERENCES ParkYeri(ParkYeriID)
);

-- Sürücüler
CREATE TABLE Surucu (
    SurucuID INT PRIMARY KEY,
    Ad VARCHAR(50),
    Soyad VARCHAR(50),
    Telefon CHAR(10),
    Eposta VARCHAR(100),
    Sehir VARCHAR(30),
    KayitTarihi DATE
);

-- Araçlar (bir sürücünün çok aracı olabilir)
CREATE TABLE Arac (
    Plaka VARCHAR(10) PRIMARY KEY,
    SurucuID INT,
    Marka VARCHAR(30),
    Model VARCHAR(30),
    AracTuru VARCHAR(20),
    FOREIGN KEY (SurucuID) REFERENCES Surucu(SurucuID)
);

-- Park kayıtları (hangi araç, nereye, ne zaman)
CREATE TABLE ParkKaydi (
    KayitID INT PRIMARY KEY,
    Plaka VARCHAR(10),
    ParkYeriID INT,
    GirisZamani DATETIME,
    CikisZamani DATETIME,
    Tutar DECIMAL(7,2),
    FOREIGN KEY (Plaka) REFERENCES Arac(Plaka),
    FOREIGN KEY (ParkYeriID) REFERENCES ParkYeri(ParkYeriID)
);
