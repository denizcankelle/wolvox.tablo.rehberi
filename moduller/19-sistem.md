# Sistem ve Ayarlar Modülü

[← Ana sayfa](../README.md) · 17 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`AYAR`](#ayar) | Program ayarları | 30 |
| [`SUBE_AYAR`](#sube_ayar) | Şube tanımları ve ayarları * | 5 |
| [`ZORUNLU_ALANLAR`](#zorunlu_alanlar) | Zorunlu alan tanımları | 5 |
| [`OZELALANGRUP`](#ozelalangrup) | Özel alan grupları | 5 |
| [`OZELALANTANIM`](#ozelalantanim) | Özel alan tanımları | 5 |
| [`KULLANICI_OZELRAPOR`](#kullanici_ozelrapor) | Kullanıcının özel raporları * | 6 |
| [`LANG_CUSTOMIZE`](#lang_customize) | Ekran yazılarının özel çevirileri | 3 |
| [`DEGISIM_LOG`](#degisim_log) | Kayıt değişiklik günlüğü | 5 |
| [`BELGELOG`](#belgelog) | Belge işlem günlüğü * | 7 |
| [`BELGEKILIT`](#belgekilit) | Açık belgelerin kilitleri * | 3 |
| [`USERLOGIN_LOG`](#userlogin_log) | Kullanıcı giriş günlüğü * | 3 |
| [`WEBENT_LOG_TABLE`](#webent_log_table) | Web entegrasyonu değişiklik günlüğü | 5 |
| [`OFFLINE_UPDATE_LOG`](#offline_update_log) | Çevrimdışı eşitleme günlüğü * | 5 |
| [`FRANCHISESYNC`](#franchisesync) | Bayi (franchise) eşitleme kayıtları * | 2 |
| [`DOKUMAN_KAYIT`](#dokuman_kayit) | Kayıtlara eklenen dokümanlar * | 18 |
| [`EVENTS`](#events) | Takvim etkinlikleri * | 17 |
| [`RESOURCES`](#resources) | Takvim kaynakları (kişi, araç gibi) * | 2 |

## AYAR

Program ayarları

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `PARA_BIRIMI` | varchar | 25 | Para birimi |
| `PARA_ORAN` | smallint |  | Para oranı |
| `DOVIZ_KULLAN` | smallint |  | Döviz kullanılıyor mu? |
| `DOVIZ_BIRIMI` | varchar | 4 | Döviz birimi |
| `DOVIZ_HASSASIYET` | smallint |  | Döviz ondalık basamak sayısı |
| `DOVIZ_ISLEMI_1` | smallint |  | Döviz işlemi 1 |
| `DOVIZ_ISLEMI_2` | smallint |  | Döviz işlemi 2 |
| `DOVIZ_ISLEMI_3` | smallint |  | Döviz işlemi 3 |
| `DOVIZ_ISLEMI_4` | smallint |  | Döviz işlemi 4 |
| `ONAY_TARIHI` | timestamp |  | Onay tarihi |
| `KASA_ADI` | varchar | 20 | Kasa adı |
| `DEPO_ADI` | varchar | 30 | Depo adı |
| `SERINO_GUN` | smallint |  | Seri numarası günü |
| `SERINO_AY` | smallint |  | Seri numarası ayı |
| `SERINO_YIL` | smallint |  | Seri numarası yılı |
| `STOK_LIMIT_KONTROL` | smallint |  | Stok limiti kontrolü |
| `GM_ENTEGRASYON_TIPI` | smallint |  | Genel muhasebeye aktarım tipi |
| `GM_BONUS_HESAP_KODU` | varchar | 30 | Bonus muhasebe hesap kodu |
| `STOK_BARKOD_TIPI` | smallint |  | Stok barkod tipi |
| `STOK_BARKOD_ULKE` | varchar | 3 | Stok barkodunun ülke kodu |
| `BIRIM_UCRETI_ELEKTRIK` | double precision |  | Elektrik birim ücreti |
| `STOK_ALIS_FIYATI_KONTROL` | smallint |  | Alış fiyatı kontrolü |
| `GENEL_BLOB` | blob |  | Ek veriler (ikili) |
| `SERINO_ISLEMTURU` | smallint |  | Seri numarası işlem türü |
| `BONUS_MATRAHI` | smallint |  | Bonus matrahı |
| `STOK_BIRIMI` | varchar | 15 | Stok birimi |
| `STOK_BAKIYE_UYARI` | smallint |  | Stok bakiye uyarısı |
| `BONUS_ODEME_TIPI` | smallint |  | Bonus ödeme tipi |
| `CARI_KREDI_LIMIT_UYARI` | smallint |  | Cari kredi limiti uyarısı |

## SUBE_AYAR

Şube tanımları ve ayarları *

> Bu tablo tek kaynakta görüldü; adı ve alanları kendi kurulumunuzda kontrol edin.

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `HESAPKODU_100` | varchar | 30 | 100 kasa hesabının kodu |
| `HESAPKODU_120` | varchar | 30 | 120 alıcılar hesabının kodu |
| `SUBE_KODU` | varchar | 30 | Şube kodu |
| `HESAPKODU_131` | varchar | 30 | 131 hesabının kodu |

## ZORUNLU_ALANLAR

Zorunlu alan tanımları

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | double precision |  | Kaydın numarası (birincil anahtar) |
| `TABLO_ADI` | varchar | 40 | Tablo adı |
| `ALAN_ADI` | varchar | 40 | Alan adı |
| `ALAN_TIPI` | smallint |  | Alan tipi |
| `MODUL_KODU` | varchar | 40 | Modül kodu |

## OZELALANGRUP

Özel alan grupları

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `BASLIK` | varchar | 25 | Başlık |
| `AKTIF` | smallint |  | Aktif mi? (1 aktif, 0 pasif) |
| `MODUL` | varchar | 30 | Modül |
| `SIRALAMA` | integer |  | Sıralama |

## OZELALANTANIM

Özel alan tanımları

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `BASLIK` | varchar | 25 | Başlık |
| `AKTIF` | smallint |  | Aktif mi? (1 aktif, 0 pasif) |
| `SIRALAMA` | integer |  | Sıralama |
| `UZUNLUK` | integer |  | Uzunluk |

## KULLANICI_OZELRAPOR

Kullanıcının özel raporları *

> Bu tablo tek kaynakta görüldü; adı ve alanları kendi kurulumunuzda kontrol edin.

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `SURUM` | smallint |  | Sürüm |
| `KAYDEDEN` | varchar | 20 | Kaydı açan kullanıcı |
| `DEGISTIREN` | varchar | 20 | Son değiştiren kullanıcı |
| `KAYIT_TARIHI` | timestamp |  | Kayıt zamanı |
| `DEGISTIRME_TARIHI` | timestamp |  | Son değişiklik zamanı |

## LANG_CUSTOMIZE

Ekran yazılarının özel çevirileri

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `ORJ_TEXT` | varchar | 100 | Asıl metin |
| `TRS_TEXT` | varchar | 100 | Çevrilmiş metin |

## DEGISIM_LOG

Kayıt değişiklik günlüğü

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `TARIHI` | timestamp |  | Tarih |
| `TABLO_ADI` | varchar | 32 | Tablo adı |
| `BLMASKODU` | bigint |  | Bağlı olduğu üst kaydın numarası |
| `KULLANICI` | varchar | 20 | Kullanıcı |

## BELGELOG

Belge işlem günlüğü *

> Bu tablo tek kaynakta görüldü; adı ve alanları kendi kurulumunuzda kontrol edin.

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `KAYIT_TARIHI` | timestamp |  | Kayıt zamanı |
| `MODUL` | varchar | 20 | Modül |
| `BLMASKODU` | bigint |  | Bağlı olduğu üst kaydın numarası |
| `BASLIK` | varchar | 50 | Başlık |
| `ACIKLAMA` | varchar | 250 | Açıklama |
| `OKUNDU` | smallint |  | Okundu mu? |

## BELGEKILIT

Açık belgelerin kilitleri *

> Bu tablo tek kaynakta görüldü; adı ve alanları kendi kurulumunuzda kontrol edin.

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `KAYIT_TARIHI` | timestamp |  | Kayıt zamanı |
| `BLMASKODU` | bigint |  | Bağlı olduğu üst kaydın numarası |

## USERLOGIN_LOG

Kullanıcı giriş günlüğü *

> Bu tablo tek kaynakta görüldü; adı ve alanları kendi kurulumunuzda kontrol edin.

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `TARIHI` | timestamp |  | Tarih |
| `ACIKLAMA` | varchar | 150 | Açıklama |

## WEBENT_LOG_TABLE

Web entegrasyonu değişiklik günlüğü

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `MODUL` | varchar | 64 | Modül |
| `TARIHI` | timestamp |  | Tarih |
| `DURUMU` | varchar | 1 | Durum |
| `STOKKODU` | varchar | 30 | Stok kodu |

## OFFLINE_UPDATE_LOG

Çevrimdışı eşitleme günlüğü *

> Bu tablo tek kaynakta görüldü; adı ve alanları kendi kurulumunuzda kontrol edin.

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `MODUL` | varchar | 64 | Modül |
| `TARIHI` | timestamp |  | Tarih |
| `DURUMU` | varchar | 1 | Durum |
| `OFFLINE_GUID` | varchar | 40 | Çevrimdışı eşitleme kimliği |

## FRANCHISESYNC

Bayi (franchise) eşitleme kayıtları *

> Bu tablo tek kaynakta görüldü; adı ve alanları kendi kurulumunuzda kontrol edin.

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `TABLO` | varchar | 50 | Tablo |

## DOKUMAN_KAYIT

Kayıtlara eklenen dokümanlar *

> Bu tablo tek kaynakta görüldü; adı ve alanları kendi kurulumunuzda kontrol edin.

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `ACIKLAMA` | varchar | 150 | Açıklama |
| `DURUMU` | smallint |  | Durum |
| `OZEL_KODU1` | varchar | 20 | Özel kod 1 |
| `OZEL_KODU2` | varchar | 20 | Özel kod 2 |
| `OZEL_KODU3` | varchar | 20 | Özel kod 3 |
| `GRUBU` | varchar | 35 | Ana grup |
| `ARA_GRUBU` | varchar | 35 | Ara grup |
| `ALT_GRUBU` | varchar | 35 | Alt grup |
| `BLCRKODU` | bigint |  | Bağlı kaydın numarası (`CARI.BLKODU`) |
| `BLSTKODU` | bigint |  | Bağlı kaydın numarası (`STOK.BLKODU`) |
| `NOTLAR` | blob |  | Notlar |
| `TARIHI` | timestamp |  | Tarih |
| `KAYDEDEN` | varchar | 20 | Kaydı açan kullanıcı |
| `DEGISTIREN` | varchar | 20 | Son değiştiren kullanıcı |
| `KAYIT_TARIHI` | timestamp |  | Kayıt zamanı |
| `DEGISTIRME_TARIHI` | timestamp |  | Son değişiklik zamanı |
| `SUBE_KODU` | varchar | 30 | Şube kodu |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLCRKODU` | [`CARI`](04-cari.md#cari) | BLKODU ile eşleşir |
| `BLSTKODU` | [`STOK`](01-stok-kart.md#stok) | BLKODU ile eşleşir |

## EVENTS

Takvim etkinlikleri *

> Bu tablo tek kaynakta görüldü; adı ve alanları kendi kurulumunuzda kontrol edin.

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DESCRIPTION` | varchar | 255 | Açıklama |
| `NOTES` | varchar | 3000 | Not |
| `BLCRKODU` | varchar | 10 | Bağlı kaydın numarası (`CARI.BLKODU`) |
| `TIPI` | varchar | 20 | Tip |
| `DURUMU` | varchar | 4 | Durum |
| `BLKAMPANYAKODU` | varchar | 10 | Bağlı kaydın numarası (`KAMPANYA.BLKODU`) |
| `BLFIRSATKODU` | varchar | 10 | Bağlı kaydın numarası (`FIRSAT.BLKODU`) |
| `KAYDEDEN` | varchar | 20 | Kaydı açan kullanıcı |
| `DEGISTIREN` | varchar | 20 | Son değiştiren kullanıcı |
| `DEGISTIRME_TARIHI` | timestamp |  | Son değişiklik zamanı |
| `KODU` | varchar | 30 | Kod |
| `ENTEGRASYON` | varchar | 30 | Hareketi oluşturan modülün bağlantı bilgisi |
| `OZEL_KODU1` | varchar | 30 | Özel kod 1 |
| `OZEL_KODU2` | varchar | 30 | Özel kod 2 |
| `OZEL_KODU3` | varchar | 30 | Özel kod 3 |
| `BLCARIYETKILIKODU` | bigint |  | Bağlı kaydın numarası (`CARI_YETKILI.BLKODU`) |
| `KAYIT_TARIHI` | timestamp |  | Kayıt zamanı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLCRKODU` | [`CARI`](04-cari.md#cari) | BLKODU ile eşleşir |
| `BLKAMPANYAKODU` | [`KAMPANYA`](03-fiyat.md#kampanya) | BLKODU ile eşleşir |
| `BLFIRSATKODU` | [`FIRSAT`](05-crm.md#firsat) | BLKODU ile eşleşir |
| `BLCARIYETKILIKODU` | [`CARI_YETKILI`](04-cari.md#cari_yetkili) | BLKODU ile eşleşir |

## RESOURCES

Takvim kaynakları (kişi, araç gibi) *

> Bu tablo tek kaynakta görüldü; adı ve alanları kendi kurulumunuzda kontrol edin.

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DESCRIPTION` | varchar | 255 | Açıklama |
| `NOTES` | varchar | 255 | Not |
