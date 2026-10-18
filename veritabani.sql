CREATE DATABASE Otel_Rezervasyon_ve_Konaklama_Sistemi;
GO

USE Otel_Rezervasyon_ve_Konaklama_Sistemi;
GO

CREATE TABLE roller(
    Rollid INT IDENTITY(1,1) PRIMARY KEY,
    Rolladi NVARCHAR(50) NOT NULL
);

CREATE TABLE kullanicilar(
    Kullaniciid INT IDENTITY(1,1) PRIMARY KEY,
    Eposta NVARCHAR(100) NOT NULL,
    Sifre NVARCHAR(100) NOT NULL,
    Rollid INT FOREIGN KEY REFERENCES roller(Rollid),
    olusturulmatarihi DATETIME DEFAULT GETDATE()
);

CREATE TABLE musteriler(
    Musteriid INT IDENTITY(1,1) PRIMARY KEY,
    Kullaniciid INT FOREIGN KEY REFERENCES kullanicilar(Kullaniciid),
    Ad NVARCHAR(50) NOT NULL,
    Soyad NVARCHAR(50) NOT NULL,
    Kimlikno NVARCHAR(11) NOT NULL,
    Telefon NVARCHAR(20),
    Adres NVARCHAR(250)
);

CREATE TABLE personeller(
    Personelid INT IDENTITY(1,1) PRIMARY KEY,
    Kullaniciid INT FOREIGN KEY REFERENCES kullanicilar(Kullaniciid),
    Ad NVARCHAR(50) NOT NULL,
    Soyad NVARCHAR(50) NOT NULL,
    Pozisyon NVARCHAR(50) NOT NULL,
    Isebaslamatarihi DATE NOT NULL
);

CREATE TABLE odatipleri(
    Odatipid INT IDENTITY(1,1) PRIMARY KEY,
    Tipadi NVARCHAR(50) NOT NULL,
    Aciklama NVARCHAR(250),
    Kapasite INT NOT NULL,
    Gecelikfiyat DECIMAL(18,2) NOT NULL
);

CREATE TABLE odalar(
    Odaid INT IDENTITY(1,1) PRIMARY KEY,
    Odanumarasi NVARCHAR(10) NOT NULL,
    Katnumarasi INT NOT NULL,
    Odatipid INT FOREIGN KEY REFERENCES odatipleri(Odatipid),
    Durum NVARCHAR(50)
);

CREATE TABLE rezervasyonlar(
    Rezervasyonid INT IDENTITY(1,1) PRIMARY KEY,
    Musteriid INT FOREIGN KEY REFERENCES musteriler(Musteriid),
    Giristarihi DATE NOT NULL,
    Cikistarihi DATE NOT NULL,
    Toplamtutar DECIMAL(18,2) NOT NULL,
    Durum NVARCHAR(50),
    Olusturulmatarihi DATETIME DEFAULT GETDATE()
);

CREATE TABLE rezervasyondetaylari(
    Rezervasyondetayid INT IDENTITY(1,1) PRIMARY KEY,
    Rezervasyonid INT FOREIGN KEY REFERENCES rezervasyonlar(Rezervasyonid),
    Odaid INT FOREIGN KEY REFERENCES odalar(Odaid),
    Odafiyati DECIMAL(18,2) NOT NULL
);

CREATE TABLE hizmetler(
    Hizmetid INT IDENTITY(1,1) PRIMARY KEY,
    Hizmetadi NVARCHAR(50) NOT NULL,
    Fiyat DECIMAL(18,2) NOT NULL
);

CREATE TABLE odemeler(
    Odemeid INT IDENTITY(1,1) PRIMARY KEY,
    Rezervasyonid INT FOREIGN KEY REFERENCES rezervasyonlar(Rezervasyonid), -- Buradaki yazım hatası düzeltildi
    Tutar DECIMAL(18,2) NOT NULL,
    Odemetarihi DATETIME DEFAULT GETDATE(),
    Odemeyontemi NVARCHAR(50),
    Durum NVARCHAR(50)
);















