INSERT INTO roller (Rolladi) VALUES
('yönetici'),
('resepsiyonist'),
('kat hizmetleri'),
('musteri');

INSERT INTO kullanicilar (Eposta,Sifre,Rollid,olusturulmatarihi) VALUES
('ahmet.yılmaz@otel.com','yntc#2026',1,'2025-03-10 09:00:00'),
('zeynep.kaya@otel.com','rsp$4829',2,'2025-05-14 10:30:00'),
('murat.demir@otel.com', 'Kat*7391', 3, '2025-08-01 08:15:00'),
('burak.ozkan@gmail.com', 'Brk.849201', 4, '2026-10-12 14:22:10'),
('selin.ardic@hotmail.com', 'Sln_2026', 4, '2026-11-02 19:45:33'),
('emre.karahan@outlook.com', 'Emr#9931', 4, '2026-11-18 11:12:05'),
('elif.sarioglu@gmail.com', 'Elf*5510', 4, '2026-11-20 16:08:40'),
('caner.toprak@yahoo.com', 'Cnr!3048', 4, '2026-12-01 21:19:00');

INSERT INTO personeller (Kullaniciid,Ad,Soyad,Pozisyon,Isebaslamatarihi) VALUES
(1,'ahmet','yılmaz','otel müdürü','2025-03-10'),
(2,'zeynep','kaya','ön büro ve resepsiyon şefi','2025-05-15'),
(3,'murat','demir','kat hizmetleri sorumlusu','2025-08-01');

INSERT INTO musteriler (Kullaniciid,Ad,Soyad,Kimlikno,Telefon,Adres) VALUES
(4, 'Burak', 'Ozkan', '14839205642', '05324189023', 'Caferaga Mah. Moda Cad. No:42 D:6 Kadikoy / Istanbul'),
(5, 'Selin', 'Ardic', '27591463816', '05417823419', 'Cankaya Mah. Tunali Hilmi Cad. No:118/4 Cankaya / Ankara'),
(6, 'Emre', 'Karahan', '36482917550', '05056931284', 'Bostanli Mah. Cemal Gursel Cad. No:215 D:9 Karsiyaka / Izmir'),
(NULL, 'Hakan', 'Celik', '49173582616', '05339204761', 'Fener Mah. Tekelioglu Cad. No:64 Muratpasa / Antalya'),
(7, 'Elif', 'Sarioglu', '58264193716', '05543198502', 'Nilufer Mah. Fatih Sultan Mehmet Bulv. No:88 Nilufer / Bursa'),
(8, 'Caner', 'Toprak', '61948275394', '05368402915', 'Inonu Mah. Turgut Ozal Bulv. No:31 Yesilyurt / Malatya');

INSERT INTO odatipleri (Tipadi,Aciklama,Kapasite,Gecelikfiyat) VALUES
('Standart Tek Kisilik', '1 adet tek kisilik yatak, klima, ucretsiz Wi-Fi ve calisma masasi', 1, 2400.00),
('Standart Cift Kisilik', '1 adet cift kisilik yatak, sehir manzarasi, minibar ve akilli TV', 2, 3600.00),
('Deluxe Deniz Manzarali', 'Genis balkon, deniz manzarasi, king-size yatak ve kahve makinesi', 2, 5200.00),
('Aile Odasi', '2 ayri yatak odasi, 1 cift ve 2 tek kisilik yatak, genis banyo', 4, 6800.00),
('Kral Dairesi (Suite)', 'Panoramik manzara, ozel oturma salonu, jakuzi ve VIP ikram seti', 4, 12500.00);

INSERT INTO odalar (Odanumarasi,Katnumarasi,Odatipid,Durum) VALUES
('101', 1, 1, 'Bos'),
('102', 1, 2, 'Dolu'),
('103', 1, 2, 'Temizlikte'),
('201', 2, 3, 'Dolu'),
('202', 2, 3, 'Bos'),
('301', 3, 4, 'Dolu'),
('302', 3, 4, 'Bakimda'),
('401', 4, 5, 'Bos');

INSERT INTO rezervasyonlar (Musteriid,Giristarihi,Cikistarihi,Toplamtutar,Durum,Olusturulmatarihi) VALUES
(1, '2026-11-10', '2026-11-13', 7200.00,  'Tamamlandi',    '2026-10-25 13:10:00'),
(2, '2026-12-03', '2026-12-06', 10800.00, 'Onaylandi',     '2026-11-28 17:40:00'),
(3, '2026-12-04', '2026-12-08', 48000.00, 'Onaylandi',     '2026-11-21 10:15:00'),
(4, '2026-12-18', '2026-12-21', 37500.00, 'Onay Bekliyor', '2026-12-04 15:50:00'),
(5, '2026-11-22', '2026-11-24', 10400.00, 'Iptal Edildi',  '2026-11-15 12:05:00'), 
(6, '2026-12-28', '2027-01-02', 26000.00, 'Onaylandi',     '2026-12-02 20:30:00'); 

INSERT INTO hizmetler (Hizmetadi,Fiyat) VALUES
('Acik Bufe Kahvalti', 450.00),
('Havaalani VIP Transfer', 1600.00),
('Spa ve Masaj Paketi', 2200.00),
('Kuru Temizleme ve Utuleme', 350.00),
('Oda Servisi Aksam Yemegi', 950.00),
('Gunluk Kapali Otopark', 250.00);

INSERT INTO odemeler (Rezervasyonid,Tutar,Odemetarihi,Odemeyontemi,Durum) VALUES
(1, 7200.00,  '2026-10-25 13:12:00', 'Kredi Karti', 'Odendi'),
(2, 10800.00, '2026-11-29 09:45:00', 'Havale/EFT',  'Odendi'),
(3, 24000.00, '2026-11-21 10:20:00', 'Kredi Karti', 'Odendi'),     
(3, 24000.00, '2026-12-08 11:00:00', 'Nakit',       'Beklemede'),  
(4, 37500.00, '2026-12-04 15:50:00', 'Kredi Karti', 'Odenmedi'),
(5, 10400.00, '2026-11-19 14:30:00', 'Kredi Karti', 'Iade Edildi'),
(6, 26000.00, '2026-12-02 20:35:00', 'Havale/EFT',  'Odendi');