# Hazır Raporlar

[← Ana sayfa](../../README.md)

| Rapor | Ne gösterir |
|---|---|
| [Cari yaşlandırma](01-cari-yaslandirma.sql) | Vadesi geçen net alacağın gün aralıklarına dağılımı |
| [Cari bakiyeleri](02-cari-bakiye.sql) | Carilerin borç, alacak ve bakiyesi |
| [Cari ekstre](03-cari-ekstre.sql) | Bir carinin tarih aralığındaki hareketleri |
| [Stok durumu](04-stok-durumu.sql) | Depo bazında giren, çıkan ve kalan miktar |
| [Aylık satış](05-aylik-satis.sql) | Satış faturalarının aylık KDV hariç ve dahil toplamı |
| [En çok satan ürünler](06-en-cok-satan-urunler.sql) | Satış faturalarında ürün bazında miktar ve tutar |
| [Açık satış siparişleri](07-acik-siparisler.sql) | Teslim edilmemiş sipariş satırları |
| [Hareketsiz stoklar](08-hareketsiz-stok.sql) | 180 gündür çıkışı olmayan, elde kalan stoklar |
| [Satış fiyat listesi](09-satis-fiyat-listesi.sql) | Stokların KDV hariç satış fiyatları |
| [Kasa bakiyeleri](10-kasa-bakiyesi.sql) | Kasaların gelen, giden ve bakiye tutarı |
| [Çek ve senet vadeleri](11-cek-senet-vade.sql) | Tutarı kapanmamış çek ve senetlerin vade listesi |
| [KDV özeti](12-kdv-ozeti.sql) | Satış faturalarında oran bazında matrah ve KDV |
| [Asgari stokun altındakiler](13-asgari-stok.sql) | Depo bazında en az miktarın altına düşen stoklar |
| [Açık satınalma siparişleri](14-acik-satinalma-siparisleri.sql) | Teslim alınmamış alış siparişi satırları |
| [Faturalanmamış irsaliyeler](15-faturalanmamis-irsaliyeler.sql) | Faturası kesilmemiş irsaliyeler |
| [Satış elemanı cirosu](16-satis-elemani-cirosu.sql) | Satış elemanı bazında fatura sayısı ve KDV hariç satış |
| [Banka bakiyeleri](17-banka-bakiyeleri.sql) | Banka hesabı bazında borç, alacak ve bakiye |
| [Yürüyen bakiyeli ekstre](18-yuruyen-bakiyeli-ekstre.sql) | Bir carinin hareketleri ve her satırdaki bakiyesi |
| [Ödenmemiş taksitler](19-odenmemis-taksitler.sql) | Vadesi geçmiş ve bekleyen taksitler |
| [Restoranda ürün satışı](20-adisyon-urun-satisi.sql) | Adisyonlardaki ürünlerin miktar ve tutarı |
| [Otel giriş listesi](21-otel-giris-listesi.sql) | Belirli tarihlerde giriş yapacak rezervasyonlar |

## Çalıştırmadan önce

- Sorgular Firebird ve SQL Server'da ortak olan söz dizimiyle yazıldı.
- Doğru yılın ve modülün veritabanına bağlanın; `WOLVOX` modülünü seçin.
- Tarihleri ve cari kodunu sorgunun içinden değiştirin.
- Satış raporları `FATURA_DURUMU = 1` kabul eder; kodu kendi verinizde kontrol edin.
- Sorgular gerçek bir Wolvox veritabanında değil, uydurma veriyle sınandı.
