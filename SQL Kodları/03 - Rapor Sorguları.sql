-- Furkan OKUTAN

USE ParkSenseDB;

-- S1. Tüm otoparklar
SELECT * FROM Otopark;

-- S2. Sürücülerin adı, soyadı ve telefonu
SELECT Ad, Soyad, Telefon FROM Surucu;

-- S3. Elektrikli şarj yerleri
SELECT * FROM ParkYeri WHERE YerTuru = 'Elektrikli';

-- S4. Şu an boş olan elektrikli şarj yerleri
SELECT ParkYeriID, OtoparkID, YerKodu
FROM ParkYeri
WHERE YerTuru = 'Elektrikli' AND DoluMu = 0;

-- S5. Bakım gereken sensörler (arızalı veya pili 20'nin altında)
SELECT ParkYeriID, SeriNo, PilSeviyesi, Durum
FROM Sensor
WHERE Durum != 'Aktif' OR PilSeviyesi < 20
ORDER BY PilSeviyesi ASC;

-- S6. Otoparklar, pahalıdan ucuza
SELECT OtoparkAdi AS Otopark_Adi, Ilce, SaatlikUcret AS Saatlik_Ucret
FROM Otopark
ORDER BY SaatlikUcret DESC;

-- S7. Toplam park kaydı sayısı
SELECT COUNT(*) AS Toplam_Park_Kaydi FROM ParkKaydi;

-- S8. Toplam gelir ve ortalama ücret
SELECT SUM(Tutar) AS Toplam_Gelir, AVG(Tutar) AS Ortalama_Ucret FROM ParkKaydi;

-- S9. En düşük ve en yüksek ücret
SELECT MIN(Tutar) AS En_Dusuk_Ucret, MAX(Tutar) AS En_Yuksek_Ucret FROM ParkKaydi;

-- S10. Türüne göre park yeri sayısı
SELECT YerTuru, COUNT(*) AS Yer_Sayisi
FROM ParkYeri
GROUP BY YerTuru;

-- S11. En çok park eden araçlar (3 ve üzeri)
SELECT Plaka, COUNT(*) AS Park_Sayisi, SUM(Tutar) AS Toplam_Odeme
FROM ParkKaydi
GROUP BY Plaka
HAVING COUNT(*) >= 3
ORDER BY Toplam_Odeme DESC;

-- S12. 2'den fazla dolu yeri olan otoparklar
SELECT OtoparkID, COUNT(*) AS Dolu_Yer_Sayisi
FROM ParkYeri
WHERE DoluMu = 1
GROUP BY OtoparkID
HAVING COUNT(*) > 2
ORDER BY Dolu_Yer_Sayisi DESC;

-- S13. Ücreti 100 ile 200 TL arasındaki kayıtlar
SELECT KayitID, Plaka, Tutar
FROM ParkKaydi
WHERE Tutar BETWEEN 100 AND 200;

-- S14. İstanbul veya Ankara'daki sürücüler
SELECT Ad, Soyad, Sehir
FROM Surucu
WHERE Sehir IN ('İstanbul', 'Ankara');

-- S15. Plakası 34 ile başlayan araçlar
SELECT Plaka, Marka, Model FROM Arac WHERE Plaka LIKE '34%';

-- S16. Markasının 2. harfi 'o' olan araçlar
SELECT Plaka, Marka FROM Arac WHERE Marka LIKE '_o%';

-- S17. Soyadı 'oğlu' ile biten sürücüler
SELECT Ad, Soyad FROM Surucu WHERE Soyad LIKE '%oğlu';

-- S18. E-postası gmail olmayan sürücüler
SELECT Ad, Soyad, Eposta FROM Surucu WHERE Eposta NOT LIKE '%gmail%';

-- S19. Araç markaları (tekrarsız)
SELECT DISTINCT Marka FROM Arac;

-- S20. En pahalı 3 park ve KDV'li tutarı
SELECT KayitID, Plaka, Tutar, (Tutar * 1.20) AS KDV_Dahil_Tutar
FROM ParkKaydi
ORDER BY Tutar DESC
LIMIT 3;

-- S21. Sürücüsü kayıtlı araçlar (INNER JOIN)
SELECT Arac.Plaka, Arac.Marka, Surucu.Ad, Surucu.Soyad
FROM Arac
INNER JOIN Surucu
ON Arac.SurucuID = Surucu.SurucuID;

-- S22. Tüm araçlar, sürücüsü olmasa da (LEFT JOIN)
SELECT Arac.Plaka, Arac.Marka, Surucu.Ad, Surucu.Soyad
FROM Arac
LEFT JOIN Surucu
ON Arac.SurucuID = Surucu.SurucuID;

-- S23. Tüm sürücüler, aracı olmasa da (RIGHT JOIN)
SELECT Arac.Plaka, Arac.Marka, Surucu.Ad, Surucu.Soyad
FROM Arac
RIGHT JOIN Surucu
ON Arac.SurucuID = Surucu.SurucuID;

-- S24. Araçlar ve sürücüler (FULL JOIN)
SELECT Plaka, Marka, Ad, Soyad
FROM Arac
FULL JOIN Surucu
USING (SurucuID);

-- S25. Arızalı sensörün yeri (JOIN)
SELECT ParkYeri.OtoparkID, ParkYeri.YerKodu, Sensor.SeriNo, Sensor.SonSinyal
FROM Sensor
INNER JOIN ParkYeri
ON Sensor.ParkYeriID = ParkYeri.ParkYeriID
WHERE Sensor.Durum = 'Arızalı';

-- S26. Otoparklara göre gelir (400 TL üzeri)
SELECT ParkYeri.OtoparkID, COUNT(*) AS Park_Sayisi, SUM(ParkKaydi.Tutar) AS Toplam_Gelir
FROM ParkKaydi
INNER JOIN ParkYeri
ON ParkKaydi.ParkYeriID = ParkYeri.ParkYeriID
GROUP BY ParkYeri.OtoparkID
HAVING SUM(ParkKaydi.Tutar) > 400
ORDER BY Toplam_Gelir DESC;

-- S27. Araç türüne göre park sayısı ve ortalama ücret
SELECT Arac.AracTuru, COUNT(*) AS Park_Sayisi, AVG(ParkKaydi.Tutar) AS Ortalama_Ucret
FROM ParkKaydi
INNER JOIN Arac
ON ParkKaydi.Plaka = Arac.Plaka
GROUP BY Arac.AracTuru
ORDER BY Park_Sayisi DESC;

-- S28. E-postasında 'outlook' geçen sürücüler
SELECT Ad, Soyad, Eposta
FROM Surucu
WHERE Eposta LIKE '%outlook%';

-- S29. Markasının 3. harfi 'r' olan araçlar
SELECT Plaka, Marka, Model
FROM Arac
WHERE Marka LIKE '__r%';

-- S30. Saatlik ücreti 70 TL'den fazla olan otoparklar
SELECT OtoparkAdi, Ilce, SaatlikUcret
FROM Otopark
WHERE SaatlikUcret > 70
ORDER BY SaatlikUcret DESC;

-- S31. Ortalama ödemesi 150 TL'yi geçen araçlar
SELECT Plaka, AVG(Tutar) AS Ortalama_Ucret
FROM ParkKaydi
GROUP BY Plaka
HAVING AVG(Tutar) > 150
ORDER BY Ortalama_Ucret DESC;
