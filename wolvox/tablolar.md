# En Çok Kullanılan Tablolar ve Kodlar

[← Ana sayfa](../README.md)

## Nereden başlamalı?

| Aradığınız | Tablo |
|---|---|
| Müşteri, tedarikçi | [`CARI`](../moduller/04-cari.md#cari), [`CARI_ADRES`](../moduller/04-cari.md#cari_adres), [`CARI_YETKILI`](../moduller/04-cari.md#cari_yetkili) |
| Cari hareket, bakiye | [`CARIHR`](../moduller/04-cari.md#carihr) |
| Stok kartı | [`STOK`](../moduller/01-stok-kart.md#stok), [`STOK_BARKOD`](../moduller/01-stok-kart.md#stok_barkod), [`STOK_BIRIMLERI`](../moduller/01-stok-kart.md#stok_birimleri) |
| Stok miktarı ve hareketi | [`STOKHR`](../moduller/02-stok-hareket.md#stokhr) |
| Depo | [`DEPO`](../moduller/02-stok-hareket.md#depo), [`STOK_DEPO`](../moduller/02-stok-hareket.md#stok_depo) |
| Fiyat | [`STOK_FIYAT`](../moduller/03-fiyat.md#stok_fiyat), [`STOK_FIYAT_TANIM`](../moduller/03-fiyat.md#stok_fiyat_tanim), [`STOK_FIYAT_LISTE`](../moduller/03-fiyat.md#stok_fiyat_liste) |
| Fatura | [`FATURA`](../moduller/06-fatura.md#fatura), [`FATURAHR`](../moduller/06-fatura.md#faturahr) |
| İrsaliye | [`IRSALIYE`](../moduller/08-irsaliye.md#irsaliye), [`IRSALIYEHR`](../moduller/08-irsaliye.md#irsaliyehr) |
| Sipariş | [`SIPARIS`](../moduller/09-siparis.md#siparis), [`SIPARISHR`](../moduller/09-siparis.md#siparishr), [`SIPARIS_TESLIM_DETAY`](../moduller/09-siparis.md#siparis_teslim_detay) |
| Teklif | [`TEKLIF`](../moduller/09-siparis.md#teklif), [`TEKLIFHR`](../moduller/09-siparis.md#teklifhr) |
| Kasa | [`KASA`](../moduller/10-kasa-banka.md#kasa), [`KASAHR`](../moduller/10-kasa-banka.md#kasahr) |
| Banka | [`BANKA_HESAP`](../moduller/10-kasa-banka.md#banka_hesap), [`BANKAHR`](../moduller/10-kasa-banka.md#bankahr) |
| Çek ve senet | [`CEK_SENET`](../moduller/11-cek-doviz.md#cek_senet), [`CEK_SENET_DT`](../moduller/11-cek-doviz.md#cek_senet_dt) |
| Döviz kuru | [`DOVIZ`](../moduller/11-cek-doviz.md#doviz) |
| Grup, marka, model | [`GRUP`](../moduller/01-stok-kart.md#grup), [`GRUP_ARA`](../moduller/01-stok-kart.md#grup_ara), [`GRUP_ALT`](../moduller/01-stok-kart.md#grup_alt), [`MARKA`](../moduller/01-stok-kart.md#marka), [`MODEL`](../moduller/01-stok-kart.md#model) |
| Üretim | [`MRP_EMIRLERI`](../moduller/12-uretim.md#mrp_emirleri), [`BASIT_URETIM`](../moduller/12-uretim.md#basit_uretim) |
| Teknik servis | [`SERVIS`](../moduller/15-servis.md#servis), [`SERVISHR`](../moduller/15-servis.md#servishr) |
| Restoran | [`ADISYONFIS`](../moduller/17-restoran.md#adisyonfis), [`ADISYONHAREKET`](../moduller/17-restoran.md#adisyonhareket) |
| Otel | [`OTEL_REZERVASYON`](../moduller/18-otel.md#otel_rezervasyon), [`OTEL_FOLIOHR`](../moduller/18-otel.md#otel_foliohr) |
| Kim ne değiştirdi? | [`DEGISIM_LOG`](../moduller/19-sistem.md#degisim_log), [`STOK_FIYAT_DEGISIM_LOG`](../moduller/03-fiyat.md#stok_fiyat_degisim_log) |

## Temel kavramlar

### Veritabanı adı

Her firma, çalışma yılı ve modül ayrı veritabanıdır: `WOLVOX<sürüm>_<firma>_<yıl>_<modül>`. Stok, cari ve fatura `WOLVOX` modülündedir. Genel muhasebe (`HESAP_PLANI`, `YEVMIYE`, `YEVMIYEHR`) `GMUHASEBE` veritabanında durur; alanları herkese açık kaynaklarda bulunamadığı için bu rehberde yoktur.

### Firebird mü, SQL Server mı?

Program ikisiyle de çalışır, tablo ve alan adları aynıdır. Bu rehberdeki raporlar iki motorda da ortak olan söz dizimiyle yazıldı.

### Ad kuralları

| Kalıp | Anlamı |
|---|---|
| `BLKODU` | Kaydın numarası (birincil anahtar) |
| `BLCRKODU`, `BLSTKODU`, `BLFTKODU` | Bağlı cari, stok, fatura kaydının `BLKODU` değeri |
| `BLMASKODU` | Satırın bağlı olduğu üst kayıt |
| `...HR` | Hareket veya satır tablosu |
| `KPB_`, `_KPB` | Tutar yerel para biriminde |
| `DVZ_`, `_DVZ` | Tutar dövizde |
| `GM_`, `MUH_` | Genel muhasebe bağlantısı |
| `SILINDI`, `IPTAL` | Silinmiş veya iptal edilmiş kayıt |

### Silinen kayıtlar

Silinen hareketler tabloda kalır. `CARI`, `CARIHR`, `STOKHR`, `FATURA`, `IRSALIYE`, `SIPARIS`, `KASAHR` ve `CEK_SENET` tablolarında `SILINDI = 0` süzün. [`STOK`](../moduller/01-stok-kart.md#stok), [`STOK_FIYAT`](../moduller/03-fiyat.md#stok_fiyat), [`FATURAHR`](../moduller/06-fatura.md#faturahr) ve [`DOVIZ`](../moduller/11-cek-doviz.md#doviz) tablolarında bu alan yoktur.

## Kod listeleri

Kodlar herkese açık kaynaklardan derlendi, resmî bir listeye dayanmaz. Rapor yazmadan önce programda bir kaydı açıp veritabanındaki değerle karşılaştırın.

### `STOK_FIYAT.ALIS_SATIS`: fiyatın yönü

| Kod | Anlamı |
|---|---|
| 1 | Alış |
| 2 | Satış |

### `STOK_FIYAT.KPB_MI`: fiyatın para birimi

| Kod | Anlamı |
|---|---|
| 1 | Yerel para |
| 2 | Döviz |

### `STOKHR.TUTAR_TURU`: stok hareketinin yönü

| Kod | Anlamı |
|---|---|
| 0 | Çıkış |
| 1 | Giriş |

### `FATURA.EFATURA_DURUM`: e-Fatura gönderimi

| Kod | Anlamı |
|---|---|
| 1 | Bekliyor |
| 2 | Gönderildi |

### `FATURA.EFATURA_SENARYO`: e-Fatura senaryosu

| Kod | Anlamı |
|---|---|
| 1 | Temel |
| 2 | Ticari |

### `SIPARIS.SIPARIS_TURU`: siparişin yönü

| Kod | Anlamı |
|---|---|
| 1 | Satış |
| 2 | Alış |

### `TEKLIF.TEKLIF_DURUMU`: teklif durumu

| Kod | Anlamı |
|---|---|
| 1 | Açık |
| 3 | Onaylandı |
| 6 | Reddedildi veya iptal |

### `IRSALIYE.IRSALIYE_DURUMU`: irsaliye durumu

| Kod | Anlamı |
|---|---|
| 1 | Faturalanmadı |
| 3 | Faturalandı |

### `CARIHR.ISLEM_TURU`: cari hareketin kaynağı

| Kod | Anlamı |
|---|---|
| 1 | Elle giriş veya açılış |
| 3 | Banka |
| 7, 8 | Çek ve senet |
| 9 | Fatura |
| 12 | Virman, mahsup |
| 13 | Masraf |

### `CEK_SENET.EVRAK_TURU`: evrak türü

| Kod | Anlamı |
|---|---|
| 1 | Müşteri çeki |
| 2 | Müşteri senedi |
| 3 | Kendi çekimiz |
| 4 | Kendi senedimiz |

### Dikkat: `FATURA_DURUMU` ve `FATURA_TIPI`

Yayımlanmış satış raporlarında satış faturaları `FATURA_DURUMU = 1` ile süzülür. Başka bir kaynak aynı iş için `FATURA_TIPI` alanını anlatır ve bu alanın bazı kurulumlarda hep aynı değerde olduğunu söyler. Kendi verinizde ikisinin dağılımına bakın:

```sql
SELECT FATURA_DURUMU, FATURA_TIPI, COUNT(*)
FROM FATURA
GROUP BY FATURA_DURUMU, FATURA_TIPI;
```
