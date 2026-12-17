<p align="center">
  <img src="ParkSense%20Logo.png" width="240" alt="ParkSense logosu">
</p>

<h1 align="center">ParkSense</h1>

<p align="center">
  <b>Akıllı Otopark Veri Tabanı</b><br>
  MySQL 8.0 · MySQL Workbench 8.0
</p>

## Proje hakkında

AVM'lerde ve kalabalık otoparklarda boş yer ararken katları dolaşmak can sıkıcı. ParkSense; park yerlerini, her yere bağlı sensörleri, araçları, sürücüleri ve giriş-çıkış kayıtlarını tutan bir MySQL veri tabanı. Arayüzü yok, bütün raporlar SQL sorgularıyla alınıyor.

Doğuş Üniversitesi Meslek Yüksekokulu, Bilgisayar Programcılığı Programı, Veri Tabanı Yönetim Sistemleri dersi dönem projesi.

## Tablolar

| Tablo | Ne tutar? | Birincil anahtar | Yabancı anahtar |
|---|---|---|---|
| Otopark | Ad, ilçe, kapasite, saatlik ücret | OtoparkID | |
| ParkYeri | Yer kodu, kat, tür, dolu mu | ParkYeriID | OtoparkID |
| Sensor | Seri no, pil seviyesi, son sinyal, durum | ParkYeriID | ParkYeriID |
| Surucu | Ad, soyad, telefon, e-posta, şehir | SurucuID | |
| Arac | Plaka, marka, model, araç türü | Plaka | SurucuID |
| ParkKaydi | Giriş ve çıkış zamanı, tutar | KayitID | Plaka, ParkYeriID |

Örnek verilerde 59 kayıt var: 4 otopark, 12 park yeri, 12 sensör, 7 sürücü, 8 araç, 16 park kaydı.

## ER diyagramı

MySQL Workbench ile çizildi.

![ER diyagramı](Diyagramlar/01%20-%20ER%20Diyagram%C4%B1.png)

## Normalizasyon

Örnek verilerle ilk tablodan 3. Normal Form'a (3NF) kadar:

![Normalizasyon](Diyagramlar/02%20-%20Normalizasyon.png)

## Nasıl çalıştırılır?

MySQL Workbench'te `SQL Kodları` klasöründeki dosyaları sırayla açıp çalıştırın:

| Sıra | Dosya | Ne yapar? |
|---|---|---|
| 1 | `01 - Tablolar.sql` | Veri tabanını ve 6 tabloyu oluşturur |
| 2 | `02 - Örnek Veriler.sql` | 59 örnek kaydı ekler |
| 3 | `03 - Rapor Sorguları.sql` | 31 rapor sorgusu (S1-S31) |
| 4 | `04 - Güncelleme İşlemleri.sql` | ALTER, UPDATE, DELETE, RENAME, DROP örnekleri |
| 5 | `05 - Hata Testleri.sql` | Bilerek hata veren 6 işlem |

`05` numaralı dosyadaki komutların hepsi hata verir, bu beklenen bir durum. Her şeyi baştan denemek için `01` numaralı dosyadan başlayın.

## Örnek sorgu

Otoparklara göre gelir, 400 TL'nin üstündekiler (S26):

```sql
SELECT ParkYeri.OtoparkID, COUNT(*) AS Park_Sayisi, SUM(ParkKaydi.Tutar) AS Toplam_Gelir
FROM ParkKaydi
INNER JOIN ParkYeri
ON ParkKaydi.ParkYeriID = ParkYeri.ParkYeriID
GROUP BY ParkYeri.OtoparkID
HAVING SUM(ParkKaydi.Tutar) > 400
ORDER BY Toplam_Gelir DESC;
```

| OtoparkID | Park_Sayisi | Toplam_Gelir |
|---|---|---|
| 1 | 5 | 780.00 |
| 2 | 4 | 750.00 |
| 4 | 3 | 540.00 |

3 numaralı otoparkın geliri 320 TL olduğu için listede yok.

## Klasörler

```
ParkSense-Veri-Tabani
├── SQL Kodları     01-05 arası SQL dosyaları
├── Diyagramlar     ER diyagramı ve normalizasyon
└── ParkSense Logo.png
```

## Yapay zekâ kullanımı

Logonun çiziminde Gemini'den; rapor ve slaytların düzeninde, normalizasyon örneğinde, yazım kontrolünde ve SQL sorgularında takıldığım yerlerde Claude'dan yardım aldım.

## Hazırlayan

**Furkan OKUTAN**

Veri Tabanı Yönetim Sistemleri · Öğr. Gör. Hasan BALCI
