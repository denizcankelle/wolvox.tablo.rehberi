# CRM ve Takip Modülü

[← Ana sayfa](../README.md) · 18 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`FIRSAT`](#firsat) | Satış fırsatları | 23 |
| [`CRM_CARI_LISTE`](#crm_cari_liste) | CRM cari listeleri | 4 |
| [`CRM_CARI_LISTE_DETAY`](#crm_cari_liste_detay) | CRM cari listesinin satırları | 5 |
| [`CRM_DURUM_TANIM`](#crm_durum_tanim) | CRM durum tanımları | 6 |
| [`ANKET`](#anket) | Anketler | 13 |
| [`ANKET_DT`](#anket_dt) | Anket soruları | 8 |
| [`ANKET_DTCVP`](#anket_dtcvp) | Anket sorusunun cevap seçenekleri | 7 |
| [`ANKET_SONUC`](#anket_sonuc) | Anket sonuçları | 15 |
| [`MMERKEZI_HR`](#mmerkezi_hr) | Müşteri merkezi görüşme kayıtları | 8 |
| [`CALLERID_LISTE`](#callerid_liste) | Arayan numara kayıtları | 15 |
| [`ROTA_PLANLAMA`](#rota_planlama) | Ziyaret rotası planları | 16 |
| [`ROTA_HAREKET`](#rota_hareket) | Ziyaret rotası hareketleri | 12 |
| [`UYARI_HATIRLATMA`](#uyari_hatirlatma) | Uyarı ve hatırlatmalar | 8 |
| [`MAIL_SMS_SABLON`](#mail_sms_sablon) | E-posta ve SMS şablonları | 15 |
| [`MAIL_SMS_LOG`](#mail_sms_log) | Gönderilen e-posta ve SMS günlüğü | 11 |
| [`KEYWORDS_TANIM`](#keywords_tanim) | Anahtar kelime tanımları | 3 |
| [`KEYWORDS_KAYIT`](#keywords_kayit) | Kayıtlara verilen anahtar kelimeler | 4 |
| [`NOT_TANIMLARI`](#not_tanimlari) | Hazır not tanımları | 3 |

## FIRSAT

Satış fırsatları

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
| `FIRSATADI` | varchar | 50 | Fırsatın adı |
| `FIRSATKODU` | varchar | 30 | Fırsat kodu |
| `TAHMINISATISTUTARI` | double precision |  | Tahmini satış tutarı |
| `TAHMINITAMAMLANMATARIHI` | timestamp |  | Tahmini tamamlanma tarihi |
| `TAHMINITESLIMATTARIHI` | timestamp |  | Tahmini teslimat tarihi |
| `OLASILIK` | smallint |  | Gerçekleşme olasılığı |
| `SONRAKIADIM` | varchar | 50 | Sonraki adım |
| `SATISKANALI` | smallint |  | Satış kanalı |
| `BAYIBLKODU` | bigint |  | Bayinin kayıt numarası |
| `SORUMLULAR` | varchar | 500 | Sorumlular |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLCRKODU` | [`CARI`](04-cari.md#cari) | BLKODU ile eşleşir |
| `BLKAMPANYAKODU` | [`KAMPANYA`](03-fiyat.md#kampanya) | BLKODU ile eşleşir |
| `BLCARIYETKILIKODU` | [`CARI_YETKILI`](04-cari.md#cari_yetkili) | BLKODU ile eşleşir |

## CRM_CARI_LISTE

CRM cari listeleri

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `ACIKLAMA` | varchar | 200 | Açıklama |
| `AKTIF` | smallint |  | Aktif mi? (1 aktif, 0 pasif) |
| `LISTEADI` | varchar | 100 | Liste adı |

## CRM_CARI_LISTE_DETAY

CRM cari listesinin satırları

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

CRM durum tanımları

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

Anketler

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

Anket soruları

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

Anket sorusunun cevap seçenekleri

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
| `BLDTKODU` | bigint |  | Bağlı kaydın numarası (`ANKET_DT.BLKODU`) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLDTKODU` | [`ANKET_DT`](#anket_dt) | BLKODU ile eşleşir * |

## ANKET_SONUC

Anket sonuçları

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
| `BLANKODU` | bigint |  | Bağlı kaydın numarası (`ANKET.BLKODU`) |
| `BLDTKODU` | bigint |  | Bağlı kaydın numarası (`ANKET_DT.BLKODU`) |
| `BLKISIKODU` | bigint |  | Ankete katılan kişinin kayıt numarası |
| `BLCVPKODU` | bigint |  | Bağlı kaydın numarası (`ANKET_DTCVP.BLKODU`) |
| `CEVAPACIKLAMA` | varchar | 500 | Cevabın açıklaması |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLCARIYETKILIKODU` | [`CARI_YETKILI`](04-cari.md#cari_yetkili) | BLKODU ile eşleşir |
| `BLANKODU` | [`ANKET`](#anket) | BLKODU ile eşleşir * |
| `BLCVPKODU` | [`ANKET_DTCVP`](#anket_dtcvp) | BLKODU ile eşleşir * |
| `BLDTKODU` | [`ANKET_DT`](#anket_dt) | BLKODU ile eşleşir * |

## MMERKEZI_HR

Müşteri merkezi görüşme kayıtları

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `MODUL_KODU` | varchar | 10 | Modül kodu |
| `BLMASKODU` | bigint |  | Bağlı olduğu üst kaydın numarası |
| `ORAN` | double precision |  | Oran |
| `TUTAR` | double precision |  | Tutar |
| `BLHRKODU` | bigint |  | Bağlı hareket satırının numarası |
| `MM_KODU` | varchar | 30 | Masraf merkezi kodu |
| `MM_TANIMI` | varchar | 50 | Masraf merkezi tanımı |

## CALLERID_LISTE

Arayan numara kayıtları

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
| `CAGRI_TURU` | varchar | 15 | Çağrı türü |
| `CAGRI_ID` | double precision |  | Çağrı numarası |
| `SESKAYITDURUMU` | smallint |  | Ses kaydının durumu |
| `SESKAYITID` | varchar | 200 | Ses kaydının kimliği |
| `CAGRI_IDKODU` | varchar | 50 | Çağrının kimlik kodu |
| `SANTRAL_TURU` | varchar | 20 | Santral türü |

## ROTA_PLANLAMA

Ziyaret rotası planları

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
| `BLPAZKODU` | bigint |  | Pazarlamacının kayıt numarası |

## ROTA_HAREKET

Ziyaret rotası hareketleri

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
| `CARI_KODU` | varchar | 30 | Cari kodu |
| `TICARI_UNVANI` | varchar | 250 | Ticari unvan |
| `ZIYARET_EDILDI` | smallint |  | Ziyaret edilme durumu |
| `SONRAKI_ZIYARET_TARIHI` | timestamp |  | Sonraki ziyaret tarihi |
| `ROTA_DISI` | smallint |  | Rota dışı ziyaret seçeneği |
| `ADRESE_UZAKLIK` | integer |  | Adrese uzaklık |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLCRKODU` | [`CARI`](04-cari.md#cari) | BLKODU ile eşleşir |

## UYARI_HATIRLATMA

Uyarı ve hatırlatmalar

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `MODUL` | varchar | 30 | Modül |
| `KONTROL_ET` | smallint |  | Kontrol edilsin mi? |
| `UYARI_ONCESI_SURE` | smallint |  | Uyarıdan önceki süre |
| `UYARI_EK_ALAN1` | double precision |  | Uyarının ek alanı |
| `PERSONELLER` | blob |  | İlgili personeller |
| `UYARI_RENGI_NORMAL` | bigint |  | Normal uyarı rengi |
| `UYARI_RENGI_GECIKEN` | bigint |  | Geciken uyarı rengi |

## MAIL_SMS_SABLON

E-posta ve SMS şablonları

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
| `MAIL_SABLON` | blob |  | E-posta şablonu |
| `SMS_SABLON` | blob |  | SMS şablonu |
| `ISLEM_C` | varchar | 105 | Açıklaması bilinmiyor |
| `MAIL_CARI_YETKDEP` | varchar | 30 | E-posta gidecek yetkilinin bölümü |
| `SMS_CARI_TEL` | smallint |  | SMS için kullanılacak cari telefonu |
| `SMS_CARI_YETKDEP` | varchar | 30 | SMS gidecek yetkilinin bölümü |
| `CRM_AKTIVITE_EKLE` | smallint |  | CRM aktivitesi ekleme seçeneği |

## MAIL_SMS_LOG

Gönderilen e-posta ve SMS günlüğü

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
| `ALICI_ADRES` | varchar | 75 | Alıcının adresi |
| `BLMASKODU2` | bigint |  | İkinci üst kaydın numarası |

## KEYWORDS_TANIM

Anahtar kelime tanımları

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `TANIMI` | varchar | 100 | Tanım |
| `MODUL` | varchar | 20 | Modül |

## KEYWORDS_KAYIT

Kayıtlara verilen anahtar kelimeler

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `BLMASKODU` | bigint |  | Bağlı olduğu üst kaydın numarası |
| `MODUL` | varchar | 20 | Modül |
| `BLTANIMKODU` | bigint |  | Bağlı kaydın numarası (`KEYWORDS_TANIM.BLKODU`) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLTANIMKODU` | [`KEYWORDS_TANIM`](#keywords_tanim) | BLKODU ile eşleşir * |

## NOT_TANIMLARI

Hazır not tanımları

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `ACIKLAMA` | varchar | 100 | Açıklama |
| `KODU` | varchar | 15 | Kod |
