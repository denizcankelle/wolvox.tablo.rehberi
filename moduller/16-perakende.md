# Perakende ve Hızlı Satış Modülü

[← Ana sayfa](../README.md) · 17 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`HSATIS_KASA_SAYIM`](#hsatis_kasa_sayim) | Hızlı satış kasa sayımları * | 14 |
| [`GUN_SONU`](#gun_sonu) | Gün sonu kapanışları | 6 |
| [`GUNSONUHR`](#gunsonuhr) | Gün sonu kapanışının satırları * | 8 |
| [`VARDIYAHR`](#vardiyahr) | Vardiya hareketleri * | 7 |
| [`OKC_ANDROID_SATIS`](#okc_android_satis) | Android yazarkasa satışları * | 11 |
| [`KREDILIKART`](#kredilikart) | Kredili (ön ödemeli) kartlar * | 26 |
| [`KREDILIKARTHR`](#kredilikarthr) | Kredili kart hareketleri * | 10 |
| [`KREDILIKARTKONTOR`](#kredilikartkontor) | Kredili kart kontör yüklemeleri * | 6 |
| [`KREDILIKART_ADETLIHR`](#kredilikart_adetlihr) | Adetli kredili kart hareketleri * | 4 |
| [`ONODEME_TANIM`](#onodeme_tanim) | Ön ödeme tanımları * | 8 |
| [`ONODEME_SATIS`](#onodeme_satis) | Ön ödemeli satışlar * | 14 |
| [`ONODEME_DETAY`](#onodeme_detay) | Ön ödemenin satırları * | 6 |
| [`TUPSU`](#tupsu) | Tüp ve su satış siparişleri * | 15 |
| [`TUPSU_DT`](#tupsu_dt) | Tüp ve su siparişinin satırları * | 11 |
| [`TUPSU_DEGISIM`](#tupsu_degisim) | Tüp değişim kayıtları * | 7 |
| [`TUPSU_STOK_ESLESTIRME`](#tupsu_stok_eslestirme) | Dolu ve boş tüp stok eşleştirmeleri * | 3 |
| [`SATIR_IPTAL`](#satir_iptal) | İptal edilen satış satırları * | 10 |

## HSATIS_KASA_SAYIM

Hızlı satış kasa sayımları *

> Bu tablo tek kaynakta görüldü; adı ve alanları kendi kurulumunuzda kontrol edin.

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `TARIHI` | timestamp |  | Tarih |
| `KAYIT_TARIHI` | timestamp |  | Kayıt zamanı |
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

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLBNHSKODU` | [`BANKA_HESAP`](10-kasa-banka.md#banka_hesap) | BLKODU ile eşleşir |

## GUN_SONU

Gün sonu kapanışları

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `HESAP` | varchar | 4 | Hesap |
| `BORC` | double precision |  | Borç |
| `ALACAK` | double precision |  | Alacak |
| `SUBE_KODU` | varchar | 30 | Şube kodu |
| `TARIHI` | timestamp |  | Tarih |

## GUNSONUHR

Gün sonu kapanışının satırları *

> Bu tablo tek kaynakta görüldü; adı ve alanları kendi kurulumunuzda kontrol edin.

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `BASLANGIC` | timestamp |  | Başlangıç |
| `BITIS` | timestamp |  | Bitiş |
| `OFFLINE_DURUM` | smallint |  | Çevrimdışı eşitleme durumu |
| `OFFLINE_GUID` | varchar | 40 | Çevrimdışı eşitleme kimliği |
| `SUBE_KODU` | varchar | 30 | Şube kodu |
| `KAYDEDEN` | varchar | 20 | Kaydı açan kullanıcı |
| `NET_TOPLAM` | double precision |  | Net toplam |

## VARDIYAHR

Vardiya hareketleri *

> Bu tablo tek kaynakta görüldü; adı ve alanları kendi kurulumunuzda kontrol edin.

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `BASLANGIC` | timestamp |  | Başlangıç |
| `BITIS` | timestamp |  | Bitiş |
| `SUBE_KODU` | varchar | 30 | Şube kodu |
| `KAYDEDEN` | varchar | 20 | Kaydı açan kullanıcı |
| `OFFLINE_DURUM` | smallint |  | Çevrimdışı eşitleme durumu |
| `OFFLINE_GUID` | varchar | 40 | Çevrimdışı eşitleme kimliği |

## OKC_ANDROID_SATIS

Android yazarkasa satışları *

> Bu tablo tek kaynakta görüldü; adı ve alanları kendi kurulumunuzda kontrol edin.

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `TARIH` | timestamp |  | Tarih |
| `GONDERIM_TIPI` | varchar | 30 | Gönderim tipi |
| `FIS_NO` | varchar | 30 | Fiş numarası |
| `BLCRKODU` | bigint |  | Bağlı kaydın numarası (`CARI.BLKODU`) |
| `CARI_ADISOYADI` | varchar | 250 | Carinin adı ve soyadı |
| `SUBE_KODU` | varchar | 30 | Şube kodu |
| `BLFISKODU` | bigint |  | Bağlı kaydın numarası (`ADISYONFIS.BLKODU`) |
| `ADISYONNO` | integer |  | Adisyon numarası |
| `MASAADI` | varchar | 20 | Masa adı |
| `SOURCE_APP` | varchar | 100 | Kaydı oluşturan uygulama |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLCRKODU` | [`CARI`](04-cari.md#cari) | BLKODU ile eşleşir |
| `BLFISKODU` | [`ADISYONFIS`](17-restoran.md#adisyonfis) | BLKODU ile eşleşir |

## KREDILIKART

Kredili (ön ödemeli) kartlar *

> Bu tablo tek kaynakta görüldü; adı ve alanları kendi kurulumunuzda kontrol edin.

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `KARTNO` | varchar | 32 | Kart numarası |
| `AKTIF` | smallint |  | Aktif mi? (1 aktif, 0 pasif) |
| `KAYITTARIHI` | timestamp |  | Kayıt zamanı |
| `KARTTIPI` | varchar | 20 | Kart tipi |
| `BLCRKODU` | bigint |  | Bağlı kaydın numarası (`CARI.BLKODU`) |
| `ACIKLAMA` | varchar | 100 | Açıklama |
| `DOVIZ_BIRIMI` | varchar | 6 | Döviz birimi |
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
| `EKBILGI1` | varchar | 100 | Ek bilgi 1 |
| `EKBILGI2` | varchar | 100 | Ek bilgi 2 |
| `EKBILGI3` | varchar | 100 | Ek bilgi 3 |
| `EKBILGI4` | varchar | 100 | Ek bilgi 4 |
| `EKBILGI5` | varchar | 100 | Ek bilgi 5 |
| `OFFLINE_DURUM` | smallint |  | Çevrimdışı eşitleme durumu |
| `OFFLINE_GUID` | varchar | 40 | Çevrimdışı eşitleme kimliği |
| `DEPOZITO_UCRETI` | double precision |  | Depozito ücreti |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLCRKODU` | [`CARI`](04-cari.md#cari) | BLKODU ile eşleşir |

## KREDILIKARTHR

Kredili kart hareketleri *

> Bu tablo tek kaynakta görüldü; adı ve alanları kendi kurulumunuzda kontrol edin.

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `BLMASKODU` | bigint |  | Bağlı olduğu üst kaydın numarası |
| `BLCHKODU` | bigint |  | Bağlı kaydın numarası (`CARIHR.BLKODU`) |
| `BORC` | double precision |  | Borç |
| `ALACAK` | double precision |  | Alacak |
| `KAYITTARIHI` | timestamp |  | Kayıt zamanı |
| `HAREKET_TURU` | smallint |  | Hareket türü |
| `OFFLINE_DURUM` | smallint |  | Çevrimdışı eşitleme durumu |
| `OFFLINE_GUID` | varchar | 40 | Çevrimdışı eşitleme kimliği |
| `BLFISKODU` | bigint |  | Bağlı kaydın numarası (`ADISYONFIS.BLKODU`) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLMASKODU` | [`KREDILIKART`](#kredilikart) | BLKODU ile eşleşir * |
| `BLCHKODU` | [`CARIHR`](04-cari.md#carihr) | BLKODU ile eşleşir |
| `BLFISKODU` | [`ADISYONFIS`](17-restoran.md#adisyonfis) | BLKODU ile eşleşir |

## KREDILIKARTKONTOR

Kredili kart kontör yüklemeleri *

> Bu tablo tek kaynakta görüldü; adı ve alanları kendi kurulumunuzda kontrol edin.

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `BLMASKODU` | bigint |  | Bağlı olduğu üst kaydın numarası |
| `KREDI` | integer |  | Kredi |
| `TIP` | smallint |  | Tip |
| `ILK_KREDI` | integer |  | İlk kredi |
| `KAYITTARIHI` | timestamp |  | Kayıt zamanı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLMASKODU` | [`KREDILIKART`](#kredilikart) | BLKODU ile eşleşir * |

## KREDILIKART_ADETLIHR

Adetli kredili kart hareketleri *

> Bu tablo tek kaynakta görüldü; adı ve alanları kendi kurulumunuzda kontrol edin.

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `TARIH` | timestamp |  | Tarih |
| `KARTNO` | varchar | 32 | Kart numarası |
| `ISLEM_DETAY` | varchar | 100 | İşlem ayrıntısı |

## ONODEME_TANIM

Ön ödeme tanımları *

> Bu tablo tek kaynakta görüldü; adı ve alanları kendi kurulumunuzda kontrol edin.

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `TANIMI` | varchar | 100 | Tanım |
| `BLSTKODU` | bigint |  | Bağlı kaydın numarası (`STOK.BLKODU`) |
| `MIKTAR` | integer |  | Miktar |
| `GECERLILIK_SURESI` | integer |  | Geçerlilik süresi |
| `KULLANIM_FIYATI` | double precision |  | Kullanım fiyatı |
| `SATIS_FIYATI` | double precision |  | Satış fiyatı |
| `GUNLUK_LIMIT` | integer |  | Günlük limit |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLSTKODU` | [`STOK`](01-stok-kart.md#stok) | BLKODU ile eşleşir |

## ONODEME_SATIS

Ön ödemeli satışlar *

> Bu tablo tek kaynakta görüldü; adı ve alanları kendi kurulumunuzda kontrol edin.

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `BLCRKODU` | bigint |  | Bağlı kaydın numarası (`CARI.BLKODU`) |
| `BLSTKODU` | bigint |  | Bağlı kaydın numarası (`STOK.BLKODU`) |
| `SATIS_TARIHI` | timestamp |  | Satış tarihi |
| `MIKTARI` | double precision |  | Miktar |
| `GECERLILIK_TARIHI` | timestamp |  | Geçerlilik tarihi |
| `FIYATI` | double precision |  | Fiyat |
| `TUTARI` | double precision |  | Tutar |
| `BLFTKODU` | bigint |  | Bağlı kaydın numarası (`FATURA.BLKODU`) |
| `IPTAL` | smallint |  | İptal edildi mi? |
| `KAYDEDEN` | varchar | 20 | Kaydı açan kullanıcı |
| `DEGISTIREN` | varchar | 20 | Son değiştiren kullanıcı |
| `DEGISTIRME_TARIHI` | timestamp |  | Son değişiklik zamanı |
| `GUNLUK_LIMIT` | integer |  | Günlük limit |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLCRKODU` | [`CARI`](04-cari.md#cari) | BLKODU ile eşleşir |
| `BLSTKODU` | [`STOK`](01-stok-kart.md#stok) | BLKODU ile eşleşir |
| `BLFTKODU` | [`FATURA`](06-fatura.md#fatura) | BLKODU ile eşleşir |

## ONODEME_DETAY

Ön ödemenin satırları *

> Bu tablo tek kaynakta görüldü; adı ve alanları kendi kurulumunuzda kontrol edin.

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `BLMASKODU` | bigint |  | Bağlı olduğu üst kaydın numarası |
| `TARIHI` | timestamp |  | Tarih |
| `EVRAK_NO` | varchar | 30 | Evrak numarası |
| `MIKTARI` | double precision |  | Miktar |
| `ENTEGRASYON` | varchar | 30 | Hareketi oluşturan modülün bağlantı bilgisi |

## TUPSU

Tüp ve su satış siparişleri *

> Bu tablo tek kaynakta görüldü; adı ve alanları kendi kurulumunuzda kontrol edin.

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `BLCRKODU` | bigint |  | Bağlı kaydın numarası (`CARI.BLKODU`) |
| `FIS_NO` | varchar | 30 | Fiş numarası |
| `TARIHI` | timestamp |  | Tarih |
| `ACIKLAMA` | varchar | 100 | Açıklama |
| `MUHASEBELENDI` | smallint |  | Muhasebeleşti mi? |
| `TOPLAM_TUTAR` | double precision |  | Toplam tutar |
| `KAYDEDEN` | varchar | 20 | Kaydı açan kullanıcı |
| `DEGISTIREN` | varchar | 20 | Son değiştiren kullanıcı |
| `DEGISTIRME_TARIHI` | timestamp |  | Son değişiklik zamanı |
| `SILINDI` | smallint |  | Silindi mi? Raporda `SILINDI = 0` süzün |
| `SUBE_KODU` | varchar | 30 | Şube kodu |
| `TESLIM_EDEN` | varchar | 50 | Teslim eden |
| `TESLIM_TARIHI` | timestamp |  | Teslim tarihi |
| `DEPO_ADI` | varchar | 30 | Depo adı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLCRKODU` | [`CARI`](04-cari.md#cari) | BLKODU ile eşleşir |

## TUPSU_DT

Tüp ve su siparişinin satırları *

> Bu tablo tek kaynakta görüldü; adı ve alanları kendi kurulumunuzda kontrol edin.

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `BLSTKODU` | bigint |  | Bağlı kaydın numarası (`STOK.BLKODU`) |
| `STOKKODU` | varchar | 30 | Stok kodu |
| `STOK_ADI` | varchar | 250 | Stok adı |
| `BIRIMI` | varchar | 15 | Birim |
| `MIKTARI` | double precision |  | Miktar |
| `FIYATI` | double precision |  | Fiyat |
| `TUTARI` | double precision |  | Tutar |
| `BLMASKODU` | bigint |  | Bağlı olduğu üst kaydın numarası |
| `ARA_TUTAR` | double precision |  | Ara tutar |
| `MUHASEBELENDI` | smallint |  | Muhasebeleşti mi? |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLSTKODU` | [`STOK`](01-stok-kart.md#stok) | BLKODU ile eşleşir |
| `BLMASKODU` | [`TUPSU`](#tupsu) | BLKODU ile eşleşir * |

## TUPSU_DEGISIM

Tüp değişim kayıtları *

> Bu tablo tek kaynakta görüldü; adı ve alanları kendi kurulumunuzda kontrol edin.

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `BLMASKODU` | bigint |  | Bağlı olduğu üst kaydın numarası |
| `MIKTARI` | double precision |  | Miktar |
| `FIYATI` | double precision |  | Fiyat |
| `TUTARI` | double precision |  | Tutar |
| `ACIKLAMA` | varchar | 150 | Açıklama |
| `MUHASEBELENDI` | smallint |  | Muhasebeleşti mi? |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLMASKODU` | [`TUPSU`](#tupsu) | BLKODU ile eşleşir * |

## TUPSU_STOK_ESLESTIRME

Dolu ve boş tüp stok eşleştirmeleri *

> Bu tablo tek kaynakta görüldü; adı ve alanları kendi kurulumunuzda kontrol edin.

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `FIYATI` | double precision |  | Fiyat |
| `VARSAYILAN` | smallint |  | Varsayılan mı? |

## SATIR_IPTAL

İptal edilen satış satırları *

> Bu tablo tek kaynakta görüldü; adı ve alanları kendi kurulumunuzda kontrol edin.

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `BLFTKODU` | bigint |  | Bağlı kaydın numarası (`FATURA.BLKODU`) |
| `BLSTKODU` | bigint |  | Bağlı kaydın numarası (`STOK.BLKODU`) |
| `KAYDEDEN` | varchar | 20 | Kaydı açan kullanıcı |
| `KAYIT_TARIHI` | timestamp |  | Kayıt zamanı |
| `STOK_ADI` | varchar | 250 | Stok adı |
| `BIRIMI` | varchar | 15 | Birim |
| `MIKTARI` | double precision |  | Miktar |
| `TUTARI` | double precision |  | Tutar |
| `SUBE_KODU` | varchar | 30 | Şube kodu |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLFTKODU` | [`FATURA`](06-fatura.md#fatura) | BLKODU ile eşleşir |
| `BLSTKODU` | [`STOK`](01-stok-kart.md#stok) | BLKODU ile eşleşir |
