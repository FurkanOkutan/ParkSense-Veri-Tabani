-- Furkan OKUTAN

USE ParkSenseDB;

-- G1. Sürücüye üyelik tipi sütunu ekle
ALTER TABLE Surucu ADD UyelikTipi VARCHAR(20);

-- G2. 1 ve 3 numaralı sürücüler Premium olsun
UPDATE Surucu SET UyelikTipi = 'Premium' WHERE SurucuID IN (1, 3);

-- G3. A-02 yerine araç girdi, dolu yap
UPDATE ParkYeri SET DoluMu = 1 WHERE ParkYeriID = 102;

-- G4. 104 numaralı yerin sensörü yenilendi
UPDATE Sensor SET Durum = 'Aktif' WHERE ParkYeriID = 104;
UPDATE Sensor SET PilSeviyesi = 100 WHERE ParkYeriID = 104;

-- G5. Beşiktaş otoparkının ücretine yüzde 10 zam
UPDATE Otopark SET SaatlikUcret = SaatlikUcret * 1.10 WHERE OtoparkID = 2;

-- G6. 12 numaralı park kaydını sil
DELETE FROM ParkKaydi WHERE KayitID = 12;

-- G7. Üyelik tipi sütununu sil
ALTER TABLE Surucu DROP COLUMN UyelikTipi;

-- G8. Tablonun adını değiştir, sonra geri al
RENAME TABLE ParkKaydi TO ParkHareketleri;
RENAME TABLE ParkHareketleri TO ParkKaydi;

-- G9. Geçici tablo oluştur ve sil
CREATE TABLE GeciciLog (LogID INT PRIMARY KEY, Mesaj VARCHAR(100));
DROP TABLE GeciciLog;
