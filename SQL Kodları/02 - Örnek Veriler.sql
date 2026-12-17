-- Furkan OKUTAN

USE ParkSenseDB;

-- Otoparklar
INSERT INTO Otopark VALUES (1, 'Kadıköy Rıhtım Otoparkı', 'Kadıköy', 120, 60.00);
INSERT INTO Otopark VALUES (2, 'Beşiktaş Meydan Otoparkı', 'Beşiktaş', 80, 75.00);
INSERT INTO Otopark VALUES (3, 'Ümraniye AVM Otoparkı', 'Ümraniye', 300, 40.00);
INSERT INTO Otopark VALUES (4, 'Ataşehir Finans Otoparkı', 'Ataşehir', 150, 90.00);

-- Park yerleri
INSERT INTO ParkYeri VALUES (101, 1, 'A-01', 0, 'Normal', 1);
INSERT INTO ParkYeri VALUES (102, 1, 'A-02', 0, 'Engelli', 0);
INSERT INTO ParkYeri VALUES (103, 1, 'A-03', 0, 'Elektrikli', 1);
INSERT INTO ParkYeri VALUES (104, 1, 'B-01', -1, 'Normal', 0);
INSERT INTO ParkYeri VALUES (201, 2, 'A-01', 0, 'Normal', 1);
INSERT INTO ParkYeri VALUES (202, 2, 'A-02', 0, 'Elektrikli', 0);
INSERT INTO ParkYeri VALUES (203, 2, 'A-03', 0, 'Normal', 1);
INSERT INTO ParkYeri VALUES (301, 3, 'P1-01', -1, 'Normal', 1);
INSERT INTO ParkYeri VALUES (302, 3, 'P1-02', -1, 'Normal', 1);
INSERT INTO ParkYeri VALUES (304, 3, 'P2-01', -2, 'Elektrikli', 1);
INSERT INTO ParkYeri VALUES (401, 4, 'K1-01', 1, 'Elektrikli', 1);
INSERT INTO ParkYeri VALUES (402, 4, 'K1-02', 1, 'Normal', 0);

-- Sensörler
INSERT INTO Sensor VALUES (101, 'PS-0101', 88, '2026-12-08 09:15:00', 'Aktif');
INSERT INTO Sensor VALUES (102, 'PS-0102', 15, '2026-12-08 09:14:30', 'Aktif');
INSERT INTO Sensor VALUES (103, 'PS-0103', 92, '2026-12-08 09:15:10', 'Aktif');
INSERT INTO Sensor VALUES (104, 'PS-0104', 0, '2026-12-02 18:40:00', 'Arızalı');
INSERT INTO Sensor VALUES (201, 'PS-0201', 76, '2026-12-08 09:13:55', 'Aktif');
INSERT INTO Sensor VALUES (202, 'PS-0202', 64, '2026-12-08 09:15:02', 'Aktif');
INSERT INTO Sensor VALUES (203, 'PS-0203', 9, '2026-12-08 09:12:47', 'Aktif');
INSERT INTO Sensor VALUES (301, 'PS-0301', 81, '2026-12-08 09:15:20', 'Aktif');
INSERT INTO Sensor VALUES (302, 'PS-0302', 70, '2026-12-08 09:14:11', 'Aktif');
INSERT INTO Sensor VALUES (304, 'PS-0304', 47, '2026-12-08 09:15:05', 'Aktif');
INSERT INTO Sensor VALUES (401, 'PS-0401', 99, '2026-12-08 09:15:30', 'Aktif');
INSERT INTO Sensor VALUES (402, 'PS-0402', 83, '2026-12-08 09:14:44', 'Aktif');

-- Sürücüler
INSERT INTO Surucu VALUES (1, 'Ahmet', 'Yılmaz', '5321112233', 'ahmet.yilmaz@gmail.com', 'İstanbul', '2026-09-01');
INSERT INTO Surucu VALUES (2, 'Ayşe', 'Demir', '5332223344', 'ayse.demir@hotmail.com', 'İstanbul', '2026-09-15');
INSERT INTO Surucu VALUES (3, 'Mehmet', 'Kaya', '5343334455', 'mehmet.kaya@gmail.com', 'Ankara', '2026-10-02');
INSERT INTO Surucu VALUES (4, 'Zeynep', 'Arslan', '5354445566', 'zeynep.arslan@outlook.com', 'İzmir', '2026-10-20');
INSERT INTO Surucu VALUES (5, 'Can', 'Öztürk', '5365556677', 'can.ozturk@gmail.com', 'İstanbul', '2026-11-03');
INSERT INTO Surucu VALUES (7, 'Burak', 'Türkoğlu', '5387778899', 'burak.turkoglu@gmail.com', 'Ankara', '2026-11-25');
INSERT INTO Surucu VALUES (8, 'Selin', 'Karaca', '5398889900', 'selin.karaca@hotmail.com', 'İstanbul', '2026-12-01');

-- Araçlar
INSERT INTO Arac VALUES ('34ABC123', 1, 'Togg', 'T10X', 'Elektrikli');
INSERT INTO Arac VALUES ('34KLM456', 1, 'Renault', 'Clio', 'Benzinli');
INSERT INTO Arac VALUES ('34DEF789', 2, 'Toyota', 'Corolla', 'Hibrit');
INSERT INTO Arac VALUES ('06GHJ321', 3, 'Fiat', 'Egea', 'Dizel');
INSERT INTO Arac VALUES ('35MNP654', 4, 'Tesla', 'Model Y', 'Elektrikli');
INSERT INTO Arac VALUES ('34RST987', 5, 'Volkswagen', 'Golf', 'Benzinli');
INSERT INTO Arac VALUES ('06ZZA258', 7, 'Toyota', 'C-HR', 'Hibrit');
INSERT INTO Arac VALUES ('06FT404', NULL, 'Ford', 'Focus', 'Dizel');

-- Park kayıtları
INSERT INTO ParkKaydi VALUES (1, '34ABC123', 103, '2026-12-01 08:30:00', '2026-12-01 11:30:00', 180.00);
INSERT INTO ParkKaydi VALUES (2, '34DEF789', 201, '2026-12-01 09:00:00', '2026-12-01 10:00:00', 75.00);
INSERT INTO ParkKaydi VALUES (3, '06GHJ321', 301, '2026-12-01 12:00:00', '2026-12-01 14:00:00', 80.00);
INSERT INTO ParkKaydi VALUES (4, '34ABC123', 401, '2026-12-02 09:00:00', '2026-12-02 13:00:00', 360.00);
INSERT INTO ParkKaydi VALUES (5, '35MNP654', 304, '2026-12-02 10:15:00', '2026-12-02 11:15:00', 40.00);
INSERT INTO ParkKaydi VALUES (6, '34RST987', 101, '2026-12-03 07:45:00', '2026-12-03 09:45:00', 120.00);
INSERT INTO ParkKaydi VALUES (7, '34KLM456', 203, '2026-12-03 18:00:00', '2026-12-03 21:00:00', 225.00);
INSERT INTO ParkKaydi VALUES (8, '34ABC123', 103, '2026-12-04 08:30:00', '2026-12-04 10:30:00', 120.00);
INSERT INTO ParkKaydi VALUES (9, '06ZZA258', 402, '2026-12-05 11:00:00', '2026-12-05 12:00:00', 90.00);
INSERT INTO ParkKaydi VALUES (10, '34DEF789', 203, '2026-12-05 19:00:00', '2026-12-05 22:00:00', 225.00);
INSERT INTO ParkKaydi VALUES (11, '06FT404', 302, '2026-12-05 14:00:00', '2026-12-05 15:00:00', 40.00);
INSERT INTO ParkKaydi VALUES (12, '35MNP654', 202, '2026-12-06 09:30:00', '2026-12-06 12:30:00', 225.00);
INSERT INTO ParkKaydi VALUES (13, '34ABC123', 401, '2026-12-06 10:00:00', '2026-12-06 11:00:00', 90.00);
INSERT INTO ParkKaydi VALUES (14, '34RST987', 301, '2026-12-06 15:00:00', '2026-12-06 19:00:00', 160.00);
INSERT INTO ParkKaydi VALUES (15, '34DEF789', 101, '2026-12-07 08:00:00', '2026-12-07 10:00:00', 120.00);
INSERT INTO ParkKaydi VALUES (16, '34ABC123', 103, '2026-12-08 08:30:00', '2026-12-08 12:30:00', 240.00);
