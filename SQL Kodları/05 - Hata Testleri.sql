-- Furkan OKUTAN

-- Bu komutlar bilerek hata verir.
USE ParkSenseDB;

-- T1. Aynı veri tabanını ikinci kez oluştur (hata 1007)
CREATE DATABASE ParkSenseDB;

-- T2. Aynı numarayla ikinci otopark ekle (hata 1062)
INSERT INTO Otopark VALUES (1, 'Sahte Otopark', 'Kadıköy', 10, 10.00);

-- T3. Olmayan otoparka park yeri ekle (hata 1452)
INSERT INTO ParkYeri VALUES (999, 99, 'X-01', 0, 'Normal', 0);

-- T4. Olmayan park yerine sensör ekle (hata 1452)
INSERT INTO Sensor VALUES (555, 'PS-0555', 100, '2026-12-08 10:00:00', 'Aktif');

-- T5. Bir yere ikinci sensörü ekle (hata 1062)
INSERT INTO Sensor VALUES (101, 'PS-9999', 100, '2026-12-08 10:00:00', 'Aktif');

-- T6. Park kaydı olan aracı sil (hata 1451)
DELETE FROM Arac WHERE Plaka = '34ABC123';
