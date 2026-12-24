# Restoran (Adisyon) Modülü

[← Ana sayfa](../README.md) · 29 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`ADISYONFIS`](#adisyonfis) | Adisyon fişleri * | 40 |
| [`ADISYONHAREKET`](#adisyonhareket) | Adisyonun ürün satırları * | 31 |
| [`ADISYONODEME`](#adisyonodeme) | Adisyon ödemeleri * | 13 |
| [`ADISYONODEMEHR`](#adisyonodemehr) | Adisyon ödemesinin satırları * | 3 |
| [`ADISYONCARIHR`](#adisyoncarihr) | Adisyonun cari hareketleri * | 20 |
| [`ADISYONSTOKDETAY`](#adisyonstokdetay) | Restoran ürünlerinin ayrıntıları * | 12 |
| [`ADISYONBUTON`](#adisyonbuton) | Satış ekranı ürün düğmeleri * | 14 |
| [`ADISYONHAREKETPRINT`](#adisyonhareketprint) | Adisyon satırlarının yazdırma kuyruğu * | 9 |
| [`ADISYONMUTFAKPRINT`](#adisyonmutfakprint) | Mutfak yazıcı tanımları * | 5 |
| [`ADISYON_MUTFAK`](#adisyon_mutfak) | Mutfak ekranı kayıtları * | 6 |
| [`ADISYON_MUTFAK_MESAJ`](#adisyon_mutfak_mesaj) | Mutfağa gönderilen mesajlar * | 4 |
| [`ADISYON_FISTIPI`](#adisyon_fistipi) | Adisyon fiş tipleri * | 12 |
| [`ADISYON_BOLUM_ESLESME`](#adisyon_bolum_eslesme) | Bölüm eşleştirmeleri * | 3 |
| [`ADISYON_DISKO_FIYAT`](#adisyon_disko_fiyat) | Saate veya güne göre özel fiyatlar * | 28 |
| [`ADISYON_REZERVASYON`](#adisyon_rezervasyon) | Masa rezervasyonları * | 14 |
| [`ADISYON_REZERVASYON_MASA`](#adisyon_rezervasyon_masa) | Rezervasyonun masaları * | 3 |
| [`MASA`](#masa) | Masa tanımları * | 9 |
| [`MASA_SURE_TARIFE`](#masa_sure_tarife) | Süreli masa tarifeleri * | 15 |
| [`HHOURS_TANIM`](#hhours_tanim) | İndirimli saat (happy hour) tanımları * | 37 |
| [`HHOURS_INDIRIM`](#hhours_indirim) | İndirimli saat indirimleri * | 6 |
| [`HHOURS_FISKOSUL`](#hhours_fiskosul) | İndirimli saatin fiş koşulları * | 6 |
| [`HHOURS_KAMPKOSUL`](#hhours_kampkosul) | İndirimli saatin kampanya koşulları * | 5 |
| [`HHOURS_HAREKET`](#hhours_hareket) | İndirimli saat hareketleri * | 7 |
| [`EADISYONHR`](#eadisyonhr) | e-Adisyon hareketleri * | 10 |
| [`KURYEHAKEDIS`](#kuryehakedis) | Kurye hakedişleri * | 4 |
| [`KURYEPARATESLIM`](#kuryeparateslim) | Kuryenin teslim ettiği paralar * | 4 |
| [`YSURUN`](#ysurun) | Yemek sitesi ürünleri * | 7 |
| [`YSURUNDETAY`](#ysurundetay) | Yemek sitesi ürün ayrıntıları * | 4 |
| [`YSURUNESLESME`](#ysuruneslesme) | Yemek sitesi ürün eşleştirmeleri * | 6 |

## ADISYONFIS

Adisyon fişleri *

> Bu tablo tek kaynakta görüldü; adı ve alanları kendi kurulumunuzda kontrol edin.

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `MASAADI` | varchar | 20 | Masa adı |
| `ADISYONNO` | integer |  | Adisyon numarası |
| `BLCRKODU` | bigint |  | Bağlı kaydın numarası (`CARI.BLKODU`) |
| `DURUMU` | integer |  | Durum |
| `ACILISTARIHI` | timestamp |  | Açılış zamanı |
| `KAPANISTARIHI` | timestamp |  | Kapanış zamanı |
| `OZELKODU` | varchar | 100 | Özel kod |
| `ADI` | varchar | 50 | Ad |
| `SOYADI` | varchar | 50 | Soyad |
| `TICARI_UNVANI` | varchar | 250 | Ticari unvan |
| `ACIKLAMA` | varchar | 400 | Açıklama |
| `GARSONADI` | varchar | 50 | Garsonun adı |
| `GARSONSOYADI` | varchar | 50 | Garsonun soyadı |
| `ADRES` | varchar | 250 | Adres |
| `KISISAYISI` | integer |  | Kişi sayısı |
| `ARATUTAR` | double precision |  | Ara tutar |
| `INDIRIM` | double precision |  | İndirim |
| `TOPLAMTUTAR` | double precision |  | Toplam tutar |
| `BLFTKODU` | bigint |  | Bağlı kaydın numarası (`FATURA.BLKODU`) |
| `BLRZVKODU` | bigint |  | Bağlı kaydın numarası (`ADISYON_REZERVASYON.BLKODU`) |
| `INDIRIMORANI` | double precision |  | İndirim oranı |
| `SUBE_KODU` | varchar | 30 | Şube kodu |
| `OFFLINE_DURUM` | smallint |  | Çevrimdışı eşitleme durumu |
| `TESLIM_DURUM` | smallint |  | Teslim durumu |
| `CIKIS_ZAMANI` | timestamp |  | Çıkış zamanı |
| `DONUS_ZAMANI` | timestamp |  | Dönüş zamanı |
| `DOVIZ_BIRIMI` | varchar | 6 | Döviz birimi |
| `TELEFON` | varchar | 20 | Telefon |
| `BARKODU` | varchar | 100 | Barkod |
| `MUHASEBELENDI` | smallint |  | Muhasebeleşti mi? |
| `OFFLINE_GUID` | varchar | 40 | Çevrimdışı eşitleme kimliği |
| `YAZDIRILDI` | smallint |  | Yazdırıldı mı? |
| `ONLINE_ID` | varchar | 520 | Çevrimiçi sistemdeki kimliği |
| `ARATUTAR_DVZ` | double precision |  | Ara tutar (döviz) |
| `INDIRIM_DVZ` | double precision |  | İndirim (döviz) |
| `TOPLAMTUTAR_DVZ` | double precision |  | Toplam tutar (döviz) |
| `DEGISTIRME_TARIHI` | timestamp |  | Son değişiklik zamanı |
| `MASATIPI` | smallint |  | Masa tipi |
| `OZELKODU2` | varchar | 100 | Özel kod 2 |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLCRKODU` | [`CARI`](04-cari.md#cari) | BLKODU ile eşleşir |
| `BLFTKODU` | [`FATURA`](06-fatura.md#fatura) | BLKODU ile eşleşir |
| `BLRZVKODU` | [`ADISYON_REZERVASYON`](#adisyon_rezervasyon) | BLKODU ile eşleşir |

## ADISYONHAREKET

Adisyonun ürün satırları *

> Bu tablo tek kaynakta görüldü; adı ve alanları kendi kurulumunuzda kontrol edin.

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `BLFISKODU` | bigint |  | Bağlı kaydın numarası (`ADISYONFIS.BLKODU`) |
| `BLSTKODU` | bigint |  | Bağlı kaydın numarası (`STOK.BLKODU`) |
| `STOKKODU` | varchar | 30 | Stok kodu |
| `URUNADI` | varchar | 250 | Ürün adı |
| `FIYATI` | double precision |  | Fiyat |
| `MIKTARI` | double precision |  | Miktar |
| `TOPLAM` | double precision |  | Toplam |
| `EKLEYEN` | varchar | 101 | Ekleyen kullanıcı |
| `TARIH` | timestamp |  | Tarih |
| `SIRALAMAKODU` | double precision |  | Sıralama değeri |
| `IPTAL` | smallint |  | İptal edildi mi? |
| `IPTALNEDENI` | varchar | 100 | İptal nedeni |
| `MENU` | smallint |  | Menü mü? |
| `GRUP_ADI` | varchar | 35 | Grup adı |
| `YAZDIRILDI` | smallint |  | Yazdırıldı mı? |
| `ACIKLAMA` | varchar | 100 | Açıklama |
| `BIRIMI` | varchar | 15 | Birim |
| `TARIFE` | varchar | 30 | Tarife |
| `INDIRIMORANI` | double precision |  | İndirim oranı |
| `KDVORANI` | double precision |  | KDV oranı |
| `MUH_KODU_GENEL` | varchar | 30 | Muhasebe hesap kodu |
| `BARKODU` | varchar | 100 | Barkod |
| `STOK_BIRIMI` | varchar | 15 | Stok birimi |
| `SERINO` | varchar | 40 | Seri numarası |
| `HAZIR` | smallint |  | Hazır mı? |
| `DEPO_ADI` | varchar | 30 | Depo adı |
| `GRUP_ADI_ARA` | varchar | 35 | Ara grup adı |
| `GRUP_ADI_ALT` | varchar | 35 | Alt grup adı |
| `SURE_MIKTARI` | integer |  | Süre miktarı |
| `SURE_ACILIS_TOPLAM` | double precision |  | Süre açılış toplamı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLFISKODU` | [`ADISYONFIS`](#adisyonfis) | BLKODU ile eşleşir |
| `BLSTKODU` | [`STOK`](01-stok-kart.md#stok) | BLKODU ile eşleşir |

## ADISYONODEME

Adisyon ödemeleri *

> Bu tablo tek kaynakta görüldü; adı ve alanları kendi kurulumunuzda kontrol edin.

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `BLFISKODU` | bigint |  | Bağlı kaydın numarası (`ADISYONFIS.BLKODU`) |
| `ISLEM_TURU` | smallint |  | İşlem türü |
| `BANKA_ADI` | varchar | 50 | Banka adı |
| `BLBNHSKODU` | bigint |  | Bağlı kaydın numarası (`BANKA_HESAP.BLKODU`) |
| `POS_DETAY` | varchar | 50 | POS ayrıntısı |
| `KASA_ADI` | varchar | 50 | Kasa adı |
| `TUTAR` | double precision |  | Tutar |
| `KOMISYON_ORANI` | double precision |  | Komisyon oranı |
| `PARAUSTUTUTAR` | double precision |  | Para üstü tutarı |
| `PARAUSTUSIMGE` | varchar | 5 | Para üstünün para birimi |
| `PARAUSTUTUTAR_KPB` | double precision |  | Para üstü tutarı (yerel para) |
| `TUTAR_KPB` | double precision |  | Tutar (yerel para) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLFISKODU` | [`ADISYONFIS`](#adisyonfis) | BLKODU ile eşleşir |
| `BLBNHSKODU` | [`BANKA_HESAP`](10-kasa-banka.md#banka_hesap) | BLKODU ile eşleşir |

## ADISYONODEMEHR

Adisyon ödemesinin satırları *

> Bu tablo tek kaynakta görüldü; adı ve alanları kendi kurulumunuzda kontrol edin.

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `BLFISKODU` | bigint |  | Bağlı kaydın numarası (`ADISYONFIS.BLKODU`) |
| `MIKTAR` | double precision |  | Miktar |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLFISKODU` | [`ADISYONFIS`](#adisyonfis) | BLKODU ile eşleşir |

## ADISYONCARIHR

Adisyonun cari hareketleri *

> Bu tablo tek kaynakta görüldü; adı ve alanları kendi kurulumunuzda kontrol edin.

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `BLCRKODU` | bigint |  | Bağlı kaydın numarası (`CARI.BLKODU`) |
| `BLFISKODU` | bigint |  | Bağlı kaydın numarası (`ADISYONFIS.BLKODU`) |
| `TARIHI` | timestamp |  | Tarih |
| `DOVIZ_KULLAN` | smallint |  | Döviz kullanılıyor mu? |
| `KPBDVZ` | smallint |  | Belge yerel parayla mı dövizle mi işlendi |
| `DOVIZ_BIRIMI` | varchar | 4 | Döviz birimi |
| `KASA_ADI` | varchar | 20 | Kasa adı |
| `BANKA_ADI` | varchar | 70 | Banka adı |
| `KPB_ATUT` | double precision |  | Alacak tutarı (yerel para) |
| `DVZ_ATUT` | double precision |  | Alacak tutarı (döviz) |
| `ISLEM_TURU` | smallint |  | İşlem türü |
| `BLBNHSKODU` | bigint |  | Bağlı kaydın numarası (`BANKA_HESAP.BLKODU`) |
| `POS_DETAY` | varchar | 25 | POS ayrıntısı |
| `SUBE_KODU` | varchar | 30 | Şube kodu |
| `KAYIT_TARIHI` | timestamp |  | Kayıt zamanı |
| `ENTEGRASYON` | varchar | 30 | Hareketi oluşturan modülün bağlantı bilgisi |
| `PARAUSTUTUTAR` | double precision |  | Para üstü tutarı |
| `PARAUSTUSIMGE` | varchar | 5 | Para üstünün para birimi |
| `PARAUSTUTUTAR_KPB` | double precision |  | Para üstü tutarı (yerel para) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLCRKODU` | [`CARI`](04-cari.md#cari) | BLKODU ile eşleşir |
| `BLFISKODU` | [`ADISYONFIS`](#adisyonfis) | BLKODU ile eşleşir |
| `BLBNHSKODU` | [`BANKA_HESAP`](10-kasa-banka.md#banka_hesap) | BLKODU ile eşleşir |

## ADISYONSTOKDETAY

Restoran ürünlerinin ayrıntıları *

> Bu tablo tek kaynakta görüldü; adı ve alanları kendi kurulumunuzda kontrol edin.

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `BLSTKODU` | bigint |  | Bağlı kaydın numarası (`STOK.BLKODU`) |
| `CINSI` | varchar | 250 | Cins |
| `FIYATI` | double precision |  | Fiyat |
| `MIKTAR` | double precision |  | Miktar |
| `DEPARTMAN` | varchar | 20 | Departman |
| `DEPO_ADI` | varchar | 30 | Depo adı |
| `SUBE_KODU` | varchar | 30 | Şube kodu |
| `SIRALAMA` | smallint |  | Sıralama |
| `URUN_BIRIMI` | varchar | 15 | Ürün birimi |
| `GRUP_MIKTARI` | double precision |  | Grup miktarı |
| `OFFLINE_GUID` | varchar | 40 | Çevrimdışı eşitleme kimliği |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLSTKODU` | [`STOK`](01-stok-kart.md#stok) | BLKODU ile eşleşir |

## ADISYONBUTON

Satış ekranı ürün düğmeleri *

> Bu tablo tek kaynakta görüldü; adı ve alanları kendi kurulumunuzda kontrol edin.

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `BLSTKODU` | bigint |  | Bağlı kaydın numarası (`STOK.BLKODU`) |
| `SOL` | integer |  | Soldan konumu |
| `UST` | integer |  | Üst |
| `BIRIMI` | varchar | 15 | Birim |
| `GENISLIK` | integer |  | Genişlik |
| `YUKSEKLIK` | integer |  | Yükseklik |
| `SUBE_KODU` | varchar | 30 | Şube kodu |
| `GRUBU` | varchar | 35 | Ana grup |
| `OFFLINE_ID` | varchar | 32 | Çevrimdışı eşitleme kimliği |
| `BLOKEZAMAN` | timestamp |  | Kilitlendiği zaman |
| `ARA_GRUBU` | varchar | 35 | Ara grup |
| `ALT_GRUBU` | varchar | 35 | Alt grup |
| `OFFLINE_GUID` | varchar | 40 | Çevrimdışı eşitleme kimliği |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLSTKODU` | [`STOK`](01-stok-kart.md#stok) | BLKODU ile eşleşir |

## ADISYONHAREKETPRINT

Adisyon satırlarının yazdırma kuyruğu *

> Bu tablo tek kaynakta görüldü; adı ve alanları kendi kurulumunuzda kontrol edin.

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `BLFISKODU` | bigint |  | Bağlı kaydın numarası (`ADISYONFIS.BLKODU`) |
| `URUNADI` | varchar | 250 | Ürün adı |
| `FIYATI` | double precision |  | Fiyat |
| `MIKTARI` | double precision |  | Miktar |
| `TOPLAM` | double precision |  | Toplam |
| `SIRALAMAKODU` | double precision |  | Sıralama değeri |
| `IPTAL` | smallint |  | İptal edildi mi? |
| `GRUP_ADI` | varchar | 35 | Grup adı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLFISKODU` | [`ADISYONFIS`](#adisyonfis) | BLKODU ile eşleşir |

## ADISYONMUTFAKPRINT

Mutfak yazıcı tanımları *

> Bu tablo tek kaynakta görüldü; adı ve alanları kendi kurulumunuzda kontrol edin.

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `BLFISKODU` | bigint |  | Bağlı kaydın numarası (`ADISYONFIS.BLKODU`) |
| `TARIH` | timestamp |  | Tarih |
| `DURUM` | smallint |  | Durum |
| `SUBE_KODU` | varchar | 30 | Şube kodu |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLFISKODU` | [`ADISYONFIS`](#adisyonfis) | BLKODU ile eşleşir |

## ADISYON_MUTFAK

Mutfak ekranı kayıtları *

> Bu tablo tek kaynakta görüldü; adı ve alanları kendi kurulumunuzda kontrol edin.

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `BLFISKODU` | bigint |  | Bağlı kaydın numarası (`ADISYONFIS.BLKODU`) |
| `TARIH` | timestamp |  | Tarih |
| `MIKTAR` | double precision |  | Miktar |
| `SIRALAMA` | smallint |  | Sıralama |
| `IPTAL` | smallint |  | İptal edildi mi? |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLFISKODU` | [`ADISYONFIS`](#adisyonfis) | BLKODU ile eşleşir |

## ADISYON_MUTFAK_MESAJ

Mutfağa gönderilen mesajlar *

> Bu tablo tek kaynakta görüldü; adı ve alanları kendi kurulumunuzda kontrol edin.

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `BLFISKODU` | bigint |  | Bağlı kaydın numarası (`ADISYONFIS.BLKODU`) |
| `TESLIMEDILDI` | smallint |  | Teslim edildi mi? |
| `ZAMAN` | timestamp |  | Zaman |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLFISKODU` | [`ADISYONFIS`](#adisyonfis) | BLKODU ile eşleşir |

## ADISYON_FISTIPI

Adisyon fiş tipleri *

> Bu tablo tek kaynakta görüldü; adı ve alanları kendi kurulumunuzda kontrol edin.

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `TANIMI` | varchar | 50 | Tanım |
| `BLCRKODU` | bigint |  | Bağlı kaydın numarası (`CARI.BLKODU`) |
| `RENK` | integer |  | Renk |
| `FONT_RENK` | integer |  | Yazı tipi rengi |
| `INDIRIM` | double precision |  | İndirim |
| `DOVIZ_BIRIMI` | varchar | 4 | Döviz birimi |
| `SERVIS_BEDELI` | double precision |  | Servis bedeli |
| `SERVIS_BEDELI_TANIMI` | varchar | 250 | Servis bedeli tanımı |
| `MASATIPI` | smallint |  | Masa tipi |
| `TUTAR_YUZDE` | smallint |  | Tutar yüzdesi |
| `SUBE_KODU` | varchar | 30 | Şube kodu |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLCRKODU` | [`CARI`](04-cari.md#cari) | BLKODU ile eşleşir |

## ADISYON_BOLUM_ESLESME

Bölüm eşleştirmeleri *

> Bu tablo tek kaynakta görüldü; adı ve alanları kendi kurulumunuzda kontrol edin.

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `TIP` | varchar | 5 | Tip |
| `SUBE_KODU` | varchar | 30 | Şube kodu |

## ADISYON_DISKO_FIYAT

Saate veya güne göre özel fiyatlar *

> Bu tablo tek kaynakta görüldü; adı ve alanları kendi kurulumunuzda kontrol edin.

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `TANIMI` | varchar | 100 | Tanım |
| `FATURA_ACIKLAMA` | varchar | 100 | Fatura açıklaması |
| `UCRET` | double precision |  | Ücret |
| `SUBE_KODU` | varchar | 30 | Şube kodu |
| `SIRALAMA` | varchar | 10 | Sıralama |
| `MUH_KODU_GENEL` | varchar | 30 | Muhasebe hesap kodu |
| `DOVIZ_BIRIMI` | varchar | 6 | Döviz birimi |
| `EKBILGI1` | varchar | 100 | Ek bilgi 1 |
| `EKBILGI2` | varchar | 100 | Ek bilgi 2 |
| `EKBILGI3` | varchar | 100 | Ek bilgi 3 |
| `EKBILGI4` | varchar | 100 | Ek bilgi 4 |
| `EKBILGI5` | varchar | 100 | Ek bilgi 5 |
| `FIYAT_TIPI` | smallint |  | Fiyat tipi |
| `GRUP_KODU` | varchar | 10 | Grup kodu |
| `GECERLILIK_GUN` | smallint |  | Geçerlilik günü |
| `GECERLILIK_SAAT` | timestamp |  | Geçerlilik saati |
| `GRUP_1` | varchar | 20 | Grup 1 |
| `GRUP_2` | varchar | 20 | Grup 2 |
| `GRUP_3` | varchar | 20 | Grup 3 |
| `GRUP_4` | varchar | 20 | Grup 4 |
| `GRUP_5` | varchar | 20 | Grup 5 |
| `GRUP_6` | varchar | 20 | Grup 6 |
| `GRUP_7` | varchar | 20 | Grup 7 |
| `GRUP_8` | varchar | 20 | Grup 8 |
| `GRUP_9` | varchar | 20 | Grup 9 |
| `GRUP_10` | varchar | 20 | Grup 10 |
| `BLSTKODU` | bigint |  | Bağlı kaydın numarası (`STOK.BLKODU`) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLSTKODU` | [`STOK`](01-stok-kart.md#stok) | BLKODU ile eşleşir |

## ADISYON_REZERVASYON

Masa rezervasyonları *

> Bu tablo tek kaynakta görüldü; adı ve alanları kendi kurulumunuzda kontrol edin.

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `ADI` | varchar | 50 | Ad |
| `SOYADI` | varchar | 50 | Soyad |
| `TICARI_UNVANI` | varchar | 250 | Ticari unvan |
| `TEL_1` | varchar | 20 | Telefon 1 |
| `TEL_2` | varchar | 20 | Telefon 2 |
| `CEP_TEL` | varchar | 20 | Cep telefonu |
| `ACIKLAMA` | varchar | 100 | Açıklama |
| `KAYDEDEN` | varchar | 20 | Kaydı açan kullanıcı |
| `DEGISTIREN` | varchar | 20 | Son değiştiren kullanıcı |
| `DEGISTIRME_TARIHI` | timestamp |  | Son değişiklik zamanı |
| `DURUMU` | varchar | 19 | Durum |
| `BLCRKODU` | bigint |  | Bağlı kaydın numarası (`CARI.BLKODU`) |
| `SUBE_KODU` | varchar | 30 | Şube kodu |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLCRKODU` | [`CARI`](04-cari.md#cari) | BLKODU ile eşleşir |

## ADISYON_REZERVASYON_MASA

Rezervasyonun masaları *

> Bu tablo tek kaynakta görüldü; adı ve alanları kendi kurulumunuzda kontrol edin.

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `BLRZVKODU` | bigint |  | Bağlı kaydın numarası (`ADISYON_REZERVASYON.BLKODU`) |
| `MASAADI` | varchar | 20 | Masa adı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLRZVKODU` | [`ADISYON_REZERVASYON`](#adisyon_rezervasyon) | BLKODU ile eşleşir |

## MASA

Masa tanımları *

> Bu tablo tek kaynakta görüldü; adı ve alanları kendi kurulumunuzda kontrol edin.

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `MASAADI` | varchar | 20 | Masa adı |
| `ACIKLAMA` | varchar | 100 | Açıklama |
| `DURUMU` | integer |  | Durum |
| `SOL` | integer |  | Soldan konumu |
| `UST` | integer |  | Üst |
| `BLRZVKODU` | bigint |  | Bağlı kaydın numarası (`ADISYON_REZERVASYON.BLKODU`) |
| `SUBE_KODU` | varchar | 30 | Şube kodu |
| `OFFLINE_ID` | varchar | 32 | Çevrimdışı eşitleme kimliği |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLRZVKODU` | [`ADISYON_REZERVASYON`](#adisyon_rezervasyon) | BLKODU ile eşleşir |

## MASA_SURE_TARIFE

Süreli masa tarifeleri *

> Bu tablo tek kaynakta görüldü; adı ve alanları kendi kurulumunuzda kontrol edin.

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `TANIMI` | varchar | 30 | Tanım |
| `ACIKLAMA` | varchar | 100 | Açıklama |
| `SUBE_KODU` | varchar | 30 | Şube kodu |
| `OFFLINE_ID` | varchar | 32 | Çevrimdışı eşitleme kimliği |
| `BLSTKODU` | bigint |  | Bağlı kaydın numarası (`STOK.BLKODU`) |
| `GUN` | smallint |  | Gün |
| `BASLAMA` | timestamp |  | Başlangıç |
| `BITIS` | timestamp |  | Bitiş |
| `BIRIM_1` | integer |  | Birim 1 |
| `BIRIM_2` | integer |  | İkinci birim |
| `BIRIM_3` | integer |  | Birim 3 |
| `BIRIM_4` | integer |  | Birim 4 |
| `BIRIM_5` | integer |  | Birim 5 |
| `BIRIM_6` | integer |  | Birim 6 |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLSTKODU` | [`STOK`](01-stok-kart.md#stok) | BLKODU ile eşleşir |

## HHOURS_TANIM

İndirimli saat (happy hour) tanımları *

> Bu tablo tek kaynakta görüldü; adı ve alanları kendi kurulumunuzda kontrol edin.

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `TANIMI` | varchar | 100 | Tanım |
| `HESAP` | varchar | 4 | Hesap |
| `TURU` | smallint |  | Tür |
| `DURUMU` | smallint |  | Durum |
| `BSL_TARIHI` | timestamp |  | Başlangıç tarihi |
| `BTS_TARIHI` | timestamp |  | Bitiş tarihi |
| `GECERLI_SUBELER` | blob |  | Geçerli olduğu şubeler |
| `SIRA` | integer |  | Sıra |
| `ACIKLAMA` | varchar | 200 | Açıklama |
| `CARI_GRUBU` | varchar | 35 | Cari ana grup |
| `CARI_ARA_GRUBU` | varchar | 35 | Cari ara grup |
| `CARI_ALT_GRUBU` | varchar | 35 | Cari alt grup |
| `CARI_OZEL_KODU1` | varchar | 20 | Cari özel kod 1 |
| `ZAMAN_TURU` | smallint |  | Zaman türü |
| `GUN_PTS` | smallint |  | Pazartesi geçerli mi? |
| `GUN_SAL` | smallint |  | Salı geçerli mi? |
| `GUN_CAR` | smallint |  | Çarşamba geçerli mi? |
| `GUN_PER` | smallint |  | Perşembe geçerli mi? |
| `GUN_CUM` | smallint |  | Cuma geçerli mi? |
| `GUN_CTS` | smallint |  | Cumartesi geçerli mi? |
| `GUN_PAZ` | smallint |  | Pazar geçerli mi? |
| `SAAT_PTS_1` | timestamp |  | Pazartesi saati 1 |
| `SAAT_PTS_2` | timestamp |  | Pazartesi saati 2 |
| `SAAT_SAL_1` | timestamp |  | Salı saati 1 |
| `SAAT_SAL_2` | timestamp |  | Salı saati 2 |
| `SAAT_CAR_1` | timestamp |  | Çarşamba saati 1 |
| `SAAT_CAR_2` | timestamp |  | Çarşamba saati 2 |
| `SAAT_PER_1` | timestamp |  | Perşembe saati 1 |
| `SAAT_PER_2` | timestamp |  | Perşembe saati 2 |
| `SAAT_CUM_1` | timestamp |  | Cuma saati 1 |
| `SAAT_CUM_2` | timestamp |  | Cuma saati 2 |
| `SAAT_CTS_1` | timestamp |  | Cumartesi saati 1 |
| `SAAT_CTS_2` | timestamp |  | Cumartesi saati 2 |
| `SAAT_PAZ_1` | timestamp |  | Pazar saati 1 |
| `SAAT_PAZ_2` | timestamp |  | Pazar saati 2 |
| `OFFLINE_GUID` | varchar | 40 | Çevrimdışı eşitleme kimliği |

## HHOURS_INDIRIM

İndirimli saat indirimleri *

> Bu tablo tek kaynakta görüldü; adı ve alanları kendi kurulumunuzda kontrol edin.

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `BLMASKODU` | bigint |  | Bağlı olduğu üst kaydın numarası |
| `TURU` | smallint |  | Tür |
| `INDIRIM_TIPI` | smallint |  | İndirim tipi |
| `DEGER1` | double precision |  | Değer 1 |
| `OFFLINE_GUID` | varchar | 40 | Çevrimdışı eşitleme kimliği |

## HHOURS_FISKOSUL

İndirimli saatin fiş koşulları *

> Bu tablo tek kaynakta görüldü; adı ve alanları kendi kurulumunuzda kontrol edin.

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `BLMASKODU` | bigint |  | Bağlı olduğu üst kaydın numarası |
| `SART_TURU` | smallint |  | Şart türü |
| `DEGER1` | double precision |  | Değer 1 |
| `DEGER2` | double precision |  | Değer 2 |
| `OFFLINE_GUID` | varchar | 40 | Çevrimdışı eşitleme kimliği |

## HHOURS_KAMPKOSUL

İndirimli saatin kampanya koşulları *

> Bu tablo tek kaynakta görüldü; adı ve alanları kendi kurulumunuzda kontrol edin.

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `BLMASKODU` | bigint |  | Bağlı olduğu üst kaydın numarası |
| `SART_TURU` | smallint |  | Şart türü |
| `DEGER1` | double precision |  | Değer 1 |
| `OFFLINE_GUID` | varchar | 40 | Çevrimdışı eşitleme kimliği |

## HHOURS_HAREKET

İndirimli saat hareketleri *

> Bu tablo tek kaynakta görüldü; adı ve alanları kendi kurulumunuzda kontrol edin.

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `ISLEMTURU` | smallint |  | İşlem türü |
| `BLFISKODU` | bigint |  | Bağlı kaydın numarası (`ADISYONFIS.BLKODU`) |
| `INDIRIM_TUTARI` | double precision |  | İndirim tutarı |
| `INDIRIM_TUTARI_DVZ` | double precision |  | İndirim tutarı (döviz) |
| `YENI_FIYATI` | double precision |  | Yeni fiyat |
| `OFFLINE_GUID` | varchar | 40 | Çevrimdışı eşitleme kimliği |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLFISKODU` | [`ADISYONFIS`](#adisyonfis) | BLKODU ile eşleşir |

## EADISYONHR

e-Adisyon hareketleri *

> Bu tablo tek kaynakta görüldü; adı ve alanları kendi kurulumunuzda kontrol edin.

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `BLFISKODU` | bigint |  | Bağlı kaydın numarası (`ADISYONFIS.BLKODU`) |
| `BLCRKODU` | bigint |  | Bağlı kaydın numarası (`CARI.BLKODU`) |
| `BLFTKODU` | bigint |  | Bağlı kaydın numarası (`FATURA.BLKODU`) |
| `ADI` | varchar | 50 | Ad |
| `SOYADI` | varchar | 50 | Soyad |
| `TICARI_UNVANI` | varchar | 250 | Ticari unvan |
| `VERGI_DAIRESI` | varchar | 250 | Vergi dairesi |
| `VERGI_NO` | varchar | 20 | Vergi numarası |
| `TELEFON` | varchar | 20 | Telefon |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLFISKODU` | [`ADISYONFIS`](#adisyonfis) | BLKODU ile eşleşir |
| `BLCRKODU` | [`CARI`](04-cari.md#cari) | BLKODU ile eşleşir |
| `BLFTKODU` | [`FATURA`](06-fatura.md#fatura) | BLKODU ile eşleşir |

## KURYEHAKEDIS

Kurye hakedişleri *

> Bu tablo tek kaynakta görüldü; adı ve alanları kendi kurulumunuzda kontrol edin.

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `ACIKLAMA` | varchar | 250 | Açıklama |
| `SUBE_KODU` | varchar | 30 | Şube kodu |
| `OFFLINE_ID` | varchar | 32 | Çevrimdışı eşitleme kimliği |

## KURYEPARATESLIM

Kuryenin teslim ettiği paralar *

> Bu tablo tek kaynakta görüldü; adı ve alanları kendi kurulumunuzda kontrol edin.

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `TARIHI` | timestamp |  | Tarih |
| `TUTAR` | double precision |  | Tutar |
| `ACIKLAMA` | varchar | 150 | Açıklama |

## YSURUN

Yemek sitesi ürünleri *

> Bu tablo tek kaynakta görüldü; adı ve alanları kendi kurulumunuzda kontrol edin.

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `TIPI` | smallint |  | Tip |
| `ADI` | varchar | 250 | Ad |
| `ACIKLAMA` | varchar | 500 | Açıklama |
| `SIRA` | integer |  | Sıra |
| `GUNLER` | varchar | 50 | Günler |
| `FIYATI` | double precision |  | Fiyat |

## YSURUNDETAY

Yemek sitesi ürün ayrıntıları *

> Bu tablo tek kaynakta görüldü; adı ve alanları kendi kurulumunuzda kontrol edin.

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `BLMASKODU` | bigint |  | Bağlı olduğu üst kaydın numarası |
| `SIRA` | integer |  | Sıra |
| `FIYATI` | double precision |  | Fiyat |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLMASKODU` | [`YSURUN`](#ysurun) | BLKODU ile eşleşir * |

## YSURUNESLESME

Yemek sitesi ürün eşleştirmeleri *

> Bu tablo tek kaynakta görüldü; adı ve alanları kendi kurulumunuzda kontrol edin.

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `MENU` | smallint |  | Menü mü? |
| `BLSTKODU` | bigint |  | Bağlı kaydın numarası (`STOK.BLKODU`) |
| `STOK_BIRIMI2` | varchar | 15 | Stok ikinci birim |
| `BIRIM_ISLEM` | smallint |  | Birim işlemi |
| `BIRIM_KATSAYI` | double precision |  | Birim katsayısı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLSTKODU` | [`STOK`](01-stok-kart.md#stok) | BLKODU ile eşleşir |
