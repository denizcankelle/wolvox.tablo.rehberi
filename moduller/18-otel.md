# Otel Modülü

[← Ana sayfa](../README.md) · 66 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`OTEL_REZERVASYON`](#otel_rezervasyon) | Rezervasyonlar | 79 |
| [`OTEL_REZERVASYON_ODA`](#otel_rezervasyon_oda) | Rezervasyonun odaları | 3 |
| [`OTEL_REZERVASYON_MUSTERI`](#otel_rezervasyon_musteri) | Rezervasyondaki müşteriler | 7 |
| [`OTEL_REZERVASYON_EXTRAINDIRIM`](#otel_rezervasyon_extraindirim) | Rezervasyonun ek ücret ve indirimleri | 3 |
| [`OTEL_GRUP_REZERVASYON`](#otel_grup_rezervasyon) | Grup rezervasyonları | 26 |
| [`OTEL_ONLINE_RZV`](#otel_online_rzv) | İnternetten gelen rezervasyonlar | 6 |
| [`OTEL_MUSTERI`](#otel_musteri) | Otel müşterileri | 91 |
| [`OTEL_ODA`](#otel_oda) | Odalar | 19 |
| [`OTEL_ODAUCRETHR`](#otel_odaucrethr) | Oda ücreti hareketleri | 29 |
| [`OTEL_FOLIOHR`](#otel_foliohr) | Folyo hareketleri | 35 |
| [`OTEL_FOLIO_FIS`](#otel_folio_fis) | Folyo fişleri | 5 |
| [`OTEL_HARCAMA`](#otel_harcama) | Müşteri harcama fişleri | 6 |
| [`OTEL_HARCAMAHR`](#otel_harcamahr) | Harcama fişinin satırları | 4 |
| [`OTEL_ACENTA`](#otel_acenta) | Acentalar | 54 |
| [`OTEL_ACENTA_KONTENJAN`](#otel_acenta_kontenjan) | Acenta kontenjanları | 10 |
| [`OTEL_ACENTA_STOPSALE`](#otel_acenta_stopsale) | Acenta satış durdurmaları | 7 |
| [`OTEL_AKSIYON`](#otel_aksiyon) | Aksiyon (özel dönem) tanımları | 32 |
| [`OTEL_BLOKAJ`](#otel_blokaj) | Oda blokajları | 12 |
| [`OTEL_BLOKAJHR`](#otel_blokajhr) | Oda blokajının satırları | 14 |
| [`OTEL_BLOKAJ_ODA`](#otel_blokaj_oda) | Blokajdaki odalar | 4 |
| [`OTEL_DONEM`](#otel_donem) | Fiyat dönemleri | 56 |
| [`OTEL_DONEM_UCRET`](#otel_donem_ucret) | Dönem oda ücretleri | 4 |
| [`OTEL_DONEM_PAN_FARK`](#otel_donem_pan_fark) | Dönem pansiyon farkları | 7 |
| [`OTEL_DONEM_EXTRA_INDIRIM`](#otel_donem_extra_indirim) | Dönemin ek ücret ve indirimleri | 4 |
| [`OTEL_EXTRA_INDIRIM`](#otel_extra_indirim) | Ek ücret ve indirim tanımları | 6 |
| [`OTEL_TARIFE`](#otel_tarife) | Oda tarifeleri | 27 |
| [`OTEL_TARIFE_MUSTERI`](#otel_tarife_musteri) | Tarifenin müşterileri | 3 |
| [`OTEL_PANSIYON_KONSEPT`](#otel_pansiyon_konsept) | Pansiyon ve konsept tanımları | 25 |
| [`OTEL_PANSIYON_KONSEPT_STOK`](#otel_pansiyon_konsept_stok) | Konsepte dahil stoklar | 8 |
| [`OTEL_HESAP_DEPARTMAN`](#otel_hesap_departman) | Hesap departmanları | 16 |
| [`OTEL_DOVIZ_HAREKET`](#otel_doviz_hareket) | Otel döviz bozma işlemleri | 12 |
| [`OTEL_ENVANTER`](#otel_envanter) | Oda envanteri (minibar gibi) | 16 |
| [`OTEL_ENVANTER_FIYAT`](#otel_envanter_fiyat) | Envanter fiyatları | 9 |
| [`OTEL_ENVANTER_HAREKET`](#otel_envanter_hareket) | Envanter hareketleri | 15 |
| [`OTEL_ETKINLIK`](#otel_etkinlik) | Etkinlikler | 31 |
| [`OTEL_GOREVLER`](#otel_gorevler) | Görev tanımları | 7 |
| [`OTEL_GOREVHR`](#otel_gorevhr) | Görev hareketleri | 19 |
| [`OTEL_GOREV_ATAMA`](#otel_gorev_atama) | Personele görev atamaları | 5 |
| [`OTEL_GOREV_SABLON`](#otel_gorev_sablon) | Görev şablonları | 3 |
| [`OTEL_KAPIKILIT`](#otel_kapikilit) | Kapı kilit kayıtları | 5 |
| [`OTEL_KAYIP_ESYA`](#otel_kayip_esya) | Kayıp eşya kayıtları | 11 |
| [`OTEL_KIMBIL`](#otel_kimbil) | Kimlik bildirim fişleri | 5 |
| [`OTEL_KIMBILHR`](#otel_kimbilhr) | Kimlik bildiriminin satırları | 3 |
| [`OTEL_MESAJ`](#otel_mesaj) | Müşteri mesajları | 10 |
| [`OTEL_PERSONEL`](#otel_personel) | Otel personeli | 26 |
| [`OTEL_SALON`](#otel_salon) | Salonlar | 27 |
| [`OTEL_SALONHR`](#otel_salonhr) | Salon kullanım hareketleri | 10 |
| [`OTEL_SALON_BAKIM`](#otel_salon_bakim) | Salon bakım kayıtları | 5 |
| [`OTEL_SALON_DUZEN`](#otel_salon_duzen) | Salon düzenleri | 9 |
| [`OTEL_SALON_FIYAT`](#otel_salon_fiyat) | Salon fiyatları | 9 |
| [`OTEL_SALON_ILETISIM`](#otel_salon_iletisim) | Salon iletişim bilgileri | 4 |
| [`OTEL_SANTRAL`](#otel_santral) | Santral görüşme kayıtları | 17 |
| [`OTEL_SERVIS`](#otel_servis) | Otel servis (transfer) kayıtları | 11 |
| [`OTEL_SIKAYET`](#otel_sikayet) | Şikâyet kayıtları | 15 |
| [`OTEL_UYANDIRMA`](#otel_uyandirma) | Uyandırma kayıtları | 8 |
| [`OTEL_YEMEK_HIZMET`](#otel_yemek_hizmet) | Yemek hizmeti kayıtları | 7 |
| [`OTEL_LOG`](#otel_log) | Otel işlem günlüğü | 13 |
| [`OTEL_AYAR`](#otel_ayar) | Otel ayarları | 91 |
| [`OTEL_VARSAYILAN`](#otel_varsayilan) | Otel varsayılan kasa, banka ve müşteri tanımları | 8 |
| [`OTEL_GENEL`](#otel_genel) | Otel genel tanımları (pansiyon, renk, görev gibi) | 17 |
| [`OTEL_AKBS`](#otel_akbs) | AKBS konaklama bildirimleri | 22 |
| [`OTEL_ADISYONHR`](#otel_adisyonhr) | Rezervasyon ile adisyon bağlantıları | 3 |
| [`OTEL_DEPHABER_HR`](#otel_dephaber_hr) | Departman haberleşme mesajları | 9 |
| [`OTEL_DEPHABER_TANIM`](#otel_dephaber_tanim) | Departman haberleşme tanımları | 3 |
| [`OTEL_KONUMLANDIRICI`](#otel_konumlandirici) | Rezervasyonun konum kayıtları | 10 |
| [`OTEL_SANTRAL_AYAR`](#otel_santral_ayar) | Otel santral ayarları | 9 |

## OTEL_REZERVASYON

Rezervasyonlar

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
| `VOUCHER` | varchar | 30 | Voucher numarası |
| `BLMUSTERIFATURAKODU` | bigint |  | Müşteri faturası için kullanılan kaydın numarası |
| `BLACENTAFATURAKODU` | bigint |  | Acenta faturası için kullanılan kaydın numarası |
| `BLGRUPKODU` | bigint |  | Bağlı grup kaydının numarası |
| `BLMUSTERIFATURAKODU2` | bigint |  | İkinci müşteri faturası için kullanılan kaydın numarası |
| `BLMALISFATURAKODU` | bigint |  | Mali sorumlu faturası için kullanılan kaydın numarası |
| `REZERVASYONUYAPTIRAN` | varchar | 50 | Rezervasyonu yaptıran |
| `REZERVASYONUYAPTIRANTEL` | varchar | 20 | Rezervasyonu yaptıranın telefonu |
| `BLMALISORUMLUKODU` | bigint |  | Mali sorumlunun kayıt numarası |
| `SORUMLULUKKAPSAMI` | smallint |  | Mali sorumluluğun kapsamı |
| `KOMISYON_EKSTRA` | double precision |  | Ekstralardan alınan komisyon |
| `KOMISYON_KAPSAM` | smallint |  | Komisyonun kapsamı |
| `RZVTIPI` | smallint |  | Rezervasyon tipi |
| `PESIN_BLMUSTERIKODU` | bigint |  | Bağlı kaydın numarası (`OTEL_MUSTERI.BLKODU`) |
| `BAG_REZKODU` | bigint |  | Bağlı rezervasyonun numarası |
| `BAG_ENT_KODU` | bigint |  | Bağlı entegrasyonun kodu |
| `BAG_HESAP_KODU` | blob |  | Bağlı hesapların kodları |
| `BAG_ENT_ADI` | varchar | 30 | Bağlı entegrasyonun adı |
| `HARCAMA_BLKODLARI` | blob |  | Harcama kayıtlarının numaraları |
| `REZERVE_TARIHI` | timestamp |  | Rezerve edilme zamanı |
| `BLPAZARKODU` | bigint |  | Pazar tanımının numarası |
| `BLKAYNAKKODU` | bigint |  | Kaynak tanımının numarası |
| `BLULKEKODU` | bigint |  | Ülke tanımının numarası |
| `OLDCIKISTARIHI` | timestamp |  | Eski çıkış tarihi |
| `BLAKSIYONKODU` | bigint |  | Bağlı kaydın numarası (`OTEL_AKSIYON.BLKODU`) |
| `BLREZTRSFKODU` | bigint |  | Transfer edilen rezervasyonun numarası |
| `REZTRSFTURU` | smallint |  | Rezervasyon transfer türü |
| `HISTORY` | blob |  | Geçmiş |
| `BLODASAHIBIKODU` | bigint |  | Bağlı kaydın numarası (`OTEL_MUSTERI.BLKODU`) |
| `BLPROFORMAFTKODU` | bigint |  | Proforma faturanın kayıt numarası |
| `BLKOMISYONHRKODU` | bigint |  | Komisyon hareketinin numarası |
| `REZ_HATIRLATMA_ZAMANI` | timestamp |  | Rezervasyon hatırlatma zamanı |
| `BLKNKSEKLI` | bigint |  | Konaklama şekli tanımının numarası |
| `BLREZTIPI` | bigint |  | Rezervasyon tipi tanımının numarası |
| `KONTRAT_NOTU` | varchar | 1000 | Kontrat notu |
| `AHESAPODA` | smallint |  | Açık hesap odası seçeneği |
| `ODATIPLERI` | blob |  | Oda tipleri |
| `OPSURE` | smallint |  | Opsiyon süresi |
| `OPSURE_UYARI` | smallint |  | Opsiyon süresi uyarısı |
| `ONLRZV` | smallint |  | Çevrim içi rezervasyon seçeneği |
| `RZV_SMS_DURUM` | smallint |  | Rezervasyon SMS durumu |
| `MAKBUZ` | varchar | 30 | Makbuz numarası |
| `BLODASIZHESAPKODU` | integer |  | Odasız hesabın numarası |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLACENTAKODU` | [`OTEL_ACENTA`](#otel_acenta) | BLKODU ile eşleşir |
| `BLTARIFEKODU` | [`OTEL_TARIFE`](#otel_tarife) | BLKODU ile eşleşir |
| `BLBLOKAJKODU` | [`OTEL_BLOKAJ`](#otel_blokaj) | BLKODU ile eşleşir |
| `BLODAKODU` | [`OTEL_ODA`](#otel_oda) | BLKODU ile eşleşir |
| `PESIN_BLMUSTERIKODU` | [`OTEL_MUSTERI`](#otel_musteri) | BLKODU ile eşleşir * |
| `BLAKSIYONKODU` | [`OTEL_AKSIYON`](#otel_aksiyon) | BLKODU ile eşleşir * |
| `BLODASAHIBIKODU` | [`OTEL_MUSTERI`](#otel_musteri) | BLKODU ile eşleşir * |

## OTEL_REZERVASYON_ODA

Rezervasyonun odaları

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

Rezervasyondaki müşteriler

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `BLREZERVASYONKODU` | bigint |  | Bağlı kaydın numarası (`OTEL_REZERVASYON.BLKODU`) |
| `BLODAKODU` | bigint |  | Bağlı kaydın numarası (`OTEL_ODA.BLKODU`) |
| `GIRISTARIHI` | timestamp |  | Giriş tarihi |
| `CIKISTARIHI` | timestamp |  | Çıkış tarihi |
| `BLMUSTERIKODU` | bigint |  | Bağlı kaydın numarası (`OTEL_MUSTERI.BLKODU`) |
| `CHECK_OUT` | smallint |  | Çıkış yapma durumu |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLREZERVASYONKODU` | [`OTEL_REZERVASYON`](#otel_rezervasyon) | BLKODU ile eşleşir |
| `BLODAKODU` | [`OTEL_ODA`](#otel_oda) | BLKODU ile eşleşir |
| `BLMUSTERIKODU` | [`OTEL_MUSTERI`](#otel_musteri) | BLKODU ile eşleşir * |

## OTEL_REZERVASYON_EXTRAINDIRIM

Rezervasyonun ek ücret ve indirimleri

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `BLREZERVASYONKODU` | bigint |  | Bağlı kaydın numarası (`OTEL_REZERVASYON.BLKODU`) |
| `BLTANIMKODU` | bigint |  | Bağlı kaydın numarası (`OTEL_EXTRA_INDIRIM.BLKODU`) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLREZERVASYONKODU` | [`OTEL_REZERVASYON`](#otel_rezervasyon) | BLKODU ile eşleşir |
| `BLTANIMKODU` | [`OTEL_EXTRA_INDIRIM`](#otel_extra_indirim) | BLKODU ile eşleşir * |

## OTEL_GRUP_REZERVASYON

Grup rezervasyonları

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
| `GRUPADI` | varchar | 50 | Grup adı |
| `STDUYRUK` | varchar | 20 | Standart uyruk |
| `STDPANSIYON` | smallint |  | Standart pansiyon |
| `BLACENTAFATURAKODU` | bigint |  | Acenta faturası için kullanılan kaydın numarası |
| `CHECKINMESAJI` | varchar | 250 | Giriş mesajı |
| `CHECKOUTMESAJI` | varchar | 250 | Çıkış mesajı |
| `BLULKEKODU` | bigint |  | Ülke tanımının numarası |
| `BLPAZARKODU` | bigint |  | Pazar tanımının numarası |
| `BLKAYNAKKODU` | bigint |  | Kaynak tanımının numarası |
| `BLKNKSEKLI` | bigint |  | Konaklama şekli tanımının numarası |
| `BLMALISORUMLUKODU` | bigint |  | Mali sorumlunun kayıt numarası |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLACENTAKODU` | [`OTEL_ACENTA`](#otel_acenta) | BLKODU ile eşleşir |
| `BLTARIFEKODU` | [`OTEL_TARIFE`](#otel_tarife) | BLKODU ile eşleşir |

## OTEL_ONLINE_RZV

İnternetten gelen rezervasyonlar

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

Otel müşterileri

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
| `ADI_SOYADI` | varchar | 101 | Ad ve soyad |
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
| `HITAP` | varchar | 50 | Hitap |
| `EVTEL` | varchar | 20 | Ev telefonu |
| `FAX` | varchar | 15 | Faks |
| `ISADRESI` | varchar | 250 | İş adresi |
| `TCKIMLIKNO` | varchar | 11 | T.C. kimlik numarası |
| `BABAADI` | varchar | 20 | Baba adı |
| `ANAADI` | varchar | 20 | Ana adı |
| `DOGUMYERI` | varchar | 20 | Doğum yeri |
| `DOGUMTARIHI` | timestamp |  | Doğum tarihi |
| `HUVIYETNO` | varchar | 20 | Kimlik belgesi numarası |
| `HUVIYETTURU` | varchar | 15 | Kimlik belgesi türü |
| `MEDENIHALI` | smallint |  | Medeni hali |
| `DINI` | varchar | 10 | Dini |
| `CILTNO` | varchar | 10 | Nüfus cilt numarası |
| `AILESIRANO` | varchar | 10 | Nüfus aile sıra numarası |
| `SIRANO` | varchar | 10 | Nüfus sıra numarası |
| `NUFUSDAIRESI` | varchar | 20 | Kimliği veren nüfus dairesi |
| `VERILISNEDENI` | varchar | 10 | Kimliğin veriliş nedeni |
| `MAHKOY` | varchar | 20 | Mahalle veya köy |
| `ARACPLAKA` | varchar | 10 | Araç plakası |
| `SMSGONDER` | smallint |  | SMS gönderme seçeneği |
| `VERILISTARIHI` | timestamp |  | Kimliğin veriliş tarihi |
| `MUSTERI_EDIT` | smallint |  | Müşteri kaydını düzenleme seçeneği |
| `KREDIKARTNO` | varchar | 30 | Kredi kartı numarası |
| `KREDIKARTAY` | varchar | 2 | Kredi kartı son kullanma ayı |
| `KREDIKARTYIL` | varchar | 2 | Kredi kartı son kullanma yılı |
| `KREDIKARTCVC` | varchar | 10 | Kredi kartı güvenlik kodu |
| `KALE_KILIT_KARTI` | varchar | 20 | Kale kilit kartı |
| `EVLILIK_TARIHI` | timestamp |  | Evlilik tarihi |
| `KARTGUNCELLE` | bigint |  | Kart güncelleme bilgisi |
| `SORUNLU` | smallint |  | Sorunlu müşteri seçeneği |
| `SORUNLUACIKLAMA` | varchar | 150 | Sorunun açıklaması |
| `BLMALISORUMLUKODU` | bigint |  | Mali sorumlunun kayıt numarası |
| `HES_KODU` | varchar | 12 | HES kodu |
| `EFATURA_ADR_ID` | varchar | 10 | e-Fatura adres numarası |
| `BRASSCO_KILIT_KARTI` | varchar | 20 | Brassco kilit kartı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLCRKODU` | [`CARI`](04-cari.md#cari) | BLKODU ile eşleşir |

## OTEL_ODA

Odalar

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
| `KAPASITEHARICI` | smallint |  | Kapasite dışı oda seçeneği |
| `TEMIZLIK_ISTE` | smallint |  | Temizlik isteme durumu |
| `SORUMLUPER` | blob |  | Sorumlu personeller |
| `HOUSE_KEEPING_DURUMU` | smallint |  | Kat hizmetleri durumu |
| `ODAOZELLIKLER` | blob |  | Oda özellikleri |

## OTEL_ODAUCRETHR

Oda ücreti hareketleri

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
| `BLDONEMKODU` | bigint |  | Bağlı kaydın numarası (`OTEL_DONEM.BLKODU`) |
| `BLAKSIYONKODU` | bigint |  | Bağlı kaydın numarası (`OTEL_AKSIYON.BLKODU`) |
| `BURUT_TUTAR` | double precision |  | Brüt tutar |
| `BLKNKSEKLI` | bigint |  | Konaklama şekli tanımının numarası |
| `ACIKHESAP` | smallint |  | Açık hesap seçeneği |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLREZERVASYONKODU` | [`OTEL_REZERVASYON`](#otel_rezervasyon) | BLKODU ile eşleşir |
| `BLODAKODU` | [`OTEL_ODA`](#otel_oda) | BLKODU ile eşleşir |
| `BLDONEMKODU` | [`OTEL_DONEM`](#otel_donem) | BLKODU ile eşleşir * |
| `BLAKSIYONKODU` | [`OTEL_AKSIYON`](#otel_aksiyon) | BLKODU ile eşleşir * |

## OTEL_FOLIOHR

Folyo hareketleri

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
| `BLADISYONKODU` | bigint |  | Bağlı kaydın numarası (`ADISYONFIS.BLKODU`) |
| `HRSAHIBI` | bigint |  | Hareketin sahibi |
| `HESAPTARIHI` | timestamp |  | Hesap tarihi |
| `DUZELTILENHESAP` | double precision |  | Düzeltilen hesap |
| `KDV_ORANI_FLT` | double precision |  | KDV oranı |
| `PESIN_FOLIO` | smallint |  | Peşin folyo seçeneği |
| `BLENVANTERHRKODU` | bigint |  | Bağlı kaydın numarası (`OTEL_ENVANTER_HAREKET.BLKODU`) |
| `OLDREZKODU` | bigint |  | Bağlı kaydın numarası (`OTEL_REZERVASYON.BLKODU`) |
| `YONLENDIRME_KAPALI` | smallint |  | Yönlendirmenin kapalı olma durumu |
| `IC_ENTEGRASYON` | varchar | 30 | İç entegrasyon bilgisi |
| `SISTEM_ACIKLAMA` | varchar | 500 | Sistem açıklaması |
| `BLOUHRKODU` | bigint |  | Bağlı kaydın numarası (`OTEL_ODAUCRETHR.BLKODU`) |
| `CALC_HRSAHIBIKODU` | bigint |  | Hareketin sahibi (hesaplanan alan) |
| `SILINDI_ACIKLAMA` | varchar | 500 | Silinme açıklaması |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLREZERVASYONKODU` | [`OTEL_REZERVASYON`](#otel_rezervasyon) | BLKODU ile eşleşir |
| `BLFTKODU` | [`FATURA`](06-fatura.md#fatura) | BLKODU ile eşleşir |
| `BLCHKODU` | [`CARIHR`](04-cari.md#carihr) | BLKODU ile eşleşir |
| `BLADISYONKODU` | [`ADISYONFIS`](17-restoran.md#adisyonfis) | BLKODU ile eşleşir * |
| `BLENVANTERHRKODU` | [`OTEL_ENVANTER_HAREKET`](#otel_envanter_hareket) | BLKODU ile eşleşir * |
| `OLDREZKODU` | [`OTEL_REZERVASYON`](#otel_rezervasyon) | BLKODU ile eşleşir * |
| `BLOUHRKODU` | [`OTEL_ODAUCRETHR`](#otel_odaucrethr) | BLKODU ile eşleşir * |

## OTEL_FOLIO_FIS

Folyo fişleri

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `BLREZERVASYONKODU` | bigint |  | Bağlı kaydın numarası (`OTEL_REZERVASYON.BLKODU`) |
| `KODU` | integer |  | Kod |
| `BLFOLIOHRFISKODU` | smallint |  | Folyo hareketinin fiş numarası |
| `BLFOLIOHRKODU` | bigint |  | Bağlı kaydın numarası (`OTEL_FOLIOHR.BLKODU`) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLREZERVASYONKODU` | [`OTEL_REZERVASYON`](#otel_rezervasyon) | BLKODU ile eşleşir |
| `BLFOLIOHRKODU` | [`OTEL_FOLIOHR`](#otel_foliohr) | BLKODU ile eşleşir * |

## OTEL_HARCAMA

Müşteri harcama fişleri

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `TANIM` | varchar | 30 | Tanım |
| `TUTAR` | double precision |  | Tutar |
| `SUBE_KODU` | varchar | 30 | Şube kodu |
| `AKTIF` | smallint |  | Aktif mi? (1 aktif, 0 pasif) |
| `BLHESDEPKODU` | bigint |  | Bağlı kaydın numarası (`OTEL_HESAP_DEPARTMAN.BLKODU`) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLHESDEPKODU` | [`OTEL_HESAP_DEPARTMAN`](#otel_hesap_departman) | BLKODU ile eşleşir * |

## OTEL_HARCAMAHR

Harcama fişinin satırları

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `BLREZERVASYONKODU` | bigint |  | Bağlı kaydın numarası (`OTEL_REZERVASYON.BLKODU`) |
| `TARIH` | timestamp |  | Tarih |
| `BLHARCAMAKODU` | bigint |  | Bağlı kaydın numarası (`OTEL_HARCAMA.BLKODU`) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLREZERVASYONKODU` | [`OTEL_REZERVASYON`](#otel_rezervasyon) | BLKODU ile eşleşir |
| `BLHARCAMAKODU` | [`OTEL_HARCAMA`](#otel_harcama) | BLKODU ile eşleşir * |

## OTEL_ACENTA

Acentalar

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
| `KISA_ADI` | varchar | 100 | Kısa adı |
| `ACENTAAKTIF` | smallint |  | Acentanın aktiflik durumu |
| `KOMISYONKULLAN` | smallint |  | Komisyon kullanma seçeneği |
| `KOMISYONKAPSAM` | smallint |  | Komisyonun kapsamı |
| `ODAKOMISYONORAN` | double precision |  | Oda komisyon oranı |
| `EKSTRAKOMISYONORAN` | double precision |  | Ekstra komisyon oranı |
| `BLPAZARKODU` | bigint |  | Pazar tanımının numarası |
| `BLMARKETKODU` | bigint |  | Market tanımının numarası |
| `ACENTAKODU` | varchar | 30 | Acenta kodu |
| `EFATURA_ADR_ID` | varchar | 10 | e-Fatura adres numarası |
| `RENK_BEKLEME` | integer |  | Bekleyen rezervasyonun rengi |
| `RENK_KONAKLAYAN` | integer |  | Konaklayan misafirin rengi |
| `RENK_AYRILAN` | integer |  | Ayrılan misafirin rengi |
| `RENK_IPTAL` | integer |  | İptal rezervasyonun rengi |
| `RENK_NOSHOW` | integer |  | Gelmeyen misafirin rengi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLCRKODU` | [`CARI`](04-cari.md#cari) | BLKODU ile eşleşir |

## OTEL_ACENTA_KONTENJAN

Acenta kontenjanları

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
| `GARANTIODA` | integer |  | Garantili oda sayısı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLACENTAKODU` | [`OTEL_ACENTA`](#otel_acenta) | BLKODU ile eşleşir |

## OTEL_ACENTA_STOPSALE

Acenta satış durdurmaları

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

Aksiyon (özel dönem) tanımları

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
| `BLODATIPIKODLARI` | blob |  | Oda tiplerinin numaraları |
| `UYGULAMA_ONAYI` | smallint |  | Uygulama onayı |
| `REZ_BASLANGIC` | timestamp |  | Rezervasyon başlangıcı |
| `REZ_BITIS` | timestamp |  | Rezervasyon bitişi |
| `IND_UYGULAMA` | smallint |  | İndirimin uygulanma şekli |
| `KAL1` | integer |  | 1. kuralda kalınan gece |
| `KAL2` | integer |  | 2. kuralda kalınan gece |
| `KAL3` | integer |  | 3. kuralda kalınan gece |
| `KAL4` | integer |  | 4. kuralda kalınan gece |
| `ODE1` | integer |  | 1. kuralda ödenen gece |
| `ODE2` | integer |  | 2. kuralda ödenen gece |
| `ODE3` | integer |  | 3. kuralda ödenen gece |
| `ODE4` | integer |  | 4. kuralda ödenen gece |
| `KIRILMADA` | smallint |  | Kırılmada uygulama seçeneği |
| `TAM_ESLESEN` | smallint |  | Tam eşleşme arama seçeneği |
| `IND_ISL_TUR` | smallint |  | İndirim işlem türü |
| `IND_ISL_TIP` | smallint |  | İndirim işlem tipi |
| `IND_GUN` | integer |  | İndirim günü |
| `ISL_TARIHI` | smallint |  | İşlem tarihi seçeneği |
| `BLDONEMKODU` | bigint |  | Bağlı kaydın numarası (`OTEL_DONEM.BLKODU`) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLACENTAKODU` | [`OTEL_ACENTA`](#otel_acenta) | BLKODU ile eşleşir |
| `BLDONEMKODU` | [`OTEL_DONEM`](#otel_donem) | BLKODU ile eşleşir * |

## OTEL_BLOKAJ

Oda blokajları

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
| `BLMUSTERIKODU` | bigint |  | Bağlı kaydın numarası (`OTEL_MUSTERI.BLKODU`) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLMUSTERIKODU` | [`OTEL_MUSTERI`](#otel_musteri) | BLKODU ile eşleşir * |

## OTEL_BLOKAJHR

Oda blokajının satırları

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

Blokajdaki odalar

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `BLBLOKAJKODU` | bigint |  | Bağlı kaydın numarası (`OTEL_BLOKAJ.BLKODU`) |
| `BLODAKODU` | bigint |  | Bağlı kaydın numarası (`OTEL_ODA.BLKODU`) |
| `BLBLOKAJHRKODU` | bigint |  | Bağlı kaydın numarası (`OTEL_BLOKAJHR.BLKODU`) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLBLOKAJKODU` | [`OTEL_BLOKAJ`](#otel_blokaj) | BLKODU ile eşleşir |
| `BLODAKODU` | [`OTEL_ODA`](#otel_oda) | BLKODU ile eşleşir |
| `BLBLOKAJHRKODU` | [`OTEL_BLOKAJHR`](#otel_blokajhr) | BLKODU ile eşleşir * |

## OTEL_DONEM

Fiyat dönemleri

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
| `GECEKLIKUCRET_SNG` | double precision |  | Tek kişilik oda gecelik ücreti |
| `GECEKLIKUCRET_DBL` | double precision |  | İki kişilik oda gecelik ücreti |
| `GECEKLIKUCRET_TRP` | double precision |  | Üç kişilik oda gecelik ücreti |
| `GECEKLIKUCRET_QUAD` | double precision |  | Dört kişilik oda gecelik ücreti |
| `GECEKLIKUCRET_EKYATAK` | double precision |  | Ek yatak gecelik ücreti |
| `KISIBASI_ODA` | smallint |  | Kişi başı veya oda bazlı ücret seçeneği |
| `FARK_BB` | double precision |  | Pansiyon farkı: oda kahvaltı |
| `FARK_HB` | double precision |  | Pansiyon farkı: yarım pansiyon |
| `FARK_FB` | double precision |  | Pansiyon farkı: tam pansiyon |
| `FARK_AI` | double precision |  | Pansiyon farkı: her şey dahil |
| `FARK_UAI` | double precision |  | Pansiyon farkı: ultra her şey dahil |
| `FARK_DIGER` | double precision |  | Pansiyon farkı: diğer pansiyon |
| `FARK_C1_BB` | double precision |  | Pansiyon farkı: 1. çocuk, oda kahvaltı |
| `FARK_C1_HB` | double precision |  | Pansiyon farkı: 1. çocuk, yarım pansiyon |
| `FARK_C1_FB` | double precision |  | Pansiyon farkı: 1. çocuk, tam pansiyon |
| `FARK_C1_AI` | double precision |  | Pansiyon farkı: 1. çocuk, her şey dahil |
| `FARK_C1_UAI` | double precision |  | Pansiyon farkı: 1. çocuk, ultra her şey dahil |
| `FARK_C1_DIGER` | double precision |  | Pansiyon farkı: 1. çocuk, diğer pansiyon |
| `FARK_C2_BB` | double precision |  | Pansiyon farkı: 2. çocuk, oda kahvaltı |
| `FARK_C2_HB` | double precision |  | Pansiyon farkı: 2. çocuk, yarım pansiyon |
| `FARK_C2_FB` | double precision |  | Pansiyon farkı: 2. çocuk, tam pansiyon |
| `FARK_C2_AI` | double precision |  | Pansiyon farkı: 2. çocuk, her şey dahil |
| `FARK_C2_UAI` | double precision |  | Pansiyon farkı: 2. çocuk, ultra her şey dahil |
| `FARK_C2_DIGER` | double precision |  | Pansiyon farkı: 2. çocuk, diğer pansiyon |
| `FARK_C3_BB` | double precision |  | Pansiyon farkı: 3. çocuk, oda kahvaltı |
| `FARK_C3_HB` | double precision |  | Pansiyon farkı: 3. çocuk, yarım pansiyon |
| `FARK_C3_FB` | double precision |  | Pansiyon farkı: 3. çocuk, tam pansiyon |
| `FARK_C3_AI` | double precision |  | Pansiyon farkı: 3. çocuk, her şey dahil |
| `FARK_C3_UAI` | double precision |  | Pansiyon farkı: 3. çocuk, ultra her şey dahil |
| `FARK_C3_DIGER` | double precision |  | Pansiyon farkı: 3. çocuk, diğer pansiyon |
| `REZ_BASLANGIC` | timestamp |  | Rezervasyon başlangıcı |
| `REZ_BITIS` | timestamp |  | Rezervasyon bitişi |
| `BLERRZDONEMI` | bigint |  | Erken rezervasyon döneminin numarası |
| `KONTRATNO` | varchar | 100 | Kontrat numarası |
| `GIRIS_GUNLERI` | blob |  | Giriş yapılabilen günler |
| `CIKIS_GUNLERI` | blob |  | Çıkış yapılabilen günler |
| `KONAKLAMA_GUNLERI` | blob |  | Konaklama günleri |
| `KDV_EKLE` | smallint |  | KDV ekleme seçeneği |
| `KONTRAT_NOTU` | varchar | 1000 | Kontrat notu |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLTARIFEKODU` | [`OTEL_TARIFE`](#otel_tarife) | BLKODU ile eşleşir |

## OTEL_DONEM_UCRET

Dönem oda ücretleri

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `KISI` | integer |  | Kişi |
| `UCRET` | double precision |  | Ücret |
| `BLDONEMKODU` | bigint |  | Bağlı kaydın numarası (`OTEL_DONEM.BLKODU`) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLDONEMKODU` | [`OTEL_DONEM`](#otel_donem) | BLKODU ile eşleşir * |

## OTEL_DONEM_PAN_FARK

Dönem pansiyon farkları

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `YETISKIN` | double precision |  | Yetişkin |
| `COCUK1` | double precision |  | Çocuk 1 |
| `COCUK2` | double precision |  | Çocuk 2 |
| `COCUK3` | double precision |  | Çocuk 3 |
| `BLDONEMKODU` | bigint |  | Bağlı kaydın numarası (`OTEL_DONEM.BLKODU`) |
| `BLPANKODU` | bigint |  | Bağlı kaydın numarası (`OTEL_PANSIYON_KONSEPT.BLKODU`) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLDONEMKODU` | [`OTEL_DONEM`](#otel_donem) | BLKODU ile eşleşir * |
| `BLPANKODU` | [`OTEL_PANSIYON_KONSEPT`](#otel_pansiyon_konsept) | BLKODU ile eşleşir * |

## OTEL_DONEM_EXTRA_INDIRIM

Dönemin ek ücret ve indirimleri

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `DEGER` | double precision |  | Değer |
| `BLDONEMKODU` | bigint |  | Bağlı kaydın numarası (`OTEL_DONEM.BLKODU`) |
| `BLEXTRAINDIRIMKODU` | bigint |  | Bağlı kaydın numarası (`OTEL_EXTRA_INDIRIM.BLKODU`) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLDONEMKODU` | [`OTEL_DONEM`](#otel_donem) | BLKODU ile eşleşir * |
| `BLEXTRAINDIRIMKODU` | [`OTEL_EXTRA_INDIRIM`](#otel_extra_indirim) | BLKODU ile eşleşir * |

## OTEL_EXTRA_INDIRIM

Ek ücret ve indirim tanımları

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `TANIMI` | varchar | 50 | Tanım |
| `TUTAR_YUZDE` | smallint |  | Tutar yüzdesi |
| `KISI_ODA` | smallint |  | Odadaki kişi sayısı |
| `SUBE_KODU` | varchar | 30 | Şube kodu |
| `EXTRA_INDIRIM` | smallint |  | Ek ücret veya indirim ayrımı |

## OTEL_TARIFE

Oda tarifeleri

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
| `KPB_DVZ` | smallint |  | Ana para birimi veya döviz seçimi |
| `KURHESAPGUNU` | smallint |  | Kurun hesaplandığı gün |
| `DONEMFIYAT` | smallint |  | Dönem fiyatı seçeneği |
| `SOZLESMETARIHI` | timestamp |  | Sözleşme tarihi |
| `STDPANSIYON` | integer |  | Standart pansiyon |
| `CHECKINSAAT` | timestamp |  | Giriş saati |
| `CHECKOUTSAAT` | timestamp |  | Çıkış saati |
| `OTEL_YETKILI` | varchar | 101 | Otel yetkilisi |
| `RELEASEDAY` | integer |  | Bırakma (release) günü |
| `MAKSIMUMNOSHOW` | integer |  | En fazla gelmeme sayısı |
| `ORTAK_KULLANIM` | smallint |  | Ortak kullanım seçeneği |
| `BLFTACENTAKODU` | bigint |  | Bağlı kaydın numarası (`OTEL_ACENTA.BLKODU`) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLACENTAKODU` | [`OTEL_ACENTA`](#otel_acenta) | BLKODU ile eşleşir |
| `BLFTACENTAKODU` | [`OTEL_ACENTA`](#otel_acenta) | BLKODU ile eşleşir * |

## OTEL_TARIFE_MUSTERI

Tarifenin müşterileri

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `BLTARIFEKODU` | bigint |  | Bağlı kaydın numarası (`OTEL_TARIFE.BLKODU`) |
| `BLMUSTERIKODU` | bigint |  | Bağlı kaydın numarası (`OTEL_MUSTERI.BLKODU`) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLTARIFEKODU` | [`OTEL_TARIFE`](#otel_tarife) | BLKODU ile eşleşir |
| `BLMUSTERIKODU` | [`OTEL_MUSTERI`](#otel_musteri) | BLKODU ile eşleşir * |

## OTEL_PANSIYON_KONSEPT

Pansiyon ve konsept tanımları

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
| `INDIRIM_ARTIS` | smallint |  | İndirim veya artış ayrımı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLREZERVASYONKODU` | [`OTEL_REZERVASYON`](#otel_rezervasyon) | BLKODU ile eşleşir |

## OTEL_PANSIYON_KONSEPT_STOK

Konsepte dahil stoklar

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
| `BLPKKODU` | bigint |  | Bağlı kaydın numarası (`OTEL_PANSIYON_KONSEPT.BLKODU`) |
| `BLSTOKKODU` | bigint |  | Bağlı kaydın numarası (`STOK.BLKODU`) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLSTOKKODU` | [`STOK`](01-stok-kart.md#stok) | BLKODU ile eşleşir * |
| `BLPKKODU` | [`OTEL_PANSIYON_KONSEPT`](#otel_pansiyon_konsept) | BLKODU ile eşleşir * |

## OTEL_HESAP_DEPARTMAN

Hesap departmanları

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
| `GMHESAPKODU` | varchar | 30 | Genel muhasebe hesap kodu |
| `ODEMETURU` | smallint |  | Ödeme türü |
| `MUHTELIF_GELIR` | smallint |  | Muhtelif gelir seçeneği |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLBNHSKODU` | [`BANKA_HESAP`](10-kasa-banka.md#banka_hesap) | BLKODU ile eşleşir |

## OTEL_DOVIZ_HAREKET

Otel döviz bozma işlemleri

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

Oda envanteri (minibar gibi)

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
| `BLBIRIMKODU` | bigint |  | Sorumlu birim tanımının numarası |
| `BLKATEGORIKODU` | bigint |  | Kategori tanımının numarası |
| `BLHESAPKODU` | bigint |  | Bağlı kaydın numarası (`OTEL_HESAP_DEPARTMAN.BLKODU`) |
| `ADETI` | integer |  | Adet |
| `HAZIRLANMA_ZAMANI` | integer |  | Hazırlanma süresi |
| `TOPLANMA_ZAMANI` | integer |  | Toplanma süresi |
| `REZERVASYON_ENVANTER` | smallint |  | Rezervasyon envanteri seçeneği |
| `ENVANTER_ADI` | varchar | 100 | Envanter adı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLHESAPKODU` | [`OTEL_HESAP_DEPARTMAN`](#otel_hesap_departman) | BLKODU ile eşleşir * |

## OTEL_ENVANTER_FIYAT

Envanter fiyatları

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
| `BLFIYATGRUPKODU` | bigint |  | Fiyat grubu tanımının numarası |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLENVANTERKODU` | [`OTEL_ENVANTER`](#otel_envanter) | BLKODU ile eşleşir |

## OTEL_ENVANTER_HAREKET

Envanter hareketleri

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
| `BLHESAPKODU` | bigint |  | Bağlı kaydın numarası (`OTEL_HESAP_DEPARTMAN.BLKODU`) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLENVANTERKODU` | [`OTEL_ENVANTER`](#otel_envanter) | BLKODU ile eşleşir |
| `BLHESAPKODU` | [`OTEL_HESAP_DEPARTMAN`](#otel_hesap_departman) | BLKODU ile eşleşir * |

## OTEL_ETKINLIK

Etkinlikler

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
| `HESAP_KODU` | blob |  | Hesap kodları |
| `ETKINLIK_ADI` | varchar | 100 | Etkinlik adı |
| `KAYDEDEN` | varchar | 20 | Kaydı açan kullanıcı |
| `DEGISTIREN` | varchar | 20 | Son değiştiren kullanıcı |
| `SUBE_KODU` | varchar | 30 | Şube kodu |
| `ACIKLAMA` | varchar | 500 | Açıklama |
| `BLMUSKODU` | bigint |  | Bağlı kaydın numarası (`OTEL_MUSTERI.BLKODU`) |
| `BLKONTAKMUSKODU` | bigint |  | Bağlı kaydın numarası (`OTEL_MUSTERI.BLKODU`) |
| `BLPERKODU` | bigint |  | Bağlı kaydın numarası (`OTEL_PERSONEL.BLKODU`) |
| `BLPAZAR_SGMKODU` | bigint |  | Pazar segmenti tanımının numarası |
| `BLKAYNAKKODU` | bigint |  | Kaynak tanımının numarası |
| `BLSTATUSKODU` | bigint |  | Durum tanımının numarası |
| `KATILIM_SAYISI` | integer |  | Katılımcı sayısı |
| `OPSIYON_TARIHI` | timestamp |  | Opsiyon tarihi |
| `KONTRAT_TARIHI` | timestamp |  | Kontrat tarihi |
| `KESIN_TARIH` | timestamp |  | Kesinleşme tarihi |
| `BLETKTIPKODU` | bigint |  | Etkinlik tipi tanımının numarası |
| `KONTROL_EDILDI` | smallint |  | Kontrol edilme durumu |
| `KONTRAT_NUMARASI` | varchar | 40 | Kontrat numarası |
| `TAMAMLANDI` | smallint |  | Tamamlanma durumu |
| `BANKET_ADI_SOYADI` | varchar | 101 | Banket sorumlusunun adı soyadı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLACENTAKODU` | [`OTEL_ACENTA`](#otel_acenta) | BLKODU ile eşleşir |
| `BLMUSKODU` | [`OTEL_MUSTERI`](#otel_musteri) | BLKODU ile eşleşir * |
| `BLPERKODU` | [`OTEL_PERSONEL`](#otel_personel) | BLKODU ile eşleşir * |
| `BLKONTAKMUSKODU` | [`OTEL_MUSTERI`](#otel_musteri) | BLKODU ile eşleşir * |

## OTEL_GOREVLER

Görev tanımları

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `DURUM` | smallint |  | Durum |
| `ACIKLAMA` | varchar | 100 | Açıklama |
| `MAKSIMUM_KREDI` | double precision |  | En yüksek kredi |
| `BLGOREVATAMAKODU` | bigint |  | Bağlı kaydın numarası (`OTEL_GOREV_ATAMA.BLKODU`) |
| `BLPERSONELKODU` | bigint |  | Bağlı kaydın numarası (`OTEL_PERSONEL.BLKODU`) |
| `GOREVNO` | integer |  | Görev numarası |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLGOREVATAMAKODU` | [`OTEL_GOREV_ATAMA`](#otel_gorev_atama) | BLKODU ile eşleşir * |
| `BLPERSONELKODU` | [`OTEL_PERSONEL`](#otel_personel) | BLKODU ile eşleşir * |

## OTEL_GOREVHR

Görev hareketleri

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
| `BLGOREVATAMAKODU` | bigint |  | Bağlı kaydın numarası (`OTEL_GOREV_ATAMA.BLKODU`) |
| `BLGOREVKODU` | bigint |  | Bağlı kaydın numarası (`OTEL_GOREVLER.BLKODU`) |
| `BLGOREVTANIMKODU` | integer |  | Görev tanımının numarası |
| `GOREVTANIM` | varchar | 10 | Görev tanımı |
| `BLOKELI` | smallint |  | Oda bloke durumu |
| `ARIZALI` | smallint |  | Arızalı olma durumu |
| `ARRIVAL` | smallint |  | Giriş yapacak oda durumu |
| `STAYOVER` | smallint |  | Konaklamaya devam eden oda durumu |
| `REZ_CIKISTARIHI` | timestamp |  | Rezervasyonun çıkış tarihi |
| `REZ_DURUMU` | varchar | 20 | Rezervasyonun durumu |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLODAKODU` | [`OTEL_ODA`](#otel_oda) | BLKODU ile eşleşir |
| `BLREZERVASYONKODU` | [`OTEL_REZERVASYON`](#otel_rezervasyon) | BLKODU ile eşleşir |
| `BLGOREVATAMAKODU` | [`OTEL_GOREV_ATAMA`](#otel_gorev_atama) | BLKODU ile eşleşir * |
| `BLGOREVKODU` | [`OTEL_GOREVLER`](#otel_gorevler) | BLKODU ile eşleşir * |

## OTEL_GOREV_ATAMA

Personele görev atamaları

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `TARIHI` | timestamp |  | Tarih |
| `KAYDEDEN` | varchar | 20 | Kaydı açan kullanıcı |
| `KAYITTARIHI` | timestamp |  | Kayıt zamanı |
| `OTOGOREV` | smallint |  | Otomatik görev seçeneği |

## OTEL_GOREV_SABLON

Görev şablonları

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `ADI` | varchar | 50 | Ad |
| `SABLON` | blob |  | Şablon içeriği |

## OTEL_KAPIKILIT

Kapı kilit kayıtları

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `DURUMU` | smallint |  | Durum |
| `ENTEGRASYON` | varchar | 500 | Hareketi oluşturan modülün bağlantı bilgisi |
| `BLREZKODU` | bigint |  | Bağlı kaydın numarası (`OTEL_REZERVASYON.BLKODU`) |
| `KILIT_TUR` | smallint |  | Kilit türü |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLREZKODU` | [`OTEL_REZERVASYON`](#otel_rezervasyon) | BLKODU ile eşleşir * |

## OTEL_KAYIP_ESYA

Kayıp eşya kayıtları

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
| `KAYIP_BULUNAN` | smallint |  | Kayıp veya bulunan ayrımı |
| `ESYA` | varchar | 50 | Eşya |
| `MEKAN` | varchar | 200 | Mekân |
| `TESLIMALAN` | varchar | 50 | Teslim alan |
| `TESLIMTARIHI` | timestamp |  | Teslim tarihi |

## OTEL_KIMBIL

Kimlik bildirim fişleri

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `TURU` | smallint |  | Tür |
| `SUBE_KODU` | varchar | 30 | Şube kodu |
| `TESISKODU` | varchar | 25 | Tesis kodu |
| `TESISPWD` | varchar | 25 | Tesis şifresi |

## OTEL_KIMBILHR

Kimlik bildiriminin satırları

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `ISLEM_TARIHI` | timestamp |  | İşlem tarihi |
| `SUBE_KODU` | varchar | 30 | Şube kodu |

## OTEL_MESAJ

Müşteri mesajları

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
| `BLRZKODU` | bigint |  | Bağlı kaydın numarası (`OTEL_REZERVASYON.BLKODU`) |
| `MESAJYERI` | smallint |  | Mesajın yeri |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLRZKODU` | [`OTEL_REZERVASYON`](#otel_rezervasyon) | BLKODU ile eşleşir * |

## OTEL_PERSONEL

Otel personeli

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
| `DAHILI` | varchar | 10 | Dahili numara |
| `CALISMA_PAZAR` | smallint |  | Pazar günü çalışma seçeneği |
| `CALISMA_PAZARTESI` | smallint |  | Pazartesi günü çalışma seçeneği |
| `CALISMA_SALI` | smallint |  | Salı günü çalışma seçeneği |
| `CALISMA_CARSAMBA` | smallint |  | Çarşamba günü çalışma seçeneği |
| `CALISMA_PERSEMBE` | smallint |  | Perşembe günü çalışma seçeneği |
| `CALISMA_CUMA` | smallint |  | Cuma günü çalışma seçeneği |
| `CALISMA_CUMARTESI` | smallint |  | Cumartesi günü çalışma seçeneği |

## OTEL_SALON

Salonlar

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
| `BLHESAPKODU` | bigint |  | Bağlı kaydın numarası (`OTEL_HESAP_DEPARTMAN.BLKODU`) |
| `BLKULLANIMKODU` | bigint |  | Kullanım şekli tanımının numarası |
| `BLKAPASITEKODU` | bigint |  | Kapasite tanımının numarası |
| `BOLUNEBILIR_SALON` | blob |  | Bölünebilen salonlar |
| `BLANASALONKODU` | bigint |  | Ana salonun kayıt numarası |
| `PAYLASILABILIR` | smallint |  | Paylaşılabilir olma seçeneği |
| `SALON_TOPLAM_BUYUKLUK` | integer |  | Salonun toplam büyüklüğü |
| `KAPI_SAYISI` | integer |  | Kapı sayısı |
| `KAPI_MAX_YUKSEKLIK` | integer |  | En yüksek kapının yüksekliği |
| `KAPI_MIN_YUKSEKLIK` | integer |  | En alçak kapının yüksekliği |
| `KAPI_MAX_GENISLIK` | integer |  | En geniş kapının genişliği |
| `KAPI_MIN_GENISLIK` | integer |  | En dar kapının genişliği |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLHESAPKODU` | [`OTEL_HESAP_DEPARTMAN`](#otel_hesap_departman) | BLKODU ile eşleşir * |

## OTEL_SALONHR

Salon kullanım hareketleri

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
| `BLETKINLIKKODU` | bigint |  | Bağlı kaydın numarası (`OTEL_ETKINLIK.BLKODU`) |
| `BLOTURMADUZENI` | bigint |  | Oturma düzeni tanımının numarası |
| `BLFIYATKODU` | bigint |  | Bağlı kaydın numarası (`OTEL_SALON_FIYAT.BLKODU`) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLSALONKODU` | [`OTEL_SALON`](#otel_salon) | BLKODU ile eşleşir |
| `BLETKINLIKKODU` | [`OTEL_ETKINLIK`](#otel_etkinlik) | BLKODU ile eşleşir * |
| `BLFIYATKODU` | [`OTEL_SALON_FIYAT`](#otel_salon_fiyat) | BLKODU ile eşleşir * |

## OTEL_SALON_BAKIM

Salon bakım kayıtları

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

Salon düzenleri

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
| `BLOTURMADUZENIKODU` | bigint |  | Oturma düzeni tanımının numarası |
| `HAZIRLANMA_ZAMANI` | integer |  | Hazırlanma süresi |
| `TOPLANMA_ZAMANI` | integer |  | Toplanma süresi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLSALONKODU` | [`OTEL_SALON`](#otel_salon) | BLKODU ile eşleşir |

## OTEL_SALON_FIYAT

Salon fiyatları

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
| `BLFIYATGRUPKODU` | bigint |  | Fiyat grubu tanımının numarası |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLSALONKODU` | [`OTEL_SALON`](#otel_salon) | BLKODU ile eşleşir |

## OTEL_SALON_ILETISIM

Salon iletişim bilgileri

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `BLSALONKODU` | bigint |  | Bağlı kaydın numarası (`OTEL_SALON.BLKODU`) |
| `NUMARA` | varchar | 30 | Numara |
| `BLILETISIMTURUKODU` | smallint |  | İletişim türü tanımının numarası |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLSALONKODU` | [`OTEL_SALON`](#otel_salon) | BLKODU ile eşleşir |

## OTEL_SANTRAL

Santral görüşme kayıtları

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
| `KAYITNO` | varchar | 5 | Kayıt numarası |
| `TOPLAMSURE` | integer |  | Toplam süre |
| `DAHILI1` | varchar | 10 | 1. dahili numara |
| `DAHILI2` | varchar | 10 | 2. dahili numara |
| `HAT` | varchar | 3 | Hat |
| `KONTUR` | integer |  | Kontör |
| `TOPLAMUCRET` | double precision |  | Toplam ücret |
| `ODANO` | varchar | 25 | Oda numarası |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLREZERVASYONKODU` | [`OTEL_REZERVASYON`](#otel_rezervasyon) | BLKODU ile eşleşir |

## OTEL_SERVIS

Otel servis (transfer) kayıtları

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
| `BLPERKODU` | bigint |  | Bağlı kaydın numarası (`OTEL_PERSONEL.BLKODU`) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLPERKODU` | [`OTEL_PERSONEL`](#otel_personel) | BLKODU ile eşleşir * |

## OTEL_SIKAYET

Şikâyet kayıtları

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
| `COZUMTARIHI` | timestamp |  | Çözüm tarihi |
| `COZUMLEYEN` | varchar | 50 | Çözen kişi |

## OTEL_UYANDIRMA

Uyandırma kayıtları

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
| `UYANDIRMA_ZAMANI` | timestamp |  | Uyandırma zamanı |

## OTEL_YEMEK_HIZMET

Yemek hizmeti kayıtları

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `KISI_SAYISI` | integer |  | Kişi sayısı |
| `HIZMET_TARIHI` | timestamp |  | Hizmet tarihi |
| `HIZMET` | varchar | 50 | Hizmet |
| `SUBE_KODU` | varchar | 30 | Şube kodu |
| `BLRZKODU` | bigint |  | Bağlı kaydın numarası (`OTEL_REZERVASYON.BLKODU`) |
| `BLHIZKODU` | bigint |  | Hizmet kaydının numarası |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLRZKODU` | [`OTEL_REZERVASYON`](#otel_rezervasyon) | BLKODU ile eşleşir * |

## OTEL_LOG

Otel işlem günlüğü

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
| `ESKI_ODA_ADI` | varchar | 25 | Eski oda adı * |
| `PRIMARYKEY_VALUE` | bigint |  | Kaydın birincil anahtar değeri |
| `BLREZKODU` | bigint |  | Bağlı kaydın numarası (`OTEL_REZERVASYON.BLKODU`) |
| `LOGTURU` | smallint |  | Log türü |
| `TRS_ACIKLAMASI` | varchar | 250 | Transfer açıklaması |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLREZKODU` | [`OTEL_REZERVASYON`](#otel_rezervasyon) | BLKODU ile eşleşir * |

## OTEL_AYAR

Otel ayarları

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `GIRISSAAT` | timestamp |  | Giriş saati |
| `CIKISSAAT` | timestamp |  | Çıkış saati |
| `OTEL_TARIHI` | timestamp |  | Otelin iş günü |
| `STDPANSIYON` | integer |  | Standart pansiyon |
| `ALIS_SATIS` | smallint |  | Alış veya satış ayrımı |
| `KDV_KONAKLAMA` | double precision |  | Konaklama KDV oranı |
| `KDV_EKSTRA` | double precision |  | Ekstra KDV oranı |
| `TESISKODU` | varchar | 50 | Tesis kodu |
| `STDODATIPI` | varchar | 100 | Standart oda tipi |
| `RZVOTOMATIKUZAT` | smallint |  | Rezervasyonu otomatik uzatma seçeneği |
| `HESAPKODU_100` | varchar | 30 | 100 hesabının kodu |
| `HESAPKODU_120` | varchar | 30 | 120 hesabının kodu |
| `HESAPKODU_130` | varchar | 30 | 130 hesabının kodu |
| `HESAPKODU_IPTALNOSHOW` | varchar | 30 | İptal ve gelmeme gelirinin hesap kodu |
| `KONTURUCRET` | double precision |  | Kontör ücreti |
| `PANSIYONSISTEMI` | smallint |  | Pansiyon sistemi |
| `WOLVOXESLEME_OTELMUSTERI` | varchar | 30 | Eşleştirmede kullanılan otel müşterisi alanı |
| `WOLVOXESLEME_WOLVOXCARI` | varchar | 30 | Eşleştirmede kullanılan Wolvox cari alanı |
| `HESAPKODU_OTELMUSTERI_ALIS` | varchar | 30 | Otel müşterisi alış hesap kodu |
| `HESAPKODU_OTELMUSTERI` | varchar | 30 | Otel müşterisi hesap kodu |
| `MUSTERI_KAYIT_ZORUNLU_ALAN` | smallint |  | Müşteri kaydında zorunlu alan seçeneği |
| `VRS_KASA_ADI` | varchar | 24 | Varsayılan kasa adı |
| `VRS_BANKA_BLKODU` | bigint |  | Bağlı kaydın numarası (`BANKA_HESAP.BLKODU`) |
| `VRS_POS_ADI` | varchar | 15 | Varsayılan POS adı |
| `VRS_BANKA_ADI` | varchar | 70 | Varsayılan banka adı |
| `KALE_KILIT_SISTEMI` | smallint |  | Kale kilit sistemi seçeneği |
| `KALE_KILIT_TREND_HOST` | varchar | 20 | Kale Trend kilit sunucusu |
| `KALE_KILIT_TREND_PORT` | varchar | 10 | Kale Trend kilit bağlantı noktası |
| `KALE_KILIT_TREND_TERMINAL` | varchar | 10 | Kale Trend kilit terminali |
| `RZV_MUSTERI_OLUSTUR` | smallint |  | Rezervasyonda müşteri oluşturma seçeneği |
| `RZV_MUSTERI_GRUBU` | varchar | 35 | Rezervasyon müşterisinin grubu |
| `CALISMA_SISTEMI` | smallint |  | Çalışma sistemi |
| `ARTIN_AKTIF` | smallint |  | Artin sistemi aktiflik seçeneği |
| `ARTIN_KONTROL` | smallint |  | Artin sistemi kontrol seçeneği |
| `ARTIN_SERVER` | varchar | 50 | Artin sunucusu |
| `ARTIN_DATABASE` | varchar | 500 | Artin veritabanı |
| `ARTIN_DB_USERNAME` | varchar | 50 | Artin veritabanı kullanıcı adı |
| `ARTIN_DB_USERPASS` | varchar | 50 | Artin veritabanı şifresi |
| `HESAPKODU_131` | varchar | 30 | 131 hesabının kodu |
| `UYARI_FATURA` | smallint |  | Fatura uyarısı seçeneği |
| `LOG_EKLEME` | smallint |  | Eklemeleri loglama seçeneği |
| `LOG_SILME` | smallint |  | Silmeleri loglama seçeneği |
| `LOG_DEGISTIRME` | smallint |  | Değişiklikleri loglama seçeneği |
| `LOG_TEK_ALAN` | smallint |  | Alan bazında loglama seçeneği |
| `LOG_TABLO` | blob |  | Loglanan tablolar |
| `UYARI_DOGUMGUNU` | smallint |  | Doğum günü uyarısı seçeneği |
| `UYARI_EVLILIKGUNU` | smallint |  | Evlilik yıl dönümü uyarısı seçeneği |
| `KISI_TC_ZORUNLU_ALAN` | blob |  | T.C. vatandaşı için zorunlu alanlar |
| `KISI_ZORUNLU_ALAN` | blob |  | Kişi kaydında zorunlu alanlar |
| `RZV_KISI_HESAP` | smallint |  | Rezervasyonda kişi hesabı seçeneği |
| `ACENTA_SOZLESME_UYARI` | smallint |  | Acenta sözleşmesi uyarısı seçeneği |
| `ACENTA_SOZLESME_UYARI_GUN` | smallint |  | Acenta sözleşmesi uyarısının gün sayısı |
| `KARALISTE_BELIRT` | smallint |  | Kara listeyi belirtme seçeneği |
| `SORUNLU_BELIRT` | smallint |  | Sorunlu müşteriyi belirtme seçeneği |
| `ODAKONAKLAMA_KODU` | double precision |  | Oda konaklama hesabının kodu |
| `ODAKAHVALTI_KODU` | double precision |  | Oda kahvaltı hesabının kodu |
| `VRS_RZV_KONTRAT` | bigint |  | Rezervasyonda varsayılan kontrat |
| `VRS_BANKA` | blob |  | Varsayılan banka bilgisi |
| `REZMUSTERIKAYIT` | smallint |  | Rezervasyonda müşteri kaydı seçeneği |
| `MUKERER_ENGELLE` | smallint |  | Mükerrer kaydı engelleme seçeneği |
| `REZ_FIYAT_DUZENLE` | smallint |  | Rezervasyon fiyatını düzenleme seçeneği |
| `ROOMPOSTONAY` | smallint |  | Odaya hesap yazmada onay seçeneği |
| `OTOMATIK_KIRLIYE_AL` | smallint |  | Odayı otomatik kirliye alma seçeneği |
| `CHECKIN_SADECE_TEMIZ_ODA` | smallint |  | Yalnızca temiz odaya giriş yapma seçeneği |
| `OTO_VOUCHER_NO` | smallint |  | Voucher numarasını otomatik verme seçeneği |
| `VRS_RZV_ACENTA` | bigint |  | Rezervasyonda varsayılan acenta |
| `KONAKLAMA_VERGISI_KULLAN` | smallint |  | Konaklama vergisi kullanma seçeneği |
| `KONAKLAMA_VERGI_ORANI` | double precision |  | Konaklama vergisi oranı |
| `KONAKLAMA_VERGI_HESAPKODU` | varchar | 30 | Konaklama vergisi hesap kodu |
| `ETKINLIK_SALON_UYARI` | smallint |  | Etkinlik salonu uyarısı seçeneği |
| `EFATURAOTOGONDERIM` | smallint |  | e-Faturayı otomatik gönderme seçeneği |
| `VOUCHER_ENGELLE` | smallint |  | Voucher engelleme seçeneği |
| `KONAKLAMA_UCRET_DAHIL` | smallint |  | Konaklama vergisinin ücrete dahil olma seçeneği |
| `KONAKLAMA_VERGI_HESAPKODU_ALIS` | varchar | 30 | Konaklama vergisi alış hesap kodu |
| `FOLIOHR_OTO_YAZDIR` | smallint |  | Folyo hareketini otomatik yazdırma seçeneği |
| `AKBS_OTO_AKTIF` | smallint |  | AKBS bildirimini otomatik yapma seçeneği |
| `FATURA_NOT_ODEMETURLERI` | smallint |  | Fatura notuna ödeme türlerini yazma seçeneği |
| `OTO_MAKBUZ_NO` | smallint |  | Makbuz numarasını otomatik verme seçeneği |
| `ODA_KARTI_AC` | smallint |  | Oda kartı açma seçeneği |
| `ODAOGLENYEMEK_KODU` | double precision |  | Oda öğle yemeği hesabının kodu |
| `ODAAKSAMYEMEK_KODU` | double precision |  | Oda akşam yemeği hesabının kodu |
| `BANKETGELIRI_KODU` | double precision |  | Banket geliri hesabının kodu |
| `FISABC_KULLAN` | smallint |  | Açıklaması bilinmiyor |
| `NOSHOW_AKTIF_FOLIO` | smallint |  | Gelmeyen misafirde folyoyu açık tutma seçeneği |
| `HITAP_TANIM_KULLAN` | smallint |  | Hitap tanımlarını kullanma seçeneği |
| `MISAFIR_KULLAN` | smallint |  | Misafir kaydı kullanma seçeneği |
| `ODEMESIZ_FATURA_KULLAN` | smallint |  | Ödemesiz faturaya izin verme seçeneği |
| `VRS_MUSTERI` | bigint |  | Varsayılan müşteri |
| `VRS_MUSTERI_ADI` | varchar | 250 | Varsayılan müşterinin adı |
| `ODEMESIZ_CHECKOUT_KULLAN` | smallint |  | Ödemesiz çıkışa izin verme seçeneği |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `VRS_BANKA_BLKODU` | [`BANKA_HESAP`](10-kasa-banka.md#banka_hesap) | BLKODU ile eşleşir * |

## OTEL_VARSAYILAN

Otel varsayılan kasa, banka ve müşteri tanımları

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `VRS_KASA_ADI` | varchar | 24 | Varsayılan kasa adı |
| `VRS_BANKA_ADI` | varchar | 70 | Varsayılan banka adı |
| `VRS_POS_ADI` | varchar | 15 | Varsayılan POS adı |
| `VRS_BANKA_BLKODU` | bigint |  | Bağlı kaydın numarası (`BANKA_HESAP.BLKODU`) |
| `SUBE_KODU` | varchar | 30 | Şube kodu |
| `VRS_MUSTERI` | bigint |  | Varsayılan müşteri |
| `VRS_MUSTERI_ADI` | varchar | 250 | Varsayılan müşterinin adı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `VRS_BANKA_BLKODU` | [`BANKA_HESAP`](10-kasa-banka.md#banka_hesap) | BLKODU ile eşleşir * |

## OTEL_GENEL

Otel genel tanımları (pansiyon, renk, görev gibi)

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `TANIM` | varchar | 100 | Tanım |
| `ACIKLAMA` | varchar | 100 | Açıklama |
| `KOD` | varchar | 10 | Kod |
| `TIP` | varchar | 30 | Tip |
| `SUBE_KODU` | varchar | 30 | Şube kodu |
| `HRUNNER_ODAKODU` | varchar | 30 | HRunner sistemindeki oda kodu |
| `RENK_KODU` | integer |  | Renk kodu |
| `SABAH_FREE` | smallint |  | Sabah yemeği ücretsiz seçeneği |
| `OGLEN_FREE` | smallint |  | Öğle yemeği ücretsiz seçeneği |
| `AKSAM_FREE` | smallint |  | Akşam yemeği ücretsiz seçeneği |
| `PANTURU_UCRET` | double precision |  | Pansiyon türünün ücreti |
| `PANTURU_ODAUCRET` | double precision |  | Pansiyon türünde oda ücreti |
| `PANTURU_SABAHUCRET` | double precision |  | Pansiyon türünde sabah yemeği ücreti |
| `PANTURU_OGLENUCRET` | double precision |  | Pansiyon türünde öğle yemeği ücreti |
| `PANTURU_AKSAMUCRET` | double precision |  | Pansiyon türünde akşam yemeği ücreti |
| `GOREV_KREDI` | double precision |  | Görev kredisi |

## OTEL_AKBS

AKBS konaklama bildirimleri

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `BLREZERVASYONKODU` | bigint |  | Bağlı kaydın numarası (`OTEL_REZERVASYON.BLKODU`) |
| `ODA_NO` | varchar | 25 | Oda numarası |
| `TC_NO` | varchar | 11 | T.C. kimlik numarası |
| `BELGE_NO` | varchar | 20 | Kimlik veya pasaport belge numarası |
| `ADI` | varchar | 50 | Adı |
| `SOYADI` | varchar | 50 | Soyadı |
| `BABA_ADI` | varchar | 20 | Baba adı |
| `ANNE_ADI` | varchar | 20 | Ana adı |
| `DOGUM_TARIHI` | timestamp |  | Doğum tarihi |
| `DOGUM_YERI` | varchar | 20 | Doğum yeri |
| `CINSIYET` | smallint |  | Cinsiyet |
| `GIRIS_TARIHI` | timestamp |  | Giriş tarihi |
| `CIKIS_TARIHI` | timestamp |  | Çıkış tarihi |
| `ULKE_KODU` | varchar | 20 | Ülke kodu |
| `PLAKA` | varchar | 10 | Araç plakası |
| `SUBE_KODU` | varchar | 30 | Şube kodu |
| `MEDENI_HALI` | smallint |  | Medeni hali |
| `ISLEM_ZAMANI` | timestamp |  | İşlem zamanı |
| `ISLEM_TURU` | smallint |  | İşlem türü |
| `ISLEM_SONUC` | smallint |  | İşlem sonucu |
| `ISLEM_MESAJ` | varchar | 500 | İşlemden dönen mesaj |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLREZERVASYONKODU` | [`OTEL_REZERVASYON`](#otel_rezervasyon) | BLKODU ile eşleşir * |

## OTEL_ADISYONHR

Rezervasyon ile adisyon bağlantıları

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `BLREZERVASYONKODU` | bigint |  | Bağlı kaydın numarası (`OTEL_REZERVASYON.BLKODU`) |
| `BLADISYONKODU` | bigint |  | Bağlı kaydın numarası (`ADISYONFIS.BLKODU`) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLREZERVASYONKODU` | [`OTEL_REZERVASYON`](#otel_rezervasyon) | BLKODU ile eşleşir * |
| `BLADISYONKODU` | [`ADISYONFIS`](17-restoran.md#adisyonfis) | BLKODU ile eşleşir * |

## OTEL_DEPHABER_HR

Departman haberleşme mesajları

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `DEPARTMAN` | bigint |  | Departman |
| `AKTIF` | smallint |  | Aktif mi? (1 aktif, 0 pasif) |
| `KAYIT_TARIHI` | timestamp |  | Kayıt zamanı |
| `DEGISTIRME_TARIHI` | timestamp |  | Son değişiklik zamanı |
| `MESAJ` | varchar | 500 | Mesaj |
| `KAYDEDEN` | varchar | 20 | Kaydı açan kullanıcı |
| `DEGISTIREN` | varchar | 20 | Son değiştiren kullanıcı |
| `SUBE_KODU` | varchar | 30 | Şube kodu |

## OTEL_DEPHABER_TANIM

Departman haberleşme tanımları

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `BLPERKODU` | bigint |  | Bağlı kaydın numarası (`OTEL_PERSONEL.BLKODU`) |
| `DEPARTMAN` | blob |  | Departmanlar |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLPERKODU` | [`OTEL_PERSONEL`](#otel_personel) | BLKODU ile eşleşir * |

## OTEL_KONUMLANDIRICI

Rezervasyonun konum kayıtları

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `BLRZKODU` | bigint |  | Bağlı kaydın numarası (`OTEL_REZERVASYON.BLKODU`) |
| `CIKIS_TARIHI` | timestamp |  | Çıkış tarihi |
| `GIRIS_TARIHI` | timestamp |  | Giriş tarihi |
| `KONUM` | varchar | 50 | Konum |
| `SUBE_KODU` | varchar | 30 | Şube kodu |
| `KAYDEDEN` | varchar | 20 | Kaydı açan kullanıcı |
| `KAYIT_TARIHI` | timestamp |  | Kayıt zamanı |
| `DEGISTIREN` | varchar | 20 | Son değiştiren kullanıcı |
| `DEGISTIRME_TARIHI` | timestamp |  | Son değişiklik zamanı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLRZKODU` | [`OTEL_REZERVASYON`](#otel_rezervasyon) | BLKODU ile eşleşir * |

## OTEL_SANTRAL_AYAR

Otel santral ayarları

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `SANTRAL_AKTIF` | smallint |  | Santralin aktiflik durumu |
| `SANTRAL_KONTROL` | smallint |  | Santral kontrol seçeneği |
| `SANTRAL_TUR` | integer |  | Santral türü |
| `SUBE_KODU` | varchar | 30 | Şube kodu |
| `SANTRAL_SERVER` | varchar | 50 | Santral sunucusu |
| `SANTRAL_DATABASE` | varchar | 500 | Santral veritabanı |
| `SANTRAL_DB_USERNAME` | varchar | 50 | Santral veritabanı kullanıcı adı |
| `SANTRAL_DB_USERPASS` | varchar | 50 | Santral veritabanı şifresi |
