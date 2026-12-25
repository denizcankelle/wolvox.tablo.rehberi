# Fiyat, İskonto ve Kampanya Modülü

[← Ana sayfa](../README.md) · 22 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`STOK_FIYAT`](#stok_fiyat) | Stok fiyatları (alış ve satış) | 17 |
| [`STOK_FIYAT_TANIM`](#stok_fiyat_tanim) | Fiyat tanımları (fiyat 1, fiyat 2 gibi) | 4 |
| [`STOK_FIYAT_LISTE`](#stok_fiyat_liste) | Tarihli fiyat listeleri | 50 |
| [`STOK_FIYAT_LISTE_DT`](#stok_fiyat_liste_dt) | Fiyat listesinin stok satırları | 18 |
| [`STOK_FIYAT_LISTE_VARSAYILAN`](#stok_fiyat_liste_varsayilan) | Varsayılan fiyat listesi seçimleri | 9 |
| [`STOK_FIYAT_DEGISIM_LOG`](#stok_fiyat_degisim_log) | Fiyat değişikliği geçmişi | 9 |
| [`STOK_ISKONTO`](#stok_iskonto) | İskonto tanımları | 17 |
| [`STOK_ISKONTO_DETAY`](#stok_iskonto_detay) | İskonto tanımının satırları | 15 |
| [`STOK_ISK_KIST`](#stok_isk_kist) | İskonto kısıtları | 18 |
| [`STOK_ISK_KIST_DETAY`](#stok_isk_kist_detay) | İskonto kısıtının satırları | 10 |
| [`KAMPANYA`](#kampanya) | Kampanya tanımları | 21 |
| [`KAMPANYA_MUSTERI`](#kampanya_musteri) | Kampanyanın geçerli olduğu müşteriler | 4 |
| [`PROMOSYON_TANIM`](#promosyon_tanim) | Promosyon tanımları | 45 |
| [`PROMOSYON_TANIM_URUN`](#promosyon_tanim_urun) | Promosyonda verilen ürünler | 13 |
| [`PROMOSYON_TANIM_SATIS_SART`](#promosyon_tanim_satis_sart) | Promosyonun satış şartları | 10 |
| [`PROMOSYON_SATIS`](#promosyon_satis) | Promosyon uygulanan satışlar | 7 |
| [`PROMOSYON_SATIS_DT`](#promosyon_satis_dt) | Promosyonlu satışın satırları | 5 |
| [`BONUS_TANIM`](#bonus_tanim) | Bonus (puan) tanımları | 14 |
| [`BONUS_TANIM_KADEME`](#bonus_tanim_kademe) | Bonus tanımının kademeleri | 5 |
| [`BONUSHR`](#bonushr) | Bonus kazanma ve harcama hareketleri | 18 |
| [`HEDIYE_KART`](#hediye_kart) | Hediye kartları | 14 |
| [`VADEORANLARI`](#vadeoranlari) | Vade farkı oranları | 6 |

## STOK_FIYAT

Stok fiyatları (alış ve satış)

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `BLSTKODU` | bigint |  | Bağlı kaydın numarası (`STOK.BLKODU`) |
| `TANIMI` | varchar | 20 | Tanım |
| `BARKODU` | varchar | 100 | Barkod |
| `HESAP` | varchar | 4 | Hesap |
| `BIRIMI` | varchar | 15 | Birim |
| `FIYATI` | double precision |  | Fiyat (KDV hariç) |
| `ALIS_SATIS` | smallint |  | Alış mı satış mı? (1 alış, 2 satış) |
| `KPB_MI` | smallint |  | Yerel para mı? (1 yerel para, 2 döviz) |
| `FIYAT_NO` | smallint |  | Fiyat numarası |
| `KAYNAK_FIYAT_TIPI` | smallint |  | Marjın hesaplandığı fiyatın tipi |
| `KAYNAK_FIYAT_INDEX` | smallint |  | Marjın hesaplandığı fiyatın numarası |
| `KAR_MARJI` | double precision |  | Kâr marjı |
| `ALIS_FIYATI_DEGISTI` | smallint |  | Alış fiyatı değişti mi? |
| `OFFLINE_GUID` | varchar | 40 | Çevrimdışı eşitleme kimliği |
| `FIYAT_DEG_TARIHI` | timestamp |  | Fiyatın değiştiği tarih |
| `SF_ETIKET_BASILACAK` | smallint |  | Etiket basılacak seçeneği |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLSTKODU` | [`STOK`](01-stok-kart.md#stok) | BLKODU ile eşleşir |

## STOK_FIYAT_TANIM

Fiyat tanımları (fiyat 1, fiyat 2 gibi)

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `TANIMI` | varchar | 20 | Tanım |
| `ALIS_SATIS` | smallint |  | Alış mı satış mı? (1 alış, 2 satış) |
| `FIYAT_NO` | smallint |  | Fiyat numarası |

## STOK_FIYAT_LISTE

Tarihli fiyat listeleri

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `FIYAT_TANIMI` | varchar | 50 | Fiyat tanımı |
| `ACIKLAMA` | varchar | 200 | Açıklama |
| `OZEL_KODU` | varchar | 20 | Özel kod |
| `HESAP` | varchar | 4 | Hesap |
| `SUBE_KODU` | varchar | 30 | Şube kodu |
| `GECERLI_SUBELER` | blob |  | Geçerli olduğu şubeler |
| `BSL_TARIHI` | timestamp |  | Başlangıç tarihi |
| `BTS_TARIHI` | timestamp |  | Bitiş tarihi |
| `CARI_GRUBU` | varchar | 35 | Cari ana grup |
| `CARI_ARA_GRUBU` | varchar | 35 | Cari ara grup |
| `CARI_ALT_GRUBU` | varchar | 35 | Cari alt grup |
| `CARI_ILI` | varchar | 25 | Cari ili |
| `DURUMU` | smallint |  | Durum |
| `CARI_ILCESI` | varchar | 25 | Cari ilçesi |
| `CARI_ULKESI` | varchar | 25 | Cari ülkesi |
| `CARI_OZEL_KODU1` | varchar | 25 | Cari özel kod 1 |
| `STOK_BAZINDA` | smallint |  | Stok bazında mı? |
| `STOK_GRUBU` | smallint |  | Stok ana grup |
| `STOK_ARA_GRUBU` | smallint |  | Stok ara grup |
| `STOK_ALT_GRUBU` | smallint |  | Stok alt grup |
| `STOK_MARKA` | smallint |  | Stok markası |
| `STOK_MODEL` | smallint |  | Stok modeli |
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
| `ALIS_FIYAT_NO` | smallint |  | Alış fiyat numarası |
| `CARI_ADRES_TANIMI` | varchar | 30 | Cari adres tanımı |
| `OFFLINE_GUID` | varchar | 40 | Çevrimdışı eşitleme kimliği |
| `CARI_BLKODU` | bigint |  | Bağlı kaydın numarası (`CARI.BLKODU`) |
| `PUANI` | integer |  | Puanı |
| `GUNLUK_LISTE` | smallint |  | Günlük liste seçeneği |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `CARI_BLKODU` | [`CARI`](04-cari.md#cari) | BLKODU ile eşleşir * |

## STOK_FIYAT_LISTE_DT

Fiyat listesinin stok satırları

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `BLMASKODU` | bigint |  | Bağlı olduğu üst kaydın numarası |
| `BLSTKODU` | bigint |  | Bağlı kaydın numarası (`STOK.BLKODU`) |
| `FIYATI` | double precision |  | Fiyat |
| `BIRIMI` | varchar | 15 | Birim |
| `GRUBU` | varchar | 35 | Ana grup |
| `ARA_GRUBU` | varchar | 35 | Ara grup |
| `ALT_GRUBU` | varchar | 35 | Alt grup |
| `MARKA` | varchar | 50 | Marka |
| `MODEL` | varchar | 50 | Model |
| `ALIS_FIYATI` | double precision |  | Alış fiyatı |
| `FIYAT_DEG_TARIHI` | timestamp |  | Fiyatın değiştiği tarih |
| `OFFLINE_GUID` | varchar | 40 | Çevrimdışı eşitleme kimliği |
| `VARYANT_KODU` | varchar | 50 | Varyant kodu |
| `VARYANT_ACIKLAMA` | varchar | 200 | Varyant açıklaması |
| `STOK_KODU` | varchar | 30 | Stok kodu |
| `STOK_ADI` | varchar | 250 | Stok adı |
| `KAR_ORANI` | double precision |  | Kâr oranı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLMASKODU` | [`STOK_FIYAT_LISTE`](#stok_fiyat_liste) | BLKODU ile eşleşir * |
| `BLSTKODU` | [`STOK`](01-stok-kart.md#stok) | BLKODU ile eşleşir |

## STOK_FIYAT_LISTE_VARSAYILAN

Varsayılan fiyat listesi seçimleri

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `SUBE_KODU` | varchar | 30 | Şube kodu |
| `HESAP` | varchar | 4 | Hesap |
| `OFFLINE_GUID` | varchar | 40 | Çevrimdışı eşitleme kimliği |
| `LISTE_INDEX` | smallint |  | Listenin sırası |
| `LISTE1_BLKODU` | bigint |  | Bağlı kaydın numarası (`STOK_FIYAT_LISTE.BLKODU`) |
| `LISTE2_BLKODU` | bigint |  | Bağlı kaydın numarası (`STOK_FIYAT_LISTE.BLKODU`) |
| `LISTE3_BLKODU` | bigint |  | Bağlı kaydın numarası (`STOK_FIYAT_LISTE.BLKODU`) |
| `LISTE4_BLKODU` | bigint |  | Bağlı kaydın numarası (`STOK_FIYAT_LISTE.BLKODU`) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `LISTE1_BLKODU` | [`STOK_FIYAT_LISTE`](#stok_fiyat_liste) | BLKODU ile eşleşir * |
| `LISTE2_BLKODU` | [`STOK_FIYAT_LISTE`](#stok_fiyat_liste) | BLKODU ile eşleşir * |
| `LISTE3_BLKODU` | [`STOK_FIYAT_LISTE`](#stok_fiyat_liste) | BLKODU ile eşleşir * |
| `LISTE4_BLKODU` | [`STOK_FIYAT_LISTE`](#stok_fiyat_liste) | BLKODU ile eşleşir * |

## STOK_FIYAT_DEGISIM_LOG

Fiyat değişikliği geçmişi

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `BLSTKODU` | bigint |  | Bağlı kaydın numarası (`STOK.BLKODU`) |
| `HESAP` | varchar | 4 | Hesap |
| `FIYATI` | double precision |  | Fiyat |
| `FIYAT_NO` | smallint |  | Fiyat numarası |
| `ALIS_SATIS` | smallint |  | Alış mı satış mı? (1 alış, 2 satış) |
| `KAYDEDEN` | varchar | 20 | Kaydı açan kullanıcı |
| `KAYIT_TARIHI` | timestamp |  | Kayıt zamanı |
| `BLGFDTKODU` | bigint |  | Bağlı kaydın numarası (`STOK_FIYAT_LISTE_DT.BLKODU`) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLSTKODU` | [`STOK`](01-stok-kart.md#stok) | BLKODU ile eşleşir |
| `BLGFDTKODU` | [`STOK_FIYAT_LISTE_DT`](#stok_fiyat_liste_dt) | BLKODU ile eşleşir |

## STOK_ISKONTO

İskonto tanımları

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `CARI_GRUBU` | varchar | 35 | Cari ana grup |
| `CARI_ARA_GRUBU` | varchar | 35 | Cari ara grup |
| `CARI_ALT_GRUBU` | varchar | 35 | Cari alt grup |
| `CARI_ILI` | varchar | 25 | Cari ili |
| `STOK_BAZINDA` | smallint |  | Stok bazında mı? |
| `STOK_GRUBU` | smallint |  | Stok ana grup |
| `STOK_ARA_GRUBU` | smallint |  | Stok ara grup |
| `STOK_ALT_GRUBU` | smallint |  | Stok alt grup |
| `STOK_MARKA` | smallint |  | Stok markası |
| `STOK_MODEL` | smallint |  | Stok modeli |
| `AKTIF` | smallint |  | Aktif mi? (1 aktif, 0 pasif) |
| `SIRALAMA` | smallint |  | Sıralama |
| `ACIKLAMA` | varchar | 100 | Açıklama |
| `BASLAMA_TARIHI` | timestamp |  | Başlangıç tarihi |
| `BITIS_TARIHI` | timestamp |  | Bitiş tarihi |
| `CARI_BLKODU` | bigint |  | Bağlı kaydın numarası (`CARI.BLKODU`) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `CARI_BLKODU` | [`CARI`](04-cari.md#cari) | BLKODU ile eşleşir * |

## STOK_ISKONTO_DETAY

İskonto tanımının satırları

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `BLMASKODU` | bigint |  | Bağlı olduğu üst kaydın numarası |
| `BLSTKODU` | bigint |  | Bağlı kaydın numarası (`STOK.BLKODU`) |
| `GRUBU` | varchar | 35 | Ana grup |
| `ARA_GRUBU` | varchar | 35 | Ara grup |
| `ALT_GRUBU` | varchar | 35 | Alt grup |
| `MARKA` | varchar | 50 | Marka |
| `MODEL` | varchar | 50 | Model |
| `ISKONTO_1` | double precision |  | İskonto 1 |
| `ISKONTO_2` | double precision |  | İskonto 2 |
| `ISKONTO_3` | double precision |  | İskonto 3 |
| `ISKONTO_STOK` | double precision |  | Stok iskontosu |
| `MIKTAR_BSL` | double precision |  | Başlangıç miktarı |
| `MIKTAR_BTS` | double precision |  | Bitiş miktarı |
| `VARYANT_KODU` | varchar | 50 | Varyant kodu |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLMASKODU` | [`STOK_ISKONTO`](#stok_iskonto) | BLKODU ile eşleşir * |
| `BLSTKODU` | [`STOK`](01-stok-kart.md#stok) | BLKODU ile eşleşir |

## STOK_ISK_KIST

İskonto kısıtları

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `PERSONEL` | varchar | 41 | Personel |
| `CARI_GRUBU` | varchar | 35 | Cari ana grup |
| `CARI_ARA_GRUBU` | varchar | 35 | Cari ara grup |
| `CARI_ALT_GRUBU` | varchar | 35 | Cari alt grup |
| `CARI_ILI` | varchar | 25 | Cari ili |
| `STOK_BAZINDA` | smallint |  | Stok bazında mı? |
| `STOK_GRUBU` | smallint |  | Stok ana grup |
| `STOK_ARA_GRUBU` | smallint |  | Stok ara grup |
| `STOK_ALT_GRUBU` | smallint |  | Stok alt grup |
| `STOK_MARKA` | smallint |  | Stok markası |
| `STOK_MODEL` | smallint |  | Stok modeli |
| `AKTIF` | smallint |  | Aktif mi? (1 aktif, 0 pasif) |
| `ISKONTO_ORANI` | double precision |  | İskonto oranı |
| `ACIKLAMA` | varchar | 100 | Açıklama |
| `BLPERSKODU` | bigint |  | Personel kaydının numarası |
| `CARI_BLKODU` | bigint |  | Bağlı kaydın numarası (`CARI.BLKODU`) |
| `ISKONTO_YONTEMI` | smallint |  | İskonto yöntemi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `CARI_BLKODU` | [`CARI`](04-cari.md#cari) | BLKODU ile eşleşir * |

## STOK_ISK_KIST_DETAY

İskonto kısıtının satırları

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `BLMASKODU` | bigint |  | Bağlı olduğu üst kaydın numarası |
| `BLSTKODU` | bigint |  | Bağlı kaydın numarası (`STOK.BLKODU`) |
| `GRUBU` | varchar | 35 | Ana grup |
| `ARA_GRUBU` | varchar | 35 | Ara grup |
| `ALT_GRUBU` | varchar | 35 | Alt grup |
| `MARKA` | varchar | 50 | Marka |
| `MODEL` | varchar | 50 | Model |
| `ISKONTO_ORANI` | double precision |  | İskonto oranı |
| `VARYANT_KODU` | varchar | 50 | Varyant kodu |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLMASKODU` | [`STOK_ISK_KIST`](#stok_isk_kist) | BLKODU ile eşleşir * |
| `BLSTKODU` | [`STOK`](01-stok-kart.md#stok) | BLKODU ile eşleşir |

## KAMPANYA

Kampanya tanımları

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `TIPI` | varchar | 50 | Tip |
| `DURUMU` | integer |  | Durum |
| `KAYITTARIHI` | timestamp |  | Kayıt zamanı |
| `BASLAMATARIHI` | timestamp |  | Başlangıç tarihi |
| `BITISTARIHI` | timestamp |  | Bitiş tarihi |
| `ACIKLAMA` | blob |  | Açıklama |
| `KAYDEDEN` | varchar | 20 | Kaydı açan kullanıcı |
| `DEGISTIREN` | varchar | 20 | Son değiştiren kullanıcı |
| `DEGISTIRME_TARIHI` | timestamp |  | Son değişiklik zamanı |
| `SUBE_KODU` | varchar | 30 | Şube kodu |
| `KAMPANYAKODU` | varchar | 30 | Kampanya kodu |
| `KAMPANYAADI` | varchar | 50 | Kampanya adı |
| `TAHMINIBUTCE` | double precision |  | Tahmini bütçe |
| `TAHMINIDONUS_ADET` | integer |  | Tahmini dönüş adedi |
| `TAHMINIDONUS_YUZDE` | integer |  | Tahmini dönüş yüzdesi |
| `TAHMINIGELIR` | double precision |  | Tahmini gelir |
| `GERCEKBUTCE` | double precision |  | Gerçekleşen bütçe |
| `GERCEKDONUS_ADET` | integer |  | Gerçekleşen dönüş adedi |
| `GERCEKDONUS_YUZDE` | integer |  | Gerçekleşen dönüş yüzdesi |
| `GERCEKGELIR` | double precision |  | Gerçekleşen gelir |

## KAMPANYA_MUSTERI

Kampanyanın geçerli olduğu müşteriler

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `BLKAMPANYAKODU` | bigint |  | Bağlı kaydın numarası (`KAMPANYA.BLKODU`) |
| `BLCRKODU` | bigint |  | Bağlı kaydın numarası (`CARI.BLKODU`) |
| `ULASILDI` | smallint |  | Müşteriye ulaşılma durumu |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLKAMPANYAKODU` | [`KAMPANYA`](#kampanya) | BLKODU ile eşleşir |
| `BLCRKODU` | [`CARI`](04-cari.md#cari) | BLKODU ile eşleşir |

## PROMOSYON_TANIM

Promosyon tanımları

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `TANIMI` | varchar | 100 | Tanım |
| `DURUMU` | smallint |  | Durum |
| `BASLAMA_TARIHI` | timestamp |  | Başlangıç tarihi |
| `BITIS_TARIHI` | timestamp |  | Bitiş tarihi |
| `GECERLI_SUBELER` | blob |  | Geçerli olduğu şubeler |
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
| `CARI_GRUBU` | varchar | 35 | Cari ana grup |
| `CARI_ARA_GRUBU` | varchar | 35 | Cari ara grup |
| `CARI_ALT_GRUBU` | varchar | 35 | Cari alt grup |
| `CARI_ULKESI` | varchar | 25 | Cari ülkesi |
| `CARI_ILI` | varchar | 25 | Cari ili |
| `CARI_ILCESI` | varchar | 25 | Cari ilçesi |
| `PROMOSYON_TIPI` | smallint |  | Promosyon tipi |
| `PROMOSYON_LIMITI` | double precision |  | Promosyon limiti |
| `PROMOSYON_MAX_MIKTAR` | double precision |  | En çok promosyon miktarı |
| `KAYIT_TARIHI` | timestamp |  | Kayıt zamanı |
| `KAYDEDEN` | varchar | 20 | Kaydı açan kullanıcı |
| `DEGISTIREN` | varchar | 20 | Son değiştiren kullanıcı |
| `DEGISTIRME_TARIHI` | timestamp |  | Son değişiklik zamanı |
| `SIRA_NO` | integer |  | Sıra numarası |
| `PROMOSYON_MAX_MIKTAR_2` | double precision |  | İkinci birimle en çok promosyon miktarı |
| `CARI_BLKODU` | bigint |  | Bağlı kaydın numarası (`CARI.BLKODU`) |
| `FARKLI_PROMOSYONLA_KULLANMA` | smallint |  | Başka promosyonla birlikte kullanma seçeneği |
| `IND_STOK_TIPI` | integer |  | İndirimdeki stok tipi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `CARI_BLKODU` | [`CARI`](04-cari.md#cari) | BLKODU ile eşleşir * |

## PROMOSYON_TANIM_URUN

Promosyonda verilen ürünler

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `BLMASKODU` | bigint |  | Bağlı olduğu üst kaydın numarası |
| `BLSTKODU` | bigint |  | Bağlı kaydın numarası (`STOK.BLKODU`) |
| `STOKKODU` | varchar | 30 | Stok kodu |
| `STOK_ADI` | varchar | 250 | Stok adı |
| `INDIRIM_ORANI` | double precision |  | İndirim oranı |
| `INDIRIM_TUTARI` | double precision |  | İndirim tutarı |
| `MARKASI` | varchar | 50 | Marka |
| `MODELI` | varchar | 50 | Model |
| `GRUP` | varchar | 35 | Grup |
| `ARA_GRUP` | varchar | 35 | Ara grup |
| `ALT_GRUP` | varchar | 35 | Alt grup |
| `FIYATI` | double precision |  | Fiyat |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLMASKODU` | [`PROMOSYON_TANIM`](#promosyon_tanim) | BLKODU ile eşleşir * |
| `BLSTKODU` | [`STOK`](01-stok-kart.md#stok) | BLKODU ile eşleşir |

## PROMOSYON_TANIM_SATIS_SART

Promosyonun satış şartları

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `BLMASKODU` | bigint |  | Bağlı olduğu üst kaydın numarası |
| `BLSTKODU` | bigint |  | Bağlı kaydın numarası (`STOK.BLKODU`) |
| `STOKKODU` | varchar | 30 | Stok kodu |
| `STOK_ADI` | varchar | 250 | Stok adı |
| `MARKASI` | varchar | 50 | Marka |
| `MODELI` | varchar | 50 | Model |
| `GRUP` | varchar | 35 | Grup |
| `ARA_GRUP` | varchar | 35 | Ara grup |
| `ALT_GRUP` | varchar | 35 | Alt grup |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLMASKODU` | [`PROMOSYON_TANIM`](#promosyon_tanim) | BLKODU ile eşleşir * |
| `BLSTKODU` | [`STOK`](01-stok-kart.md#stok) | BLKODU ile eşleşir |

## PROMOSYON_SATIS

Promosyon uygulanan satışlar

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `BAG_KODU` | varchar | 30 | Bağlantı kodu |
| `HARCANAN_ADET` | integer |  | Harcanan adet |
| `KALAN_ADET` | integer |  | Kalan adet |
| `INDIRIM_TUTARI` | double precision |  | İndirim tutarı |
| `BLPRMKODU` | bigint |  | Bağlı kaydın numarası (`PROMOSYON_TANIM.BLKODU`) |
| `KAZANILAN_ADET` | integer |  | Kazanılan adet |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLPRMKODU` | [`PROMOSYON_TANIM`](#promosyon_tanim) | BLKODU ile eşleşir * |

## PROMOSYON_SATIS_DT

Promosyonlu satışın satırları

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `BLMASKODU` | bigint |  | Bağlı olduğu üst kaydın numarası |
| `BLSTKODU` | bigint |  | Bağlı kaydın numarası (`STOK.BLKODU`) |
| `INDIRIM_TUTARI` | double precision |  | İndirim tutarı |
| `BLHRKODU` | bigint |  | Bağlı hareket satırının numarası |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLMASKODU` | [`PROMOSYON_SATIS`](#promosyon_satis) | BLKODU ile eşleşir * |
| `BLSTKODU` | [`STOK`](01-stok-kart.md#stok) | BLKODU ile eşleşir |

## BONUS_TANIM

Bonus (puan) tanımları

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `TANIMI` | varchar | 20 | Tanım |
| `ALT_LIMIT` | double precision |  | Alt limit |
| `UST_LIMIT` | double precision |  | Üst limit |
| `ODEME_LIMIT` | double precision |  | Ödeme limiti |
| `BONUS_TIPI` | smallint |  | Bonus tipi |
| `BONUS_TUTAR` | double precision |  | Bonus tutarı |
| `BONUS_ADET` | integer |  | Bonus adedi |
| `BONUS_YUZDE` | double precision |  | Bonus yüzdesi |
| `BASLANGIC_TARIHI` | timestamp |  | Başlangıç tarihi |
| `BITIS_TARIHI` | timestamp |  | Bitiş tarihi |
| `KPB_KARSILIGI` | double precision |  | Ana para birimindeki karşılığı |
| `DURUMU_C` | integer |  | Durum (diğer alanlardan hesaplanır) |
| `KUSURATLI_BONUS_MIKTARI` | double precision |  | Küsuratlı bonus miktarı |

## BONUS_TANIM_KADEME

Bonus tanımının kademeleri

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `BLMASKODU` | bigint |  | Bağlı olduğu üst kaydın numarası |
| `BSL_TUTAR` | double precision |  | Başlangıç tutarı |
| `BTS_TUTAR` | double precision |  | Bitiş tutarı |
| `BONUS_YUZDE` | double precision |  | Bonus yüzdesi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLMASKODU` | [`BONUS_TANIM`](#bonus_tanim) | BLKODU ile eşleşir * |

## BONUSHR

Bonus kazanma ve harcama hareketleri

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `BLCRKODU` | bigint |  | Bağlı kaydın numarası (`CARI.BLKODU`) |
| `BLCHKODU` | bigint |  | Bağlı kaydın numarası (`CARIHR.BLKODU`) |
| `TARIHI` | timestamp |  | Tarih |
| `BORC_TUTARI` | double precision |  | Borç tutarı |
| `ALACAK_TUTARI` | double precision |  | Alacak tutarı |
| `ACIKLAMA` | varchar | 100 | Açıklama |
| `KAYDEDEN` | varchar | 20 | Kaydı açan kullanıcı |
| `DEGISTIREN` | varchar | 20 | Son değiştiren kullanıcı |
| `DEGISTIRME_TARIHI` | timestamp |  | Son değişiklik zamanı |
| `SUBE_KODU` | varchar | 30 | Şube kodu |
| `BONUS_MIKTARI` | double precision |  | Bonus miktarı |
| `SILINDI` | smallint |  | Silindi mi? Raporda `SILINDI = 0` süzün |
| `ENTEGRASYON` | varchar | 30 | Hareketi oluşturan modülün bağlantı bilgisi |
| `OFFLINE_DURUM` | smallint |  | Çevrimdışı eşitleme durumu |
| `KAYIT_TARIHI` | timestamp |  | Kayıt zamanı |
| `OFFLINE_GUID` | varchar | 40 | Çevrimdışı eşitleme kimliği |
| `BLBNSTNKODU` | bigint |  | Bağlı kaydın numarası (`BONUS_TANIM.BLKODU`) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLCRKODU` | [`CARI`](04-cari.md#cari) | BLKODU ile eşleşir |
| `BLCHKODU` | [`CARIHR`](04-cari.md#carihr) | BLKODU ile eşleşir |
| `BLBNSTNKODU` | [`BONUS_TANIM`](#bonus_tanim) | BLKODU ile eşleşir * |

## HEDIYE_KART

Hediye kartları

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `BLCRKODU` | bigint |  | Bağlı kaydın numarası (`CARI.BLKODU`) |
| `KARTNO` | varchar | 50 | Kart numarası |
| `YUKLENEN` | double precision |  | Yüklenen |
| `HARCANAN` | double precision |  | Harcanan |
| `KALAN` | double precision |  | Kalan |
| `DOVIZ_BIRIMI` | varchar | 6 | Döviz birimi |
| `AKTIF` | smallint |  | Aktif mi? (1 aktif, 0 pasif) |
| `SON_KULLANMA_TARIHI` | timestamp |  | Son kullanma tarihi |
| `KAYDEDEN` | varchar | 20 | Kaydı açan kullanıcı |
| `KAYIT_TARIHI` | timestamp |  | Kayıt zamanı |
| `DEGISTIREN` | varchar | 20 | Son değiştiren kullanıcı |
| `DEGISTIRME_TARIHI` | timestamp |  | Son değişiklik zamanı |
| `TEK_KULLANIMLIK` | smallint |  | Tek kullanımlık seçeneği |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLCRKODU` | [`CARI`](04-cari.md#cari) | BLKODU ile eşleşir |

## VADEORANLARI

Vade farkı oranları

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `BASLAMATARIHI` | timestamp |  | Başlangıç tarihi |
| `BITISTARIHI` | timestamp |  | Bitiş tarihi |
| `KPBDVZ` | smallint |  | Belge yerel parayla mı dövizle mi işlendi |
| `VADEORANI` | double precision |  | Vade oranı |
| `DOVIZBIRIMI` | varchar | 4 | Döviz birimi |
