# Sık Yapılan Hatalar

[← Ana sayfa](../README.md)

## Bakiye programdakinden yüksek çıkıyor

Silinen hareketler tabloda durur. Her hareket sorgusuna `SILINDI = 0`, belge başlıklarına ayrıca `IPTAL = 0` ekleyin.

```sql
SELECT SUM(COALESCE(KPB_BTUT, 0) - COALESCE(KPB_ATUT, 0))
FROM CARIHR
WHERE COALESCE(SILINDI, 0) = 0;
```

## "SILINDI" alanı bulunamadı hatası

[`STOK`](../moduller/01-stok-kart.md#stok) tablosunda `AKTIF` kullanılır. [`FATURAHR`](../moduller/06-fatura.md#faturahr) satırlarını [`FATURA`](../moduller/06-fatura.md#fatura) başlığındaki `SILINDI` ve `IPTAL` ile süzün.

## Geçen yılın kayıtları yok

Her çalışma yılı ayrı veritabanındadır. SQL Server kullanıyorsanız iki veritabanını tam adıyla birleştirin; Firebird tek sorguda iki dosyaya bağlanmaz, sorguyu iki kez çalıştırın.

## Muhasebe tabloları görünmüyor

Hesap planı ve yevmiye `GMUHASEBE` modülünün veritabanındadır, `WOLVOX` veritabanında aramayın.

## Yerel para ve döviz karışıyor

`KPB_` tutarları yerel para, `DVZ_` tutarları dövizdir. Farklı dövizlerdeki `DVZ_` tutarlarını toplamayın; `DOVIZ_BIRIMI` ile gruplayın.

## Güncel kur yanlış

[`DOVIZ`](../moduller/11-cek-doviz.md#doviz) tablosundaki kur elle güncelleniyorsa eski olabilir. Belgelerin kendi kurunu (`DOVIZ_ALIS`, `DOVIZ_SATIS`) kullanın; `PARA_ORANI` 100 ise kuru 100'e bölün.

## Fatura tutarı satırlardan tutmuyor

Alt iskonto, yuvarlama ve tevkifat başlıktadır. Belge toplamı için `FATURA.TOPLAM_GENEL_KPB` alanını kullanın.

## Canlı veritabanında güncelleme yapmak

Bu rehberdeki sorgular yalnızca okur. Doğrudan `UPDATE` veya `DELETE` çalıştırmak bağlı hareketleri bozabilir; düzeltmeyi programdan yapın.
