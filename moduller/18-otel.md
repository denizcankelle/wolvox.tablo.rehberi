# Otel Modülü

[← Ana sayfa](../README.md) · 57 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`OTEL_REZERVASYON`](#otel_rezervasyon) | Rezervasyonlar * | 36 |
| [`OTEL_REZERVASYON_ODA`](#otel_rezervasyon_oda) | Rezervasyonun odaları * | 3 |
| [`OTEL_REZERVASYON_MUSTERI`](#otel_rezervasyon_musteri) | Rezervasyondaki müşteriler * | 5 |
| [`OTEL_REZERVASYON_EXTRAINDIRIM`](#otel_rezervasyon_extraindirim) | Rezervasyonun ek ücret ve indirimleri * | 2 |
| [`OTEL_GRUP_REZERVASYON`](#otel_grup_rezervasyon) | Grup rezervasyonları * | 15 |
| [`OTEL_ONLINE_RZV`](#otel_online_rzv) | İnternetten gelen rezervasyonlar * | 6 |
| [`OTEL_MUSTERI`](#otel_musteri) | Otel müşterileri * | 55 |
| [`OTEL_ODA`](#otel_oda) | Odalar * | 14 |
| [`OTEL_ODAUCRETHR`](#otel_odaucrethr) | Oda ücreti hareketleri * | 24 |
| [`OTEL_FOLIOHR`](#otel_foliohr) | Folyo hareketleri * | 21 |
| [`OTEL_FOLIO_FIS`](#otel_folio_fis) | Folyo fişleri * | 3 |
| [`OTEL_HARCAMA`](#otel_harcama) | Müşteri harcama fişleri * | 5 |
| [`OTEL_HARCAMAHR`](#otel_harcamahr) | Harcama fişinin satırları * | 3 |
| [`OTEL_ACENTA`](#otel_acenta) | Acentalar * | 39 |
| [`OTEL_ACENTA_KONTENJAN`](#otel_acenta_kontenjan) | Acenta kontenjanları * | 9 |
| [`OTEL_ACENTA_STOPSALE`](#otel_acenta_stopsale) | Acenta satış durdurmaları * | 7 |
| [`OTEL_AKSIYON`](#otel_aksiyon) | Aksiyon (özel dönem) tanımları * | 12 |
| [`OTEL_BLOKAJ`](#otel_blokaj) | Oda blokajları * | 11 |
| [`OTEL_BLOKAJHR`](#otel_blokajhr) | Oda blokajının satırları * | 14 |
| [`OTEL_BLOKAJ_ODA`](#otel_blokaj_oda) | Blokajdaki odalar * | 3 |
| [`OTEL_DONEM`](#otel_donem) | Fiyat dönemleri * | 17 |
| [`OTEL_DONEM_UCRET`](#otel_donem_ucret) | Dönem oda ücretleri * | 3 |
| [`OTEL_DONEM_PAN_FARK`](#otel_donem_pan_fark) | Dönem pansiyon farkları * | 5 |
| [`OTEL_DONEM_EXTRA_INDIRIM`](#otel_donem_extra_indirim) | Dönemin ek ücret ve indirimleri * | 2 |
| [`OTEL_EXTRA_INDIRIM`](#otel_extra_indirim) | Ek ücret ve indirim tanımları * | 5 |
| [`OTEL_TARIFE`](#otel_tarife) | Oda tarifeleri * | 15 |
| [`OTEL_TARIFE_MUSTERI`](#otel_tarife_musteri) | Tarifenin müşterileri * | 2 |
| [`OTEL_PANSIYON_KONSEPT`](#otel_pansiyon_konsept) | Pansiyon ve konsept tanımları * | 24 |
| [`OTEL_PANSIYON_KONSEPT_STOK`](#otel_pansiyon_konsept_stok) | Konsepte dahil stoklar * | 6 |
| [`OTEL_HESAP_DEPARTMAN`](#otel_hesap_departman) | Hesap departmanları * | 13 |
| [`OTEL_DOVIZ_HAREKET`](#otel_doviz_hareket) | Otel döviz bozma işlemleri * | 12 |
| [`OTEL_ENVANTER`](#otel_envanter) | Oda envanteri (minibar gibi) * | 8 |
| [`OTEL_ENVANTER_FIYAT`](#otel_envanter_fiyat) | Envanter fiyatları * | 8 |
| [`OTEL_ENVANTER_HAREKET`](#otel_envanter_hareket) | Envanter hareketleri * | 14 |
| [`OTEL_ETKINLIK`](#otel_etkinlik) | Etkinlikler * | 16 |
| [`OTEL_GOREVLER`](#otel_gorevler) | Görev tanımları * | 4 |
| [`OTEL_GOREVHR`](#otel_gorevhr) | Görev hareketleri * | 9 |
| [`OTEL_GOREV_ATAMA`](#otel_gorev_atama) | Personele görev atamaları * | 4 |
| [`OTEL_GOREV_SABLON`](#otel_gorev_sablon) | Görev şablonları * | 2 |
| [`OTEL_KAPIKILIT`](#otel_kapikilit) | Kapı kilit kayıtları * | 3 |
| [`OTEL_KAYIP_ESYA`](#otel_kayip_esya) | Kayıp eşya kayıtları * | 6 |
| [`OTEL_KIMBIL`](#otel_kimbil) | Kimlik bildirim fişleri * | 3 |
| [`OTEL_KIMBILHR`](#otel_kimbilhr) | Kimlik bildiriminin satırları * | 3 |
| [`OTEL_MESAJ`](#otel_mesaj) | Müşteri mesajları * | 8 |
| [`OTEL_PERSONEL`](#otel_personel) | Otel personeli * | 18 |
| [`OTEL_SALON`](#otel_salon) | Salonlar * | 15 |
| [`OTEL_SALONHR`](#otel_salonhr) | Salon kullanım hareketleri * | 7 |
| [`OTEL_SALON_BAKIM`](#otel_salon_bakim) | Salon bakım kayıtları * | 5 |
| [`OTEL_SALON_DUZEN`](#otel_salon_duzen) | Salon düzenleri * | 6 |
| [`OTEL_SALON_FIYAT`](#otel_salon_fiyat) | Salon fiyatları * | 8 |
| [`OTEL_SALON_ILETISIM`](#otel_salon_iletisim) | Salon iletişim bilgileri * | 3 |
| [`OTEL_SANTRAL`](#otel_santral) | Santral görüşme kayıtları * | 9 |
| [`OTEL_SERVIS`](#otel_servis) | Otel servis (transfer) kayıtları * | 10 |
| [`OTEL_SIKAYET`](#otel_sikayet) | Şikâyet kayıtları * | 13 |
| [`OTEL_UYANDIRMA`](#otel_uyandirma) | Uyandırma kayıtları * | 7 |
| [`OTEL_YEMEK_HIZMET`](#otel_yemek_hizmet) | Yemek hizmeti kayıtları * | 5 |
| [`OTEL_LOG`](#otel_log) | Otel işlem günlüğü * | 9 |

## OTEL_REZERVASYON

Rezervasyonlar *

> Bu tablo tek kaynakta görüldü; adı ve alanları kendi kurulumunuzda kontrol edin.

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `BLACENTAKODU` | bigint |  | Bağlı kaydın numarası (`OTEL_ACENTA.BLKODU`) |
| `KAYITTARIHI` | timestamp |  | Kayıt zamanı |
| `GIRISTARIHI` | timestamp |  | Giriş tarihi |
| `CIKISTARIHI` | timestamp |  | Çıkış tarihi |
| `YETISKIN` | smallint |  | Yetişkin |
| `UCRETLICOCUK` | smallint |  | Ücretli çocuk sayısı |
| `COCUK1` | smallint |  | Çocuk 1 |
| `COCUK2` | smallint |  | Çocuk 2 |
| `ODATIPI` | varchar | 100 | Oda tipi |
| `PANSIYON` | smallint |  | Pansiyon |
| `BLTARIFEKODU` | bigint |  | Bağlı kaydın numarası (`OTEL_TARIFE.BLKODU`) |
| `GECELIKUCRET` | double precision |  | Gecelik ücret |
| `DOVIZ_BIRIMI` | varchar | 6 | Döviz birimi |
| `KAYDEDEN` | varchar | 20 | Kaydı açan kullanıcı |
| `DEGISTIREN` | varchar | 20 | Son değiştiren kullanıcı |
| `NOT1` | varchar | 150 | Not 1 |
| `NOT2` | varchar | 150 | Not 2 |
| `DURUMU` | smallint |  | Durum |
| `SILINDI` | smallint |  | Silindi mi? Raporda `SILINDI = 0` süzün |
| `DEGISTIRME_TARIHI` | timestamp |  | Son değişiklik zamanı |
| `OZELKODU1` | varchar | 30 | Özel kod 1 |
| `OZELKODU2` | varchar | 30 | Özel kod 2 |
| `OZELKODU3` | varchar | 30 | Özel kod 3 |
| `YATAK_TIPI` | varchar | 25 | Yatak tipi |
| `ARIZA` | smallint |  | Arıza |
| `RENK` | integer |  | Renk |
| `KOMISYON_ODA` | double precision |  | Oda komisyonu |
| `SUBE_KODU` | varchar | 30 | Şube kodu |
| `BLBLOKAJKODU` | bigint |  | Bağlı kaydın numarası (`OTEL_BLOKAJ.BLKODU`) |
| `COCUK3` | smallint |  | Çocuk 3 |
| `MUSTERI_TURU` | varchar | 25 | Müşteri türü |
| `PERSONEL` | smallint |  | Personel |
| `ODASAYISI` | smallint |  | Oda sayısı |
| `BLODAKODU` | bigint |  | Bağlı kaydın numarası (`OTEL_ODA.BLKODU`) |
| `KALAN_KISI` | integer |  | Kalan kişi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLACENTAKODU` | [`OTEL_ACENTA`](#otel_acenta) | BLKODU ile eşleşir |
| `BLTARIFEKODU` | [`OTEL_TARIFE`](#otel_tarife) | BLKODU ile eşleşir |
| `BLBLOKAJKODU` | [`OTEL_BLOKAJ`](#otel_blokaj) | BLKODU ile eşleşir |
| `BLODAKODU` | [`OTEL_ODA`](#otel_oda) | BLKODU ile eşleşir |

## OTEL_REZERVASYON_ODA

Rezervasyonun odaları *

> Bu tablo tek kaynakta görüldü; adı ve alanları kendi kurulumunuzda kontrol edin.

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `BLREZERVASYONKODU` | bigint |  | Bağlı kaydın numarası (`OTEL_REZERVASYON.BLKODU`) |
| `BLODAKODU` | bigint |  | Bağlı kaydın numarası (`OTEL_ODA.BLKODU`) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLREZERVASYONKODU` | [`OTEL_REZERVASYON`](#otel_rezervasyon) | BLKODU ile eşleşir |
| `BLODAKODU` | [`OTEL_ODA`](#otel_oda) | BLKODU ile eşleşir |

## OTEL_REZERVASYON_MUSTERI

Rezervasyondaki müşteriler *

> Bu tablo tek kaynakta görüldü; adı ve alanları kendi kurulumunuzda kontrol edin.

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `BLREZERVASYONKODU` | bigint |  | Bağlı kaydın numarası (`OTEL_REZERVASYON.BLKODU`) |
| `BLODAKODU` | bigint |  | Bağlı kaydın numarası (`OTEL_ODA.BLKODU`) |
| `GIRISTARIHI` | timestamp |  | Giriş tarihi |
| `CIKISTARIHI` | timestamp |  | Çıkış tarihi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLREZERVASYONKODU` | [`OTEL_REZERVASYON`](#otel_rezervasyon) | BLKODU ile eşleşir |
| `BLODAKODU` | [`OTEL_ODA`](#otel_oda) | BLKODU ile eşleşir |

## OTEL_REZERVASYON_EXTRAINDIRIM

Rezervasyonun ek ücret ve indirimleri *

> Bu tablo tek kaynakta görüldü; adı ve alanları kendi kurulumunuzda kontrol edin.

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `BLREZERVASYONKODU` | bigint |  | Bağlı kaydın numarası (`OTEL_REZERVASYON.BLKODU`) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLREZERVASYONKODU` | [`OTEL_REZERVASYON`](#otel_rezervasyon) | BLKODU ile eşleşir |

## OTEL_GRUP_REZERVASYON

Grup rezervasyonları *

> Bu tablo tek kaynakta görüldü; adı ve alanları kendi kurulumunuzda kontrol edin.

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `BLACENTAKODU` | bigint |  | Bağlı kaydın numarası (`OTEL_ACENTA.BLKODU`) |
| `GIRISTARIHI` | timestamp |  | Giriş tarihi |
| `CIKISTARIHI` | timestamp |  | Çıkış tarihi |
| `BLTARIFEKODU` | bigint |  | Bağlı kaydın numarası (`OTEL_TARIFE.BLKODU`) |
| `KAYITTARIHI` | timestamp |  | Kayıt zamanı |
| `NOTLAR` | varchar | 1000 | Notlar |
| `KAYDEDEN` | varchar | 20 | Kaydı açan kullanıcı |
| `DEGISTIREN` | varchar | 20 | Son değiştiren kullanıcı |
| `DEGISTIRME_TARIHI` | timestamp |  | Son değişiklik zamanı |
| `SUBE_KODU` | varchar | 30 | Şube kodu |
| `OZELKODU1` | varchar | 30 | Özel kod 1 |
| `OZELKODU2` | varchar | 30 | Özel kod 2 |
| `OZELKODU3` | varchar | 30 | Özel kod 3 |
| `RENK` | integer |  | Renk |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLACENTAKODU` | [`OTEL_ACENTA`](#otel_acenta) | BLKODU ile eşleşir |
| `BLTARIFEKODU` | [`OTEL_TARIFE`](#otel_tarife) | BLKODU ile eşleşir |

## OTEL_ONLINE_RZV

İnternetten gelen rezervasyonlar *

> Bu tablo tek kaynakta görüldü; adı ve alanları kendi kurulumunuzda kontrol edin.

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `BLREZERVASYONKODU` | bigint |  | Bağlı kaydın numarası (`OTEL_REZERVASYON.BLKODU`) |
| `GIRISTARIHI` | timestamp |  | Giriş tarihi |
| `CIKISTARIHI` | timestamp |  | Çıkış tarihi |
| `ODA_TIPI` | varchar | 1000 | Oda tipi |
| `SUBE_KODU` | varchar | 30 | Şube kodu |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLREZERVASYONKODU` | [`OTEL_REZERVASYON`](#otel_rezervasyon) | BLKODU ile eşleşir |

## OTEL_MUSTERI

Otel müşterileri *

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
| `VERGI_DAIRESI` | varchar | 250 | Vergi dairesi |
| `VERGI_NO` | varchar | 20 | Vergi numarası |
| `TEL1` | varchar | 20 | Telefon 1 |
| `TEL2` | varchar | 20 | Telefon 2 |
| `CEPTEL` | varchar | 20 | Cep telefonu |
| `CEPTEL2` | varchar | 20 | Cep telefonu 2 |
| `ADRESI` | varchar | 250 | Adres |
| `OZELKOD1` | varchar | 20 | Özel kod 1 |
| `OZELKOD2` | varchar | 20 | Özel kod 2 |
| `OZELKOD3` | varchar | 20 | Özel kod 3 |
| `ACIKLAMA1` | varchar | 100 | Açıklama 1 |
| `ACIKLAMA2` | varchar | 100 | Açıklama 2 |
| `MESLEGI` | varchar | 20 | Meslek |
| `IL` | varchar | 15 | İl |
| `ILCE` | varchar | 15 | İlçe |
| `SERINO` | varchar | 10 | Seri numarası |
| `UYRUGU` | varchar | 20 | Uyruk |
| `CINSIYET` | smallint |  | Cinsiyet |
| `KAYDEDEN` | varchar | 20 | Kaydı açan kullanıcı |
| `DEGISTIREN` | varchar | 20 | Son değiştiren kullanıcı |
| `DEGISTIRME_TARIHI` | timestamp |  | Son değişiklik zamanı |
| `KARTTIPI` | smallint |  | Kart tipi |
| `EMAIL` | varchar | 60 | E-posta |
| `KARALISTE` | smallint |  | Kara listede mi? |
| `KARALISTEACIKLAMA` | varchar | 150 | Kara liste açıklaması |
| `BLCRKODU` | bigint |  | Bağlı kaydın numarası (`CARI.BLKODU`) |
| `KAYITTARIHI` | timestamp |  | Kayıt zamanı |
| `MUHKODU_ALIS` | varchar | 30 | Alış muhasebe hesap kodu |
| `MUHKODU_SATIS` | varchar | 30 | Satış muhasebe hesap kodu |
| `ADRES_IL` | varchar | 15 | Adres ili |
| `ADRES_ILCE` | varchar | 15 | Adres ilçesi |
| `SUBE_KODU` | varchar | 30 | Şube kodu |
| `MUSTERI_TURU` | varchar | 25 | Müşteri türü |
| `GRUBU` | varchar | 35 | Ana grup |
| `ADI_SOYADI` | varchar |  | Ad ve soyad |
| `DOVIZ_KULLAN` | smallint |  | Döviz kullanılıyor mu? |
| `DOVIZ_BIRIMI` | varchar | 6 | Döviz birimi |
| `EFATURA_KULLAN` | smallint |  | e-Fatura kullanılıyor mu? |
| `EFATURA_SENARYO` | smallint |  | e-Fatura senaryosu (1 temel, 2 ticari) |
| `EFATURA_ADR_CADDE` | varchar | 30 | e-Fatura adresi, cadde |
| `EFATURA_ADR_KOY` | varchar | 30 | e-Fatura adresi, köy |
| `EFATURA_ADR_BINAADI` | varchar | 30 | e-Fatura adresi, bina adı |
| `EFATURA_ADR_DISNO` | varchar | 10 | e-Fatura adresi, dış kapı numarası |
| `EFATURA_ADR_ICNO` | varchar | 10 | e-Fatura adresi, iç kapı numarası |
| `EFATURA_ADR_PKODU` | varchar | 10 | e-Fatura adresi, posta kodu |
| `EFATURA_ADR_MAHALLE` | varchar | 30 | e-Fatura adresi, mahalle |
| `EFATURA_ADR_BLOKADI` | varchar | 30 | e-Fatura adresi, blok adı |
| `EFATURA_GONDTIPI` | smallint |  | e-Fatura gönderim tipi |
| `EFATURA_HESAP` | smallint |  | e-Fatura hesabı |
| `EFATURA_POSTA_KUTUSU` | varchar | 100 | e-Fatura posta kutusu etiketi |
| `AKTIF` | smallint |  | Aktif mi? (1 aktif, 0 pasif) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLCRKODU` | [`CARI`](04-cari.md#cari) | BLKODU ile eşleşir |

## OTEL_ODA

Odalar *

> Bu tablo tek kaynakta görüldü; adı ve alanları kendi kurulumunuzda kontrol edin.

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `ODAADI` | varchar | 25 | Oda adı |
| `ODATIPI` | varchar | 100 | Oda tipi |
| `MANZARA` | varchar | 25 | Manzara |
| `BLOK` | varchar | 25 | Blok |
| `DAHILI_TEL` | varchar | 15 | Dahili telefon |
| `ACIKLAMA` | varchar | 250 | Açıklama |
| `TEMIZLIKDURUM` | smallint |  | Temizlik durumu |
| `KISISAYISI` | smallint |  | Kişi sayısı |
| `YATAKTIPI` | varchar | 25 | Yatak tipi |
| `KAT` | smallint |  | Kat |
| `SUBE_KODU` | varchar | 30 | Şube kodu |
| `RENK` | integer |  | Renk |
| `AKTIF` | smallint |  | Aktif mi? (1 aktif, 0 pasif) |

## OTEL_ODAUCRETHR

Oda ücreti hareketleri *

> Bu tablo tek kaynakta görüldü; adı ve alanları kendi kurulumunuzda kontrol edin.

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `BLREZERVASYONKODU` | bigint |  | Bağlı kaydın numarası (`OTEL_REZERVASYON.BLKODU`) |
| `TARIH` | timestamp |  | Tarih |
| `NET_TUTAR` | double precision |  | Net tutar |
| `DOVIZ_BIRIMI` | varchar | 6 | Döviz birimi |
| `ACIKLAMA` | varchar | 500 | Açıklama |
| `ISLENDI` | smallint |  | İşlendi mi? |
| `KAYDEDEN` | varchar | 20 | Kaydı açan kullanıcı |
| `KAYIT_TARIHI` | timestamp |  | Kayıt zamanı |
| `DEGISTIREN` | varchar | 20 | Son değiştiren kullanıcı |
| `DEGISTIRME_TARIHI` | timestamp |  | Son değişiklik zamanı |
| `KDV_ORANI` | double precision |  | KDV oranı |
| `PANSIYON_FARK` | double precision |  | Pansiyon farkı |
| `ODATIPI` | varchar | 100 | Oda tipi |
| `BLODAKODU` | bigint |  | Bağlı kaydın numarası (`OTEL_ODA.BLKODU`) |
| `PANSIYON` | smallint |  | Pansiyon |
| `YETISKIN` | smallint |  | Yetişkin |
| `COCUK1` | smallint |  | Çocuk 1 |
| `COCUK2` | smallint |  | Çocuk 2 |
| `COCUK3` | smallint |  | Çocuk 3 |
| `UCRETLICOCUK` | smallint |  | Ücretli çocuk sayısı |
| `ISKONTO` | double precision |  | İskonto |
| `ISKONTO_TUTAR` | double precision |  | İskonto tutarı |
| `DOVIZ_TUTAR` | double precision |  | Döviz tutarı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLREZERVASYONKODU` | [`OTEL_REZERVASYON`](#otel_rezervasyon) | BLKODU ile eşleşir |
| `BLODAKODU` | [`OTEL_ODA`](#otel_oda) | BLKODU ile eşleşir |

## OTEL_FOLIOHR

Folyo hareketleri *

> Bu tablo tek kaynakta görüldü; adı ve alanları kendi kurulumunuzda kontrol edin.

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `BLREZERVASYONKODU` | bigint |  | Bağlı kaydın numarası (`OTEL_REZERVASYON.BLKODU`) |
| `HESAPKODU` | integer |  | Hesap kodu |
| `KAYDEDEN` | varchar | 20 | Kaydı açan kullanıcı |
| `BORC` | double precision |  | Borç |
| `BORC2` | double precision |  | Borç 2 |
| `ALACAK` | double precision |  | Alacak |
| `ALACAK2` | double precision |  | Alacak 2 |
| `DOVIZ_BIRIMI` | varchar | 6 | Döviz birimi |
| `KUR` | double precision |  | Kur |
| `KAYITTARIHI` | timestamp |  | Kayıt zamanı |
| `ACIKLAMA` | varchar | 500 | Açıklama |
| `KDV_ORANI` | double precision |  | KDV oranı |
| `BLFTKODU` | bigint |  | Bağlı kaydın numarası (`FATURA.BLKODU`) |
| `SUBE_KODU` | varchar | 30 | Şube kodu |
| `BLCHKODU` | bigint |  | Bağlı kaydın numarası (`CARIHR.BLKODU`) |
| `SILINDI` | smallint |  | Silindi mi? Raporda `SILINDI = 0` süzün |
| `DEGISTIREN` | varchar | 20 | Son değiştiren kullanıcı |
| `DEGISTIRME_TARIHI` | timestamp |  | Son değişiklik zamanı |
| `ENTEGRASYON_KODU` | bigint |  | Aktarım kodu |
| `ENTEGRASYON_ADI` | varchar | 30 | Aktarım adı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLREZERVASYONKODU` | [`OTEL_REZERVASYON`](#otel_rezervasyon) | BLKODU ile eşleşir |
| `BLFTKODU` | [`FATURA`](06-fatura.md#fatura) | BLKODU ile eşleşir |
| `BLCHKODU` | [`CARIHR`](04-cari.md#carihr) | BLKODU ile eşleşir |

## OTEL_FOLIO_FIS

Folyo fişleri *

> Bu tablo tek kaynakta görüldü; adı ve alanları kendi kurulumunuzda kontrol edin.

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `BLREZERVASYONKODU` | bigint |  | Bağlı kaydın numarası (`OTEL_REZERVASYON.BLKODU`) |
| `KODU` | integer |  | Kod |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLREZERVASYONKODU` | [`OTEL_REZERVASYON`](#otel_rezervasyon) | BLKODU ile eşleşir |

## OTEL_HARCAMA

Müşteri harcama fişleri *

> Bu tablo tek kaynakta görüldü; adı ve alanları kendi kurulumunuzda kontrol edin.

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `TANIM` | varchar | 30 | Tanım |
| `TUTAR` | double precision |  | Tutar |
| `SUBE_KODU` | varchar | 30 | Şube kodu |
| `AKTIF` | smallint |  | Aktif mi? (1 aktif, 0 pasif) |

## OTEL_HARCAMAHR

Harcama fişinin satırları *

> Bu tablo tek kaynakta görüldü; adı ve alanları kendi kurulumunuzda kontrol edin.

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `BLREZERVASYONKODU` | bigint |  | Bağlı kaydın numarası (`OTEL_REZERVASYON.BLKODU`) |
| `TARIH` | timestamp |  | Tarih |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLREZERVASYONKODU` | [`OTEL_REZERVASYON`](#otel_rezervasyon) | BLKODU ile eşleşir |

## OTEL_ACENTA

Acentalar *

> Bu tablo tek kaynakta görüldü; adı ve alanları kendi kurulumunuzda kontrol edin.

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `BLCRKODU` | bigint |  | Bağlı kaydın numarası (`CARI.BLKODU`) |
| `ADI` | varchar | 50 | Ad |
| `SOYADI` | varchar | 50 | Soyad |
| `TICARI_UNVANI` | varchar | 250 | Ticari unvan |
| `VERGI_DAIRESI` | varchar | 250 | Vergi dairesi |
| `VERGI_NO` | varchar | 20 | Vergi numarası |
| `TEL1` | varchar | 20 | Telefon 1 |
| `TEL2` | varchar | 20 | Telefon 2 |
| `CEP_TEL` | varchar | 20 | Cep telefonu |
| `FAKS` | varchar | 20 | Faks |
| `E_MAIL` | varchar | 60 | E-posta |
| `ADRESI_1` | varchar | 250 | Adres 1 |
| `ILI_1` | varchar | 25 | İl 1 |
| `ILCESI_1` | varchar | 25 | İlçe 1 |
| `NOT_1` | varchar | 60 | Not 1 |
| `NOT_2` | varchar | 60 | Not 2 |
| `NOT_3` | varchar | 60 | Not 3 |
| `KAYDEDEN` | varchar | 20 | Kaydı açan kullanıcı |
| `DEGISTIREN` | varchar | 20 | Son değiştiren kullanıcı |
| `DEGISTIRME_TARIHI` | timestamp |  | Son değişiklik zamanı |
| `SUBE_KODU` | varchar | 30 | Şube kodu |
| `KARALISTE` | smallint |  | Kara listede mi? |
| `KARALISTEACIKLAMA` | varchar | 150 | Kara liste açıklaması |
| `ULKESI_1` | varchar | 25 | Ülke 1 |
| `EFATURA_KULLAN` | smallint |  | e-Fatura kullanılıyor mu? |
| `EFATURA_SENARYO` | smallint |  | e-Fatura senaryosu (1 temel, 2 ticari) |
| `EFATURA_ADR_CADDE` | varchar | 30 | e-Fatura adresi, cadde |
| `EFATURA_ADR_KOY` | varchar | 30 | e-Fatura adresi, köy |
| `EFATURA_ADR_BINAADI` | varchar | 30 | e-Fatura adresi, bina adı |
| `EFATURA_ADR_DISNO` | varchar | 10 | e-Fatura adresi, dış kapı numarası |
| `EFATURA_ADR_ICNO` | varchar | 10 | e-Fatura adresi, iç kapı numarası |
| `EFATURA_ADR_PKODU` | varchar | 10 | e-Fatura adresi, posta kodu |
| `EFATURA_ADR_MAHALLE` | varchar | 30 | e-Fatura adresi, mahalle |
| `EFATURA_ADR_BLOKADI` | varchar | 30 | e-Fatura adresi, blok adı |
| `EFATURA_GONDTIPI` | smallint |  | e-Fatura gönderim tipi |
| `EFATURA_HESAP` | smallint |  | e-Fatura hesabı |
| `EFATURA_POSTA_KUTUSU` | varchar | 100 | e-Fatura posta kutusu etiketi |
| `RENK_REZERVASYON` | integer |  | Rezervasyon rengi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLCRKODU` | [`CARI`](04-cari.md#cari) | BLKODU ile eşleşir |

## OTEL_ACENTA_KONTENJAN

Acenta kontenjanları *

> Bu tablo tek kaynakta görüldü; adı ve alanları kendi kurulumunuzda kontrol edin.

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `BLACENTAKODU` | bigint |  | Bağlı kaydın numarası (`OTEL_ACENTA.BLKODU`) |
| `BASLANGIC_TARIHI` | timestamp |  | Başlangıç tarihi |
| `BITIS_TARIHI` | timestamp |  | Bitiş tarihi |
| `ODATIPI` | varchar | 100 | Oda tipi |
| `KONTENJAN` | integer |  | Kontenjan |
| `OZELKODU1` | varchar | 30 | Özel kod 1 |
| `OZELKODU2` | varchar | 30 | Özel kod 2 |
| `OZELKODU3` | varchar | 30 | Özel kod 3 |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLACENTAKODU` | [`OTEL_ACENTA`](#otel_acenta) | BLKODU ile eşleşir |

## OTEL_ACENTA_STOPSALE

Acenta satış durdurmaları *

> Bu tablo tek kaynakta görüldü; adı ve alanları kendi kurulumunuzda kontrol edin.

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `BLACENTAKODU` | bigint |  | Bağlı kaydın numarası (`OTEL_ACENTA.BLKODU`) |
| `BASLANGIC_TARIHI` | timestamp |  | Başlangıç tarihi |
| `BITIS_TARIHI` | timestamp |  | Bitiş tarihi |
| `ODATIPI` | varchar | 100 | Oda tipi |
| `AKTIF` | smallint |  | Aktif mi? (1 aktif, 0 pasif) |
| `ACIKLAMA1` | varchar | 250 | Açıklama 1 |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLACENTAKODU` | [`OTEL_ACENTA`](#otel_acenta) | BLKODU ile eşleşir |

## OTEL_AKSIYON

Aksiyon (özel dönem) tanımları *

> Bu tablo tek kaynakta görüldü; adı ve alanları kendi kurulumunuzda kontrol edin.

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `BLACENTAKODU` | integer |  | Bağlı kaydın numarası (`OTEL_ACENTA.BLKODU`) |
| `TANIM` | varchar | 50 | Tanım |
| `ONCELIK` | integer |  | Öncelik |
| `BASLANGIC` | timestamp |  | Başlangıç |
| `BITIS` | timestamp |  | Bitiş |
| `IND_TUTAR` | integer |  | İndirimli tutar |
| `KAYDEDEN` | varchar | 20 | Kaydı açan kullanıcı |
| `KAYIT_TARIHI` | timestamp |  | Kayıt zamanı |
| `DEGISTIREN` | varchar | 20 | Son değiştiren kullanıcı |
| `DEGISTIRME_TARIHI` | timestamp |  | Son değişiklik zamanı |
| `SUBE_KODU` | varchar | 20 | Şube kodu |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLACENTAKODU` | [`OTEL_ACENTA`](#otel_acenta) | BLKODU ile eşleşir |

## OTEL_BLOKAJ

Oda blokajları *

> Bu tablo tek kaynakta görüldü; adı ve alanları kendi kurulumunuzda kontrol edin.

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `TURU` | smallint |  | Tür |
| `DURUMU` | smallint |  | Durum |
| `GIRIS_TARIHI` | timestamp |  | Giriş tarihi |
| `CIKIS_TARIHI` | timestamp |  | Çıkış tarihi |
| `ACIKLAMA` | varchar | 250 | Açıklama |
| `KAYDEDEN` | varchar | 20 | Kaydı açan kullanıcı |
| `KAYIT_TARIHI` | timestamp |  | Kayıt zamanı |
| `DEGISTIREN` | varchar | 20 | Son değiştiren kullanıcı |
| `DEGISTIRME_TARIHI` | timestamp |  | Son değişiklik zamanı |
| `SUBE_KODU` | varchar | 30 | Şube kodu |

## OTEL_BLOKAJHR

Oda blokajının satırları *

> Bu tablo tek kaynakta görüldü; adı ve alanları kendi kurulumunuzda kontrol edin.

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `BLBLOKAJKODU` | bigint |  | Bağlı kaydın numarası (`OTEL_BLOKAJ.BLKODU`) |
| `TURU` | smallint |  | Tür |
| `GIRIS_TARIHI` | timestamp |  | Giriş tarihi |
| `CIKIS_TARIHI` | timestamp |  | Çıkış tarihi |
| `BLODAKODU` | bigint |  | Bağlı kaydın numarası (`OTEL_ODA.BLKODU`) |
| `ODASAYISI` | smallint |  | Oda sayısı |
| `ODATIPI` | varchar | 100 | Oda tipi |
| `YATAKTIPI` | varchar | 25 | Yatak tipi |
| `KISISAYISI` | smallint |  | Kişi sayısı |
| `BLOK` | varchar | 25 | Blok |
| `KAT` | smallint |  | Kat |
| `MANZARA` | varchar | 25 | Manzara |
| `ACIKLAMA` | varchar | 250 | Açıklama |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLBLOKAJKODU` | [`OTEL_BLOKAJ`](#otel_blokaj) | BLKODU ile eşleşir |
| `BLODAKODU` | [`OTEL_ODA`](#otel_oda) | BLKODU ile eşleşir |

## OTEL_BLOKAJ_ODA

Blokajdaki odalar *

> Bu tablo tek kaynakta görüldü; adı ve alanları kendi kurulumunuzda kontrol edin.

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `BLBLOKAJKODU` | bigint |  | Bağlı kaydın numarası (`OTEL_BLOKAJ.BLKODU`) |
| `BLODAKODU` | bigint |  | Bağlı kaydın numarası (`OTEL_ODA.BLKODU`) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLBLOKAJKODU` | [`OTEL_BLOKAJ`](#otel_blokaj) | BLKODU ile eşleşir |
| `BLODAKODU` | [`OTEL_ODA`](#otel_oda) | BLKODU ile eşleşir |

## OTEL_DONEM

Fiyat dönemleri *

> Bu tablo tek kaynakta görüldü; adı ve alanları kendi kurulumunuzda kontrol edin.

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `BLTARIFEKODU` | bigint |  | Bağlı kaydın numarası (`OTEL_TARIFE.BLKODU`) |
| `TANIMI` | varchar | 50 | Tanım |
| `BASLANGIC` | timestamp |  | Başlangıç |
| `BITIS` | timestamp |  | Bitiş |
| `ODATIPI` | varchar | 100 | Oda tipi |
| `GECELIKUCRET` | double precision |  | Gecelik ücret |
| `COCUK_1` | double precision |  | Çocuk 1 |
| `COCUK_2` | double precision |  | Çocuk 2 |
| `COCUK_3` | double precision |  | Çocuk 3 |
| `MIN_GUN` | smallint |  | En az gün |
| `MAX_GUN` | smallint |  | En çok gün |
| `MIN_GELIS` | smallint |  | En az geliş |
| `MAX_GELIS` | smallint |  | En çok geliş |
| `MIN_KISI` | smallint |  | En az kişi |
| `MAX_KISI` | smallint |  | En çok kişi |
| `KDV_ORANI` | double precision |  | KDV oranı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLTARIFEKODU` | [`OTEL_TARIFE`](#otel_tarife) | BLKODU ile eşleşir |

## OTEL_DONEM_UCRET

Dönem oda ücretleri *

> Bu tablo tek kaynakta görüldü; adı ve alanları kendi kurulumunuzda kontrol edin.

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `KISI` | integer |  | Kişi |
| `UCRET` | double precision |  | Ücret |

## OTEL_DONEM_PAN_FARK

Dönem pansiyon farkları *

> Bu tablo tek kaynakta görüldü; adı ve alanları kendi kurulumunuzda kontrol edin.

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `YETISKIN` | double precision |  | Yetişkin |
| `COCUK1` | double precision |  | Çocuk 1 |
| `COCUK2` | double precision |  | Çocuk 2 |
| `COCUK3` | double precision |  | Çocuk 3 |

## OTEL_DONEM_EXTRA_INDIRIM

Dönemin ek ücret ve indirimleri *

> Bu tablo tek kaynakta görüldü; adı ve alanları kendi kurulumunuzda kontrol edin.

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `DEGER` | double precision |  | Değer |

## OTEL_EXTRA_INDIRIM

Ek ücret ve indirim tanımları *

> Bu tablo tek kaynakta görüldü; adı ve alanları kendi kurulumunuzda kontrol edin.

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `TANIMI` | varchar | 50 | Tanım |
| `TUTAR_YUZDE` | smallint |  | Tutar yüzdesi |
| `KISI_ODA` | smallint |  | Odadaki kişi sayısı |
| `SUBE_KODU` | varchar | 30 | Şube kodu |

## OTEL_TARIFE

Oda tarifeleri *

> Bu tablo tek kaynakta görüldü; adı ve alanları kendi kurulumunuzda kontrol edin.

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `TANIMI` | varchar | 50 | Tanım |
| `DOVIZ_BIRIMI` | varchar | 6 | Döviz birimi |
| `AKTIF` | smallint |  | Aktif mi? (1 aktif, 0 pasif) |
| `BLACENTAKODU` | bigint |  | Bağlı kaydın numarası (`OTEL_ACENTA.BLKODU`) |
| `BASLANGIC` | timestamp |  | Başlangıç |
| `BITIS` | timestamp |  | Bitiş |
| `KONTENJAN` | integer |  | Kontenjan |
| `COCUK1` | varchar | 20 | Çocuk 1 |
| `COCUK2` | varchar | 20 | Çocuk 2 |
| `ACENTA_YETKILI` | varchar | 101 | Acenta yetkilisi |
| `SUBE_KODU` | varchar | 30 | Şube kodu |
| `COCUK_1` | integer |  | Çocuk 1 |
| `COCUK_2` | integer |  | Çocuk 2 |
| `COCUK_3` | integer |  | Çocuk 3 |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLACENTAKODU` | [`OTEL_ACENTA`](#otel_acenta) | BLKODU ile eşleşir |

## OTEL_TARIFE_MUSTERI

Tarifenin müşterileri *

> Bu tablo tek kaynakta görüldü; adı ve alanları kendi kurulumunuzda kontrol edin.

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `BLTARIFEKODU` | bigint |  | Bağlı kaydın numarası (`OTEL_TARIFE.BLKODU`) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLTARIFEKODU` | [`OTEL_TARIFE`](#otel_tarife) | BLKODU ile eşleşir |

## OTEL_PANSIYON_KONSEPT

Pansiyon ve konsept tanımları *

> Bu tablo tek kaynakta görüldü; adı ve alanları kendi kurulumunuzda kontrol edin.

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `BLREZERVASYONKODU` | bigint |  | Bağlı kaydın numarası (`OTEL_REZERVASYON.BLKODU`) |
| `PANSIYON` | smallint |  | Pansiyon |
| `TANIM` | varchar | 20 | Tanım |
| `ACIKLAMA` | varchar | 500 | Açıklama |
| `BASLANGIC_TARIHI` | timestamp |  | Başlangıç tarihi |
| `BITIS_TARIHI` | timestamp |  | Bitiş tarihi |
| `BASLANGIC_SAATI` | timestamp |  | Başlangıç saati |
| `BITIS_SAATI` | timestamp |  | Bitiş saati |
| `YUZDE_TUTAR` | smallint |  | Yüzde veya tutar |
| `DEGER` | double precision |  | Değer |
| `PAZARTESI` | smallint |  | Pazartesi geçerli mi? |
| `SALI` | smallint |  | Salı geçerli mi? |
| `CARSAMBA` | smallint |  | Çarşamba geçerli mi? |
| `PERSEMBE` | smallint |  | Perşembe geçerli mi? |
| `CUMA` | smallint |  | Cuma geçerli mi? |
| `CUMARTESI` | smallint |  | Cumartesi geçerli mi? |
| `PAZAR` | smallint |  | Pazar geçerli mi? |
| `AKTIF` | smallint |  | Aktif mi? (1 aktif, 0 pasif) |
| `KAYDEDEN` | varchar | 20 | Kaydı açan kullanıcı |
| `KAYITTARIHI` | timestamp |  | Kayıt zamanı |
| `DEGISTIREN` | varchar | 20 | Son değiştiren kullanıcı |
| `DEGISTIRME_TARIHI` | timestamp |  | Son değişiklik zamanı |
| `SUBE_KODU` | varchar | 30 | Şube kodu |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLREZERVASYONKODU` | [`OTEL_REZERVASYON`](#otel_rezervasyon) | BLKODU ile eşleşir |

## OTEL_PANSIYON_KONSEPT_STOK

Konsepte dahil stoklar *

> Bu tablo tek kaynakta görüldü; adı ve alanları kendi kurulumunuzda kontrol edin.

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `STOK_TIPI` | integer |  | Stok tipi |
| `GRUBU` | varchar | 35 | Ana grup |
| `ARA_GRUBU` | varchar | 35 | Ara grup |
| `ALT_GRUBU` | varchar | 35 | Alt grup |
| `AKTIF` | smallint |  | Aktif mi? (1 aktif, 0 pasif) |

## OTEL_HESAP_DEPARTMAN

Hesap departmanları *

> Bu tablo tek kaynakta görüldü; adı ve alanları kendi kurulumunuzda kontrol edin.

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `KODU` | double precision |  | Kod |
| `TANIMI` | varchar | 50 | Tanım |
| `GELIR_ODEME` | smallint |  | Gelir ödemesi |
| `KDVORANI` | double precision |  | KDV oranı |
| `SUBE_KODU` | varchar | 30 | Şube kodu |
| `KASA_ADI` | varchar | 20 | Kasa adı |
| `BANKA_ADI` | varchar | 70 | Banka adı |
| `BLBNHSKODU` | bigint |  | Bağlı kaydın numarası (`BANKA_HESAP.BLKODU`) |
| `POS_DETAY` | varchar | 25 | POS ayrıntısı |
| `KUR_TURU` | smallint |  | Kur türü |
| `AKTIF` | smallint |  | Aktif mi? (1 aktif, 0 pasif) |
| `KONAKLAMA_VERGISI` | smallint |  | Konaklama vergisi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLBNHSKODU` | [`BANKA_HESAP`](10-kasa-banka.md#banka_hesap) | BLKODU ile eşleşir |

## OTEL_DOVIZ_HAREKET

Otel döviz bozma işlemleri *

> Bu tablo tek kaynakta görüldü; adı ve alanları kendi kurulumunuzda kontrol edin.

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `DOVIZ_BIRIMI` | varchar | 4 | Döviz birimi |
| `ALIS_FIYATI` | double precision |  | Alış fiyatı |
| `SATIS_FIYATI` | double precision |  | Satış fiyatı |
| `TARIHI` | timestamp |  | Tarih |
| `OZEL_KODU` | varchar | 20 | Özel kod |
| `ACIKLAMA` | varchar | 60 | Açıklama |
| `KAYDEDEN` | varchar | 20 | Kaydı açan kullanıcı |
| `DEGISTIREN` | varchar | 20 | Son değiştiren kullanıcı |
| `DEGISTIRME_TARIHI` | timestamp |  | Son değişiklik zamanı |
| `SUBE_KODU` | varchar | 30 | Şube kodu |
| `KAYIT_TARIHI` | timestamp |  | Kayıt zamanı |

## OTEL_ENVANTER

Oda envanteri (minibar gibi) *

> Bu tablo tek kaynakta görüldü; adı ve alanları kendi kurulumunuzda kontrol edin.

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `KAYIT_TARIHI` | timestamp |  | Kayıt zamanı |
| `DEGISTIRME_TARIHI` | timestamp |  | Son değişiklik zamanı |
| `AKTIF` | smallint |  | Aktif mi? (1 aktif, 0 pasif) |
| `ACIKLAMA` | varchar | 500 | Açıklama |
| `KAYDEDEN` | varchar | 20 | Kaydı açan kullanıcı |
| `DEGISTIREN` | varchar | 20 | Son değiştiren kullanıcı |
| `SUBE_KODU` | varchar | 30 | Şube kodu |

## OTEL_ENVANTER_FIYAT

Envanter fiyatları *

> Bu tablo tek kaynakta görüldü; adı ve alanları kendi kurulumunuzda kontrol edin.

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `BLENVANTERKODU` | bigint |  | Bağlı kaydın numarası (`OTEL_ENVANTER.BLKODU`) |
| `BASLANGIC_TARIHI` | timestamp |  | Başlangıç tarihi |
| `BITIS_TARIHI` | timestamp |  | Bitiş tarihi |
| `FIYATI` | double precision |  | Fiyat |
| `SAATLIK_CALISTIR` | smallint |  | Saatlik çalıştırılsın mı? |
| `AKTIF` | smallint |  | Aktif mi? (1 aktif, 0 pasif) |
| `ACIKLAMA` | varchar | 500 | Açıklama |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLENVANTERKODU` | [`OTEL_ENVANTER`](#otel_envanter) | BLKODU ile eşleşir |

## OTEL_ENVANTER_HAREKET

Envanter hareketleri *

> Bu tablo tek kaynakta görüldü; adı ve alanları kendi kurulumunuzda kontrol edin.

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `BLENVANTERKODU` | bigint |  | Bağlı kaydın numarası (`OTEL_ENVANTER.BLKODU`) |
| `ADET` | integer |  | Adet |
| `BASLAMA_TARIHI` | timestamp |  | Başlangıç tarihi |
| `BITIS_TARIHI` | timestamp |  | Bitiş tarihi |
| `ENTEGRASYON_KODU` | bigint |  | Aktarım kodu |
| `FIYATI` | double precision |  | Fiyat |
| `SABIT` | smallint |  | Sabit |
| `SAATLIK_CALISTIR` | smallint |  | Saatlik çalıştırılsın mı? |
| `ENTEGRASYON_ADI` | varchar | 30 | Aktarım adı |
| `ACIKLAMA` | varchar | 500 | Açıklama |
| `TOPLAM_TUTAR` | double precision |  | Toplam tutar |
| `ISK_ORANI` | double precision |  | İskonto oranı |
| `ISK_TUTARI` | double precision |  | İskonto tutarı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLENVANTERKODU` | [`OTEL_ENVANTER`](#otel_envanter) | BLKODU ile eşleşir |

## OTEL_ETKINLIK

Etkinlikler *

> Bu tablo tek kaynakta görüldü; adı ve alanları kendi kurulumunuzda kontrol edin.

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `AKTIF` | smallint |  | Aktif mi? (1 aktif, 0 pasif) |
| `BLACENTAKODU` | bigint |  | Bağlı kaydın numarası (`OTEL_ACENTA.BLKODU`) |
| `BASLANGIC_TARIHI` | timestamp |  | Başlangıç tarihi |
| `BITIS_TARIHI` | timestamp |  | Bitiş tarihi |
| `ETKINLIK_TURU` | smallint |  | Etkinlik türü |
| `KAYIT_TARIHI` | timestamp |  | Kayıt zamanı |
| `DEGISTIRME_TARIHI` | timestamp |  | Son değişiklik zamanı |
| `PARA_BIRIMI` | varchar | 4 | Para birimi |
| `HAZIR` | smallint |  | Hazır mı? |
| `HESAP_KODU` | blob |  | Hesap kodu |
| `ETKINLIK_ADI` | varchar | 100 | Etkinlik adı |
| `KAYDEDEN` | varchar | 20 | Kaydı açan kullanıcı |
| `DEGISTIREN` | varchar | 20 | Son değiştiren kullanıcı |
| `SUBE_KODU` | varchar | 30 | Şube kodu |
| `ACIKLAMA` | varchar | 500 | Açıklama |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLACENTAKODU` | [`OTEL_ACENTA`](#otel_acenta) | BLKODU ile eşleşir |

## OTEL_GOREVLER

Görev tanımları *

> Bu tablo tek kaynakta görüldü; adı ve alanları kendi kurulumunuzda kontrol edin.

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `DURUM` | smallint |  | Durum |
| `ACIKLAMA` | varchar | 100 | Açıklama |
| `MAKSIMUM_KREDI` | double precision |  | En yüksek kredi |

## OTEL_GOREVHR

Görev hareketleri *

> Bu tablo tek kaynakta görüldü; adı ve alanları kendi kurulumunuzda kontrol edin.

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `BLODAKODU` | integer |  | Bağlı kaydın numarası (`OTEL_ODA.BLKODU`) |
| `ODAADI` | varchar | 25 | Oda adı |
| `KREDI` | double precision |  | Kredi |
| `TEMIZLIKDURUM` | smallint |  | Temizlik durumu |
| `ACIKLAMA` | varchar | 100 | Açıklama |
| `BLREZERVASYONKODU` | bigint |  | Bağlı kaydın numarası (`OTEL_REZERVASYON.BLKODU`) |
| `ODATIPI_KOD` | varchar | 10 | Oda tipi kodu |
| `ODATIPI` | varchar | 100 | Oda tipi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLODAKODU` | [`OTEL_ODA`](#otel_oda) | BLKODU ile eşleşir |
| `BLREZERVASYONKODU` | [`OTEL_REZERVASYON`](#otel_rezervasyon) | BLKODU ile eşleşir |

## OTEL_GOREV_ATAMA

Personele görev atamaları *

> Bu tablo tek kaynakta görüldü; adı ve alanları kendi kurulumunuzda kontrol edin.

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `TARIHI` | timestamp |  | Tarih |
| `KAYDEDEN` | varchar | 20 | Kaydı açan kullanıcı |
| `KAYITTARIHI` | timestamp |  | Kayıt zamanı |

## OTEL_GOREV_SABLON

Görev şablonları *

> Bu tablo tek kaynakta görüldü; adı ve alanları kendi kurulumunuzda kontrol edin.

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `ADI` | varchar | 50 | Ad |

## OTEL_KAPIKILIT

Kapı kilit kayıtları *

> Bu tablo tek kaynakta görüldü; adı ve alanları kendi kurulumunuzda kontrol edin.

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `DURUMU` | smallint |  | Durum |
| `ENTEGRASYON` | varchar | 500 | Hareketi oluşturan modülün bağlantı bilgisi |

## OTEL_KAYIP_ESYA

Kayıp eşya kayıtları *

> Bu tablo tek kaynakta görüldü; adı ve alanları kendi kurulumunuzda kontrol edin.

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `TARIHI` | timestamp |  | Tarih |
| `BILDIREN` | varchar | 50 | Bildiren kişi |
| `ACIKLAMA` | varchar | 200 | Açıklama |
| `TESLIMEDILDI` | smallint |  | Teslim edildi mi? |
| `SUBE_KODU` | varchar | 30 | Şube kodu |

## OTEL_KIMBIL

Kimlik bildirim fişleri *

> Bu tablo tek kaynakta görüldü; adı ve alanları kendi kurulumunuzda kontrol edin.

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `TURU` | smallint |  | Tür |
| `SUBE_KODU` | varchar | 30 | Şube kodu |

## OTEL_KIMBILHR

Kimlik bildiriminin satırları *

> Bu tablo tek kaynakta görüldü; adı ve alanları kendi kurulumunuzda kontrol edin.

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `ISLEM_TARIHI` | timestamp |  | İşlem tarihi |
| `SUBE_KODU` | varchar | 30 | Şube kodu |

## OTEL_MESAJ

Müşteri mesajları *

> Bu tablo tek kaynakta görüldü; adı ve alanları kendi kurulumunuzda kontrol edin.

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `AKTIF` | smallint |  | Aktif mi? (1 aktif, 0 pasif) |
| `MESAJ` | varchar | 250 | Mesaj |
| `KAYDEDEN` | varchar | 20 | Kaydı açan kullanıcı |
| `KAYIT_TARIHI` | timestamp |  | Kayıt zamanı |
| `DEGISTIREN` | varchar | 20 | Son değiştiren kullanıcı |
| `DEGISTIRME_TARIHI` | timestamp |  | Son değişiklik zamanı |
| `SUBE_KODU` | varchar | 30 | Şube kodu |

## OTEL_PERSONEL

Otel personeli *

> Bu tablo tek kaynakta görüldü; adı ve alanları kendi kurulumunuzda kontrol edin.

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `OZEL_KODU` | varchar | 20 | Özel kod |
| `ADI` | varchar | 50 | Ad |
| `SOYADI` | varchar | 50 | Soyad |
| `DOGUM_YERI` | varchar | 20 | Doğum yeri |
| `DOGUM_TARIHI` | timestamp |  | Doğum tarihi |
| `TC_KIMLIK_NO` | varchar | 11 | T.C. kimlik numarası |
| `TELEFONU` | varchar | 20 | Telefon |
| `CEP_TEL` | varchar | 20 | Cep telefonu |
| `E_MAIL` | varchar | 60 | E-posta |
| `ADRESI` | varchar | 250 | Adres |
| `ACIKLAMA` | varchar | 100 | Açıklama |
| `UNVANI` | varchar | 10 | Unvan |
| `VARDIYA` | smallint |  | Vardiya |
| `KAT` | smallint |  | Kat |
| `BLOK` | varchar | 25 | Blok |
| `MAKSIMUM_KREDI` | double precision |  | En yüksek kredi |
| `AKTIF` | smallint |  | Aktif mi? (1 aktif, 0 pasif) |

## OTEL_SALON

Salonlar *

> Bu tablo tek kaynakta görüldü; adı ve alanları kendi kurulumunuzda kontrol edin.

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `MIN_KAPASITE` | integer |  | En az kapasite |
| `MAX_KAPASITE` | integer |  | En çok kapasite |
| `SALON_MAX_YUKSEKLIK` | integer |  | Salonun en yüksek yeri |
| `SALON_MIN_YUKSEKLIK` | integer |  | Salonun en alçak yeri |
| `SALON_GENISLIK` | integer |  | Salonun genişliği |
| `SALON_UZUNLUK` | integer |  | Salonun uzunluğu |
| `AKTIF` | smallint |  | Aktif mi? (1 aktif, 0 pasif) |
| `KAYIT_TARIHI` | timestamp |  | Kayıt zamanı |
| `DEGISTIRME_TARIHI` | timestamp |  | Son değişiklik zamanı |
| `SALON_ADI` | varchar | 100 | Salon adı |
| `ACIKLAMA` | varchar | 500 | Açıklama |
| `KAYDEDEN` | varchar | 20 | Kaydı açan kullanıcı |
| `DEGISTIREN` | varchar | 20 | Son değiştiren kullanıcı |
| `SUBE_KODU` | varchar | 30 | Şube kodu |

## OTEL_SALONHR

Salon kullanım hareketleri *

> Bu tablo tek kaynakta görüldü; adı ve alanları kendi kurulumunuzda kontrol edin.

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `BLSALONKODU` | bigint |  | Bağlı kaydın numarası (`OTEL_SALON.BLKODU`) |
| `FIYATI` | double precision |  | Fiyat |
| `SAATLIK_CALISTIR` | smallint |  | Saatlik çalıştırılsın mı? |
| `BASLAMA_TARIHI` | timestamp |  | Başlangıç tarihi |
| `BITIS_TARIHI` | timestamp |  | Bitiş tarihi |
| `ACIKLAMA` | varchar | 500 | Açıklama |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLSALONKODU` | [`OTEL_SALON`](#otel_salon) | BLKODU ile eşleşir |

## OTEL_SALON_BAKIM

Salon bakım kayıtları *

> Bu tablo tek kaynakta görüldü; adı ve alanları kendi kurulumunuzda kontrol edin.

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `BLSALONKODU` | bigint |  | Bağlı kaydın numarası (`OTEL_SALON.BLKODU`) |
| `BASLANGIC_TARIHI` | timestamp |  | Başlangıç tarihi |
| `BITIS_TARIHI` | timestamp |  | Bitiş tarihi |
| `ACIKLAMA` | varchar | 500 | Açıklama |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLSALONKODU` | [`OTEL_SALON`](#otel_salon) | BLKODU ile eşleşir |

## OTEL_SALON_DUZEN

Salon düzenleri *

> Bu tablo tek kaynakta görüldü; adı ve alanları kendi kurulumunuzda kontrol edin.

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `BLSALONKODU` | bigint |  | Bağlı kaydın numarası (`OTEL_SALON.BLKODU`) |
| `MIN_KAPASITE` | integer |  | En az kapasite |
| `MAX_KAPASITE` | integer |  | En çok kapasite |
| `VARSAYILAN` | smallint |  | Varsayılan mı? |
| `AKTIF` | smallint |  | Aktif mi? (1 aktif, 0 pasif) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLSALONKODU` | [`OTEL_SALON`](#otel_salon) | BLKODU ile eşleşir |

## OTEL_SALON_FIYAT

Salon fiyatları *

> Bu tablo tek kaynakta görüldü; adı ve alanları kendi kurulumunuzda kontrol edin.

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `BLSALONKODU` | bigint |  | Bağlı kaydın numarası (`OTEL_SALON.BLKODU`) |
| `BASLANGIC_TARIHI` | timestamp |  | Başlangıç tarihi |
| `BITIS_TARIHI` | timestamp |  | Bitiş tarihi |
| `FIYATI` | double precision |  | Fiyat |
| `SAATLIK_CALISTIR` | smallint |  | Saatlik çalıştırılsın mı? |
| `VARSAYILAN` | smallint |  | Varsayılan mı? |
| `AKTIF` | smallint |  | Aktif mi? (1 aktif, 0 pasif) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLSALONKODU` | [`OTEL_SALON`](#otel_salon) | BLKODU ile eşleşir |

## OTEL_SALON_ILETISIM

Salon iletişim bilgileri *

> Bu tablo tek kaynakta görüldü; adı ve alanları kendi kurulumunuzda kontrol edin.

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `BLSALONKODU` | bigint |  | Bağlı kaydın numarası (`OTEL_SALON.BLKODU`) |
| `NUMARA` | varchar | 30 | Numara |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLSALONKODU` | [`OTEL_SALON`](#otel_salon) | BLKODU ile eşleşir |

## OTEL_SANTRAL

Santral görüşme kayıtları *

> Bu tablo tek kaynakta görüldü; adı ve alanları kendi kurulumunuzda kontrol edin.

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `TIPI` | varchar | 5 | Tip |
| `BASLAMA_ZAMANI` | timestamp |  | Başlangıç zamanı |
| `BITIS_ZAMANI` | timestamp |  | Bitiş zamanı |
| `NUMARA` | varchar | 20 | Numara |
| `BLREZERVASYONKODU` | bigint |  | Bağlı kaydın numarası (`OTEL_REZERVASYON.BLKODU`) |
| `KAYDEDEN` | varchar | 20 | Kaydı açan kullanıcı |
| `ISLENDI` | smallint |  | İşlendi mi? |
| `SUBE_KODU` | varchar | 30 | Şube kodu |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLREZERVASYONKODU` | [`OTEL_REZERVASYON`](#otel_rezervasyon) | BLKODU ile eşleşir |

## OTEL_SERVIS

Otel servis (transfer) kayıtları *

> Bu tablo tek kaynakta görüldü; adı ve alanları kendi kurulumunuzda kontrol edin.

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `ISLEM` | bigint |  | İşlem |
| `SAYI` | integer |  | Sayı |
| `CIKIS_TARIHI` | timestamp |  | Çıkış tarihi |
| `DONUS_TARIHI` | timestamp |  | Dönüş tarihi |
| `ACIKLAMA` | varchar | 500 | Açıklama |
| `OZELKODU1` | varchar | 30 | Özel kod 1 |
| `OZELKODU2` | varchar | 30 | Özel kod 2 |
| `OZELKODU3` | varchar | 30 | Özel kod 3 |
| `SUBE_KODU` | varchar | 20 | Şube kodu |

## OTEL_SIKAYET

Şikâyet kayıtları *

> Bu tablo tek kaynakta görüldü; adı ve alanları kendi kurulumunuzda kontrol edin.

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `ODAADI` | varchar | 50 | Oda adı |
| `KONU` | varchar | 50 | Konu |
| `ACIKLAMA` | varchar | 200 | Açıklama |
| `ONCELIK` | smallint |  | Öncelik |
| `BILDIREN` | varchar | 50 | Bildiren kişi |
| `TARIH` | timestamp |  | Tarih |
| `DURUMU` | smallint |  | Durum |
| `ONAYLAYAN` | varchar | 50 | Onaylayan |
| `OZELKODU1` | varchar | 30 | Özel kod 1 |
| `OZELKODU2` | varchar | 30 | Özel kod 2 |
| `OZELKODU3` | varchar | 30 | Özel kod 3 |
| `SUBE_KODU` | varchar | 30 | Şube kodu |

## OTEL_UYANDIRMA

Uyandırma kayıtları *

> Bu tablo tek kaynakta görüldü; adı ve alanları kendi kurulumunuzda kontrol edin.

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `ODAADI` | varchar | 25 | Oda adı |
| `AKTIF` | smallint |  | Aktif mi? (1 aktif, 0 pasif) |
| `ADI_SOYADI` | varchar | 101 | Ad ve soyad |
| `ACIKLAMA` | varchar | 50 | Açıklama |
| `DAHILI_TEL` | varchar | 15 | Dahili telefon |
| `SUBE_KODU` | varchar | 30 | Şube kodu |

## OTEL_YEMEK_HIZMET

Yemek hizmeti kayıtları *

> Bu tablo tek kaynakta görüldü; adı ve alanları kendi kurulumunuzda kontrol edin.

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `KISI_SAYISI` | integer |  | Kişi sayısı |
| `HIZMET_TARIHI` | timestamp |  | Hizmet tarihi |
| `HIZMET` | varchar | 50 | Hizmet |
| `SUBE_KODU` | varchar | 30 | Şube kodu |

## OTEL_LOG

Otel işlem günlüğü *

> Bu tablo tek kaynakta görüldü; adı ve alanları kendi kurulumunuzda kontrol edin.

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `KAYIT_TARIHI` | timestamp |  | Kayıt zamanı |
| `ISLEM_YAPAN_KULLANICI` | varchar | 50 | İşlemi yapan kullanıcı |
| `ISLEM_TURU` | smallint |  | İşlem türü |
| `BILGI` | blob |  | Bilgi |
| `TABLO` | varchar | 50 | Tablo |
| `SUBE_KODU` | varchar | 30 | Şube kodu |
| `ODA_ADI` | varchar | 25 | Oda adı |
| `ESKI_ODA_ADI` | varchar | 25 | Eski oda adı |
