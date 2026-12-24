# CRM ve Takip Modülü

[← Ana sayfa](../README.md) · 18 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`FIRSAT`](#firsat) | Satış fırsatları * | 13 |
| [`CRM_CARI_LISTE`](#crm_cari_liste) | CRM cari listeleri * | 3 |
| [`CRM_CARI_LISTE_DETAY`](#crm_cari_liste_detay) | CRM cari listesinin satırları * | 5 |
| [`CRM_DURUM_TANIM`](#crm_durum_tanim) | CRM durum tanımları * | 6 |
| [`ANKET`](#anket) | Anketler * | 13 |
| [`ANKET_DT`](#anket_dt) | Anket soruları * | 8 |
| [`ANKET_DTCVP`](#anket_dtcvp) | Anket sorusunun cevap seçenekleri * | 6 |
| [`ANKET_SONUC`](#anket_sonuc) | Anket sonuçları * | 10 |
| [`MMERKEZI_HR`](#mmerkezi_hr) | Müşteri merkezi görüşme kayıtları * | 5 |
| [`CALLERID_LISTE`](#callerid_liste) | Arayan numara kayıtları * | 9 |
| [`ROTA_PLANLAMA`](#rota_planlama) | Ziyaret rotası planları * | 15 |
| [`ROTA_HAREKET`](#rota_hareket) | Ziyaret rotası hareketleri * | 8 |
| [`UYARI_HATIRLATMA`](#uyari_hatirlatma) | Uyarı ve hatırlatmalar | 3 |
| [`MAIL_SMS_SABLON`](#mail_sms_sablon) | E-posta ve SMS şablonları * | 8 |
| [`MAIL_SMS_LOG`](#mail_sms_log) | Gönderilen e-posta ve SMS günlüğü * | 9 |
| [`KEYWORDS_TANIM`](#keywords_tanim) | Anahtar kelime tanımları * | 3 |
| [`KEYWORDS_KAYIT`](#keywords_kayit) | Kayıtlara verilen anahtar kelimeler * | 3 |
| [`NOT_TANIMLARI`](#not_tanimlari) | Hazır not tanımları * | 3 |

## FIRSAT

Satış fırsatları *

> Bu tablo tek kaynakta görüldü; adı ve alanları kendi kurulumunuzda kontrol edin.

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `BLCRKODU` | bigint |  | Bağlı kaydın numarası (`CARI.BLKODU`) |
| `BLKAMPANYAKODU` | bigint |  | Bağlı kaydın numarası (`KAMPANYA.BLKODU`) |
| `DURUMU` | smallint |  | Durum |
| `OZEL_KODU1` | varchar | 20 | Özel kod 1 |
| `OZEL_KODU2` | varchar | 20 | Özel kod 2 |
| `KAYITTARIHI` | timestamp |  | Kayıt zamanı |
| `ACIKLAMA` | blob |  | Açıklama |
| `KAYDEDEN` | varchar | 20 | Kaydı açan kullanıcı |
| `DEGISTIREN` | varchar | 20 | Son değiştiren kullanıcı |
| `DEGISTIRME_TARIHI` | timestamp |  | Son değişiklik zamanı |
| `SUBE_KODU` | varchar | 30 | Şube kodu |
| `BLCARIYETKILIKODU` | bigint |  | Bağlı kaydın numarası (`CARI_YETKILI.BLKODU`) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLCRKODU` | [`CARI`](04-cari.md#cari) | BLKODU ile eşleşir |
| `BLKAMPANYAKODU` | [`KAMPANYA`](03-fiyat.md#kampanya) | BLKODU ile eşleşir |
| `BLCARIYETKILIKODU` | [`CARI_YETKILI`](04-cari.md#cari_yetkili) | BLKODU ile eşleşir |

## CRM_CARI_LISTE

CRM cari listeleri *

> Bu tablo tek kaynakta görüldü; adı ve alanları kendi kurulumunuzda kontrol edin.

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `ACIKLAMA` | varchar | 200 | Açıklama |
| `AKTIF` | smallint |  | Aktif mi? (1 aktif, 0 pasif) |

## CRM_CARI_LISTE_DETAY

CRM cari listesinin satırları *

> Bu tablo tek kaynakta görüldü; adı ve alanları kendi kurulumunuzda kontrol edin.

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `BLMASKODU` | bigint |  | Bağlı olduğu üst kaydın numarası |
| `BLCRKODU` | bigint |  | Bağlı kaydın numarası (`CARI.BLKODU`) |
| `SORUMLU` | varchar | 100 | Sorumlu |
| `ACIKLAMA` | varchar | 200 | Açıklama |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLMASKODU` | [`CRM_CARI_LISTE`](#crm_cari_liste) | BLKODU ile eşleşir * |
| `BLCRKODU` | [`CARI`](04-cari.md#cari) | BLKODU ile eşleşir |

## CRM_DURUM_TANIM

CRM durum tanımları *

> Bu tablo tek kaynakta görüldü; adı ve alanları kendi kurulumunuzda kontrol edin.

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `KODU` | smallint |  | Kod |
| `TANIMI` | varchar | 50 | Tanım |
| `VARSAYILAN` | smallint |  | Varsayılan mı? |
| `MODUL` | varchar | 30 | Modül |
| `SIRALAMA` | smallint |  | Sıralama |

## ANKET

Anketler *

> Bu tablo tek kaynakta görüldü; adı ve alanları kendi kurulumunuzda kontrol edin.

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `KODU` | varchar | 30 | Kod |
| `TANIMI` | varchar | 300 | Tanım |
| `OZEL_KODU` | varchar | 50 | Özel kod |
| `GRUBU` | varchar | 100 | Ana grup |
| `ACIKLAMA` | varchar | 500 | Açıklama |
| `TARIH` | timestamp |  | Tarih |
| `DURUMU` | smallint |  | Durum |
| `KAYDEDEN` | varchar | 20 | Kaydı açan kullanıcı |
| `DEGISTIREN` | varchar | 20 | Son değiştiren kullanıcı |
| `DEGISTIRME_TARIHI` | timestamp |  | Son değişiklik zamanı |
| `SUBE_KODU` | varchar | 30 | Şube kodu |
| `GECERLI_SUBELER` | blob |  | Geçerli olduğu şubeler |

## ANKET_DT

Anket soruları *

> Bu tablo tek kaynakta görüldü; adı ve alanları kendi kurulumunuzda kontrol edin.

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `BLMASKODU` | bigint |  | Bağlı olduğu üst kaydın numarası |
| `SORU` | varchar | 1000 | Soru |
| `SIRA` | integer |  | Sıra |
| `AKTIF` | smallint |  | Aktif mi? (1 aktif, 0 pasif) |
| `KAYDEDEN` | varchar | 20 | Kaydı açan kullanıcı |
| `DEGISTIREN` | varchar | 20 | Son değiştiren kullanıcı |
| `DEGISTIRME_TARIHI` | timestamp |  | Son değişiklik zamanı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLMASKODU` | [`ANKET`](#anket) | BLKODU ile eşleşir * |

## ANKET_DTCVP

Anket sorusunun cevap seçenekleri *

> Bu tablo tek kaynakta görüldü; adı ve alanları kendi kurulumunuzda kontrol edin.

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `SIRA` | integer |  | Sıra |
| `CEVAP` | varchar | 200 | Cevap |
| `KAYDEDEN` | varchar | 20 | Kaydı açan kullanıcı |
| `DEGISTIREN` | varchar | 20 | Son değiştiren kullanıcı |
| `DEGISTIRME_TARIHI` | timestamp |  | Son değişiklik zamanı |

## ANKET_SONUC

Anket sonuçları *

> Bu tablo tek kaynakta görüldü; adı ve alanları kendi kurulumunuzda kontrol edin.

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `ENTEGRASYON` | varchar | 50 | Hareketi oluşturan modülün bağlantı bilgisi |
| `ADISOYADI` | varchar | 101 | Ad ve soyad |
| `CEVAP` | varchar | 500 | Cevap |
| `KAYDEDEN` | varchar | 20 | Kaydı açan kullanıcı |
| `DEGISTIREN` | varchar | 20 | Son değiştiren kullanıcı |
| `DEGISTIRME_TARIHI` | timestamp |  | Son değişiklik zamanı |
| `TARIH` | timestamp |  | Tarih |
| `BLCARIYETKILIKODU` | bigint |  | Bağlı kaydın numarası (`CARI_YETKILI.BLKODU`) |
| `SUBE_KODU` | varchar | 30 | Şube kodu |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLCARIYETKILIKODU` | [`CARI_YETKILI`](04-cari.md#cari_yetkili) | BLKODU ile eşleşir |

## MMERKEZI_HR

Müşteri merkezi görüşme kayıtları *

> Bu tablo tek kaynakta görüldü; adı ve alanları kendi kurulumunuzda kontrol edin.

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `MODUL_KODU` | varchar | 10 | Modül kodu |
| `BLMASKODU` | bigint |  | Bağlı olduğu üst kaydın numarası |
| `ORAN` | double precision |  | Oran |
| `TUTAR` | double precision |  | Tutar |

## CALLERID_LISTE

Arayan numara kayıtları *

> Bu tablo tek kaynakta görüldü; adı ve alanları kendi kurulumunuzda kontrol edin.

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `TARIHI` | timestamp |  | Tarih |
| `TICARI_UNVANI` | varchar | 250 | Ticari unvan |
| `YETKILISI` | varchar | 101 | Yetkili kişi |
| `TELEFON_NO` | varchar | 20 | Telefon numarası |
| `OKUNDU` | smallint |  | Okundu mu? |
| `SUBE_KODU` | varchar | 30 | Şube kodu |
| `SURE` | integer |  | Süre |
| `DAHILI_NO` | varchar | 100 | Dahili numara |

## ROTA_PLANLAMA

Ziyaret rotası planları *

> Bu tablo tek kaynakta görüldü; adı ve alanları kendi kurulumunuzda kontrol edin.

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `TARIHI` | timestamp |  | Tarih |
| `ARAC_PLAKA` | varchar | 10 | Araç plakası |
| `CIKIS_TARIHI` | timestamp |  | Çıkış tarihi |
| `DONUS_TARIHI` | timestamp |  | Dönüş tarihi |
| `BASLANGIC_KM` | integer |  | Başlangıç kilometresi |
| `BITIS_KM` | integer |  | Bitiş kilometresi |
| `SUBE_KODU` | varchar | 30 | Şube kodu |
| `KAYDEDEN` | varchar | 20 | Kaydı açan kullanıcı |
| `DEGISTIREN` | varchar | 20 | Son değiştiren kullanıcı |
| `DEGISTIRME_TARIHI` | timestamp |  | Son değişiklik zamanı |
| `ROTA_GRUBU` | varchar | 20 | Rota grubu |
| `ACIKLAMA` | varchar | 500 | Açıklama |
| `MODUL` | varchar | 20 | Modül |
| `GUNLER` | varchar | 20 | Günler |

## ROTA_HAREKET

Ziyaret rotası hareketleri *

> Bu tablo tek kaynakta görüldü; adı ve alanları kendi kurulumunuzda kontrol edin.

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `BLMASKODU` | bigint |  | Bağlı olduğu üst kaydın numarası |
| `BLCRKODU` | bigint |  | Bağlı kaydın numarası (`CARI.BLKODU`) |
| `GIRIS_TARIHI` | timestamp |  | Giriş tarihi |
| `CIKIS_TARIHI` | timestamp |  | Çıkış tarihi |
| `ACIKLAMA` | varchar | 100 | Açıklama |
| `CARI_KODU` | varchar |  | Cari kodu |
| `TICARI_UNVANI` | varchar |  | Ticari unvan |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLCRKODU` | [`CARI`](04-cari.md#cari) | BLKODU ile eşleşir |

## UYARI_HATIRLATMA

Uyarı ve hatırlatmalar

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `MODUL` | varchar | 30 | Modül |
| `KONTROL_ET` | smallint |  | Kontrol edilsin mi? |

## MAIL_SMS_SABLON

E-posta ve SMS şablonları *

> Bu tablo tek kaynakta görüldü; adı ve alanları kendi kurulumunuzda kontrol edin.

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `MODUL` | varchar | 30 | Modül |
| `DURUMU` | smallint |  | Durum |
| `ESKI_DURUM` | varchar | 50 | Eski durum |
| `YENI_DURUM` | varchar | 50 | Yeni durum |
| `MAIL_KONUSU` | varchar | 100 | E-postanın konusu |
| `ONAY_DURUMU` | smallint |  | Onay durumu |
| `MAIL_CARI_MAIL` | smallint |  | Carinin e-posta adresi |

## MAIL_SMS_LOG

Gönderilen e-posta ve SMS günlüğü *

> Bu tablo tek kaynakta görüldü; adı ve alanları kendi kurulumunuzda kontrol edin.

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `MODUL` | varchar | 30 | Modül |
| `BLMASKODU` | bigint |  | Bağlı olduğu üst kaydın numarası |
| `GONDERIM_TIPI` | smallint |  | Gönderim tipi |
| `KONU` | varchar | 100 | Konu |
| `MESAJ` | blob |  | Mesaj |
| `TARIHI` | timestamp |  | Tarih |
| `KAYDEDEN` | varchar | 20 | Kaydı açan kullanıcı |
| `MODUL2` | varchar | 20 | Modül 2 |

## KEYWORDS_TANIM

Anahtar kelime tanımları *

> Bu tablo tek kaynakta görüldü; adı ve alanları kendi kurulumunuzda kontrol edin.

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `TANIMI` | varchar | 100 | Tanım |
| `MODUL` | varchar | 20 | Modül |

## KEYWORDS_KAYIT

Kayıtlara verilen anahtar kelimeler *

> Bu tablo tek kaynakta görüldü; adı ve alanları kendi kurulumunuzda kontrol edin.

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `BLMASKODU` | bigint |  | Bağlı olduğu üst kaydın numarası |
| `MODUL` | varchar | 20 | Modül |

## NOT_TANIMLARI

Hazır not tanımları *

> Bu tablo tek kaynakta görüldü; adı ve alanları kendi kurulumunuzda kontrol edin.

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `ACIKLAMA` | varchar | 100 | Açıklama |
| `KODU` | varchar | 15 | Kod |
