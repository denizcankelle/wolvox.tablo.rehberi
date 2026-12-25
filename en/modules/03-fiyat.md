# Prices, Discounts and Campaigns

[← Home](../README.md) · [Türkçe](../../moduller/03-fiyat.md) · 22 tables

| Table | Description |
|---|---|
| [`STOK_FIYAT`](#stok_fiyat) | Item prices (purchase and sales) |
| [`STOK_FIYAT_TANIM`](#stok_fiyat_tanim) | Price definitions (price 1, price 2 and so on) |
| [`STOK_FIYAT_LISTE`](#stok_fiyat_liste) | Dated price lists |
| [`STOK_FIYAT_LISTE_DT`](#stok_fiyat_liste_dt) | Item lines of a price list |
| [`STOK_FIYAT_LISTE_VARSAYILAN`](#stok_fiyat_liste_varsayilan) | Default price list choices |
| [`STOK_FIYAT_DEGISIM_LOG`](#stok_fiyat_degisim_log) | Price change history |
| [`STOK_ISKONTO`](#stok_iskonto) | Discount definitions |
| [`STOK_ISKONTO_DETAY`](#stok_iskonto_detay) | Lines of a discount definition |
| [`STOK_ISK_KIST`](#stok_isk_kist) | Discount restrictions |
| [`STOK_ISK_KIST_DETAY`](#stok_isk_kist_detay) | Lines of a discount restriction |
| [`KAMPANYA`](#kampanya) | Campaigns |
| [`KAMPANYA_MUSTERI`](#kampanya_musteri) | Customers covered by a campaign |
| [`PROMOSYON_TANIM`](#promosyon_tanim) | Promotions |
| [`PROMOSYON_TANIM_URUN`](#promosyon_tanim_urun) | Items given in a promotion |
| [`PROMOSYON_TANIM_SATIS_SART`](#promosyon_tanim_satis_sart) | Sales conditions of a promotion |
| [`PROMOSYON_SATIS`](#promosyon_satis) | Sales where a promotion was applied |
| [`PROMOSYON_SATIS_DT`](#promosyon_satis_dt) | Lines of a sale with a promotion |
| [`BONUS_TANIM`](#bonus_tanim) | Bonus (points) definitions |
| [`BONUS_TANIM_KADEME`](#bonus_tanim_kademe) | Tiers of a bonus definition |
| [`BONUSHR`](#bonushr) | Bonus earning and spending movements |
| [`HEDIYE_KART`](#hediye_kart) | Gift cards |
| [`VADEORANLARI`](#vadeoranlari) | Term difference rates |

## STOK_FIYAT

Item prices (purchase and sales)

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `BLSTKODU` | bigint |  | Number of the linked record (`STOK.BLKODU`) |
| `TANIMI` | varchar | 20 | Definition |
| `BARKODU` | varchar | 100 | Barcode |
| `HESAP` | varchar | 4 | Account |
| `BIRIMI` | varchar | 15 | Unit |
| `FIYATI` | double precision |  | Price (excluding VAT) |
| `ALIS_SATIS` | smallint |  | Purchase or sales? (1 purchase, 2 sales) |
| `KPB_MI` | smallint |  | Is local currency? (1 local, 2 foreign) |
| `FIYAT_NO` | smallint |  | Price number |
| `KAYNAK_FIYAT_TIPI` | smallint |  | Type of the price the margin is based on |
| `KAYNAK_FIYAT_INDEX` | smallint |  | Number of the price the margin is based on |
| `KAR_MARJI` | double precision |  | Profit margin |
| `ALIS_FIYATI_DEGISTI` | smallint |  | Has the purchase price changed? |
| `OFFLINE_GUID` | varchar | 40 | Offline synchronisation ID |
| `FIYAT_DEG_TARIHI` | timestamp |  | Date the price changed |
| `SF_ETIKET_BASILACAK` | smallint |  | Option marking that a label will be printed |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLSTKODU` | [`STOK`](01-stok-kart.md#stok) | matches BLKODU |

## STOK_FIYAT_TANIM

Price definitions (price 1, price 2 and so on)

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `TANIMI` | varchar | 20 | Definition |
| `ALIS_SATIS` | smallint |  | Purchase or sales? (1 purchase, 2 sales) |
| `FIYAT_NO` | smallint |  | Price number |

## STOK_FIYAT_LISTE

Dated price lists

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `FIYAT_TANIMI` | varchar | 50 | Price definition |
| `ACIKLAMA` | varchar | 200 | Description |
| `OZEL_KODU` | varchar | 20 | Special code |
| `HESAP` | varchar | 4 | Account |
| `SUBE_KODU` | varchar | 30 | Branch code |
| `GECERLI_SUBELER` | blob |  | Branches it applies to |
| `BSL_TARIHI` | timestamp |  | Start date |
| `BTS_TARIHI` | timestamp |  | End date |
| `CARI_GRUBU` | varchar | 35 | Account main group |
| `CARI_ARA_GRUBU` | varchar | 35 | Account middle group |
| `CARI_ALT_GRUBU` | varchar | 35 | Account sub group |
| `CARI_ILI` | varchar | 25 | Account province |
| `DURUMU` | smallint |  | Status |
| `CARI_ILCESI` | varchar | 25 | Account district |
| `CARI_ULKESI` | varchar | 25 | Account country |
| `CARI_OZEL_KODU1` | varchar | 25 | Account special code 1 |
| `STOK_BAZINDA` | smallint |  | Is it per item? |
| `STOK_GRUBU` | smallint |  | Item main group |
| `STOK_ARA_GRUBU` | smallint |  | Item middle group |
| `STOK_ALT_GRUBU` | smallint |  | Item sub group |
| `STOK_MARKA` | smallint |  | Item brand |
| `STOK_MODEL` | smallint |  | Item model |
| `GUN_PTS` | smallint |  | Valid on Monday? |
| `GUN_SAL` | smallint |  | Valid on Tuesday? |
| `GUN_CAR` | smallint |  | Valid on Wednesday? |
| `GUN_PER` | smallint |  | Valid on Thursday? |
| `GUN_CUM` | smallint |  | Valid on Friday? |
| `GUN_CTS` | smallint |  | Valid on Saturday? |
| `GUN_PAZ` | smallint |  | Valid on Sunday? |
| `SAAT_PTS_1` | timestamp |  | Monday time 1 |
| `SAAT_PTS_2` | timestamp |  | Monday time 2 |
| `SAAT_SAL_1` | timestamp |  | Tuesday time 1 |
| `SAAT_SAL_2` | timestamp |  | Tuesday time 2 |
| `SAAT_CAR_1` | timestamp |  | Wednesday time 1 |
| `SAAT_CAR_2` | timestamp |  | Wednesday time 2 |
| `SAAT_PER_1` | timestamp |  | Thursday time 1 |
| `SAAT_PER_2` | timestamp |  | Thursday time 2 |
| `SAAT_CUM_1` | timestamp |  | Friday time 1 |
| `SAAT_CUM_2` | timestamp |  | Friday time 2 |
| `SAAT_CTS_1` | timestamp |  | Saturday time 1 |
| `SAAT_CTS_2` | timestamp |  | Saturday time 2 |
| `SAAT_PAZ_1` | timestamp |  | Sunday time 1 |
| `SAAT_PAZ_2` | timestamp |  | Sunday time 2 |
| `ALIS_FIYAT_NO` | smallint |  | Purchase price number |
| `CARI_ADRES_TANIMI` | varchar | 30 | Account address definition |
| `OFFLINE_GUID` | varchar | 40 | Offline synchronisation ID |
| `CARI_BLKODU` | bigint |  | Number of the linked record (`CARI.BLKODU`) |
| `PUANI` | integer |  | Points |
| `GUNLUK_LISTE` | smallint |  | Daily list option |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CARI_BLKODU` | [`CARI`](04-cari.md#cari) | matches BLKODU * |

## STOK_FIYAT_LISTE_DT

Item lines of a price list

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `BLMASKODU` | bigint |  | Number of the parent record |
| `BLSTKODU` | bigint |  | Number of the linked record (`STOK.BLKODU`) |
| `FIYATI` | double precision |  | Price |
| `BIRIMI` | varchar | 15 | Unit |
| `GRUBU` | varchar | 35 | Main group |
| `ARA_GRUBU` | varchar | 35 | Middle group |
| `ALT_GRUBU` | varchar | 35 | Sub group |
| `MARKA` | varchar | 50 | Brand |
| `MODEL` | varchar | 50 | Model |
| `ALIS_FIYATI` | double precision |  | Purchase price |
| `FIYAT_DEG_TARIHI` | timestamp |  | Date the price changed |
| `OFFLINE_GUID` | varchar | 40 | Offline synchronisation ID |
| `VARYANT_KODU` | varchar | 50 | Variant code |
| `VARYANT_ACIKLAMA` | varchar | 200 | Variant description |
| `STOK_KODU` | varchar | 30 | Item code |
| `STOK_ADI` | varchar | 250 | Item name |
| `KAR_ORANI` | double precision |  | Profit rate |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLMASKODU` | [`STOK_FIYAT_LISTE`](#stok_fiyat_liste) | matches BLKODU * |
| `BLSTKODU` | [`STOK`](01-stok-kart.md#stok) | matches BLKODU |

## STOK_FIYAT_LISTE_VARSAYILAN

Default price list choices

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `SUBE_KODU` | varchar | 30 | Branch code |
| `HESAP` | varchar | 4 | Account |
| `OFFLINE_GUID` | varchar | 40 | Offline synchronisation ID |
| `LISTE_INDEX` | smallint |  | List index |
| `LISTE1_BLKODU` | bigint |  | Number of the linked record (`STOK_FIYAT_LISTE.BLKODU`) |
| `LISTE2_BLKODU` | bigint |  | Number of the linked record (`STOK_FIYAT_LISTE.BLKODU`) |
| `LISTE3_BLKODU` | bigint |  | Number of the linked record (`STOK_FIYAT_LISTE.BLKODU`) |
| `LISTE4_BLKODU` | bigint |  | Number of the linked record (`STOK_FIYAT_LISTE.BLKODU`) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `LISTE1_BLKODU` | [`STOK_FIYAT_LISTE`](#stok_fiyat_liste) | matches BLKODU * |
| `LISTE2_BLKODU` | [`STOK_FIYAT_LISTE`](#stok_fiyat_liste) | matches BLKODU * |
| `LISTE3_BLKODU` | [`STOK_FIYAT_LISTE`](#stok_fiyat_liste) | matches BLKODU * |
| `LISTE4_BLKODU` | [`STOK_FIYAT_LISTE`](#stok_fiyat_liste) | matches BLKODU * |

## STOK_FIYAT_DEGISIM_LOG

Price change history

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `BLSTKODU` | bigint |  | Number of the linked record (`STOK.BLKODU`) |
| `HESAP` | varchar | 4 | Account |
| `FIYATI` | double precision |  | Price |
| `FIYAT_NO` | smallint |  | Price number |
| `ALIS_SATIS` | smallint |  | Purchase or sales? (1 purchase, 2 sales) |
| `KAYDEDEN` | varchar | 20 | User who created the record |
| `KAYIT_TARIHI` | timestamp |  | Creation time |
| `BLGFDTKODU` | bigint |  | Number of the linked record (`STOK_FIYAT_LISTE_DT.BLKODU`) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLSTKODU` | [`STOK`](01-stok-kart.md#stok) | matches BLKODU |
| `BLGFDTKODU` | [`STOK_FIYAT_LISTE_DT`](#stok_fiyat_liste_dt) | matches BLKODU |

## STOK_ISKONTO

Discount definitions

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `CARI_GRUBU` | varchar | 35 | Account main group |
| `CARI_ARA_GRUBU` | varchar | 35 | Account middle group |
| `CARI_ALT_GRUBU` | varchar | 35 | Account sub group |
| `CARI_ILI` | varchar | 25 | Account province |
| `STOK_BAZINDA` | smallint |  | Is it per item? |
| `STOK_GRUBU` | smallint |  | Item main group |
| `STOK_ARA_GRUBU` | smallint |  | Item middle group |
| `STOK_ALT_GRUBU` | smallint |  | Item sub group |
| `STOK_MARKA` | smallint |  | Item brand |
| `STOK_MODEL` | smallint |  | Item model |
| `AKTIF` | smallint |  | Is active? (1 active, 0 inactive) |
| `SIRALAMA` | smallint |  | Sort order |
| `ACIKLAMA` | varchar | 100 | Description |
| `BASLAMA_TARIHI` | timestamp |  | Start date |
| `BITIS_TARIHI` | timestamp |  | End date |
| `CARI_BLKODU` | bigint |  | Number of the linked record (`CARI.BLKODU`) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CARI_BLKODU` | [`CARI`](04-cari.md#cari) | matches BLKODU * |

## STOK_ISKONTO_DETAY

Lines of a discount definition

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `BLMASKODU` | bigint |  | Number of the parent record |
| `BLSTKODU` | bigint |  | Number of the linked record (`STOK.BLKODU`) |
| `GRUBU` | varchar | 35 | Main group |
| `ARA_GRUBU` | varchar | 35 | Middle group |
| `ALT_GRUBU` | varchar | 35 | Sub group |
| `MARKA` | varchar | 50 | Brand |
| `MODEL` | varchar | 50 | Model |
| `ISKONTO_1` | double precision |  | Discount 1 |
| `ISKONTO_2` | double precision |  | Discount 2 |
| `ISKONTO_3` | double precision |  | Discount 3 |
| `ISKONTO_STOK` | double precision |  | Item discount |
| `MIKTAR_BSL` | double precision |  | Start quantity |
| `MIKTAR_BTS` | double precision |  | End quantity |
| `VARYANT_KODU` | varchar | 50 | Variant code |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLMASKODU` | [`STOK_ISKONTO`](#stok_iskonto) | matches BLKODU * |
| `BLSTKODU` | [`STOK`](01-stok-kart.md#stok) | matches BLKODU |

## STOK_ISK_KIST

Discount restrictions

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `PERSONEL` | varchar | 41 | Staff |
| `CARI_GRUBU` | varchar | 35 | Account main group |
| `CARI_ARA_GRUBU` | varchar | 35 | Account middle group |
| `CARI_ALT_GRUBU` | varchar | 35 | Account sub group |
| `CARI_ILI` | varchar | 25 | Account province |
| `STOK_BAZINDA` | smallint |  | Is it per item? |
| `STOK_GRUBU` | smallint |  | Item main group |
| `STOK_ARA_GRUBU` | smallint |  | Item middle group |
| `STOK_ALT_GRUBU` | smallint |  | Item sub group |
| `STOK_MARKA` | smallint |  | Item brand |
| `STOK_MODEL` | smallint |  | Item model |
| `AKTIF` | smallint |  | Is active? (1 active, 0 inactive) |
| `ISKONTO_ORANI` | double precision |  | Discount rate |
| `ACIKLAMA` | varchar | 100 | Description |
| `BLPERSKODU` | bigint |  | Number of the employee record |
| `CARI_BLKODU` | bigint |  | Number of the linked record (`CARI.BLKODU`) |
| `ISKONTO_YONTEMI` | smallint |  | Discount method |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CARI_BLKODU` | [`CARI`](04-cari.md#cari) | matches BLKODU * |

## STOK_ISK_KIST_DETAY

Lines of a discount restriction

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `BLMASKODU` | bigint |  | Number of the parent record |
| `BLSTKODU` | bigint |  | Number of the linked record (`STOK.BLKODU`) |
| `GRUBU` | varchar | 35 | Main group |
| `ARA_GRUBU` | varchar | 35 | Middle group |
| `ALT_GRUBU` | varchar | 35 | Sub group |
| `MARKA` | varchar | 50 | Brand |
| `MODEL` | varchar | 50 | Model |
| `ISKONTO_ORANI` | double precision |  | Discount rate |
| `VARYANT_KODU` | varchar | 50 | Variant code |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLMASKODU` | [`STOK_ISK_KIST`](#stok_isk_kist) | matches BLKODU * |
| `BLSTKODU` | [`STOK`](01-stok-kart.md#stok) | matches BLKODU |

## KAMPANYA

Campaigns

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `TIPI` | varchar | 50 | Type |
| `DURUMU` | integer |  | Status |
| `KAYITTARIHI` | timestamp |  | Creation time |
| `BASLAMATARIHI` | timestamp |  | Start date |
| `BITISTARIHI` | timestamp |  | End date |
| `ACIKLAMA` | blob |  | Description |
| `KAYDEDEN` | varchar | 20 | User who created the record |
| `DEGISTIREN` | varchar | 20 | User who last changed the record |
| `DEGISTIRME_TARIHI` | timestamp |  | Last change time |
| `SUBE_KODU` | varchar | 30 | Branch code |
| `KAMPANYAKODU` | varchar | 30 | Campaign code |
| `KAMPANYAADI` | varchar | 50 | Campaign name |
| `TAHMINIBUTCE` | double precision |  | Estimated budget |
| `TAHMINIDONUS_ADET` | integer |  | Estimated number of responses |
| `TAHMINIDONUS_YUZDE` | integer |  | Estimated response percentage |
| `TAHMINIGELIR` | double precision |  | Estimated revenue |
| `GERCEKBUTCE` | double precision |  | Actual budget |
| `GERCEKDONUS_ADET` | integer |  | Actual number of responses |
| `GERCEKDONUS_YUZDE` | integer |  | Actual response percentage |
| `GERCEKGELIR` | double precision |  | Actual revenue |

## KAMPANYA_MUSTERI

Customers covered by a campaign

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `BLKAMPANYAKODU` | bigint |  | Number of the linked record (`KAMPANYA.BLKODU`) |
| `BLCRKODU` | bigint |  | Number of the linked record (`CARI.BLKODU`) |
| `ULASILDI` | smallint |  | Whether the customer was reached |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLKAMPANYAKODU` | [`KAMPANYA`](#kampanya) | matches BLKODU |
| `BLCRKODU` | [`CARI`](04-cari.md#cari) | matches BLKODU |

## PROMOSYON_TANIM

Promotions

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `TANIMI` | varchar | 100 | Definition |
| `DURUMU` | smallint |  | Status |
| `BASLAMA_TARIHI` | timestamp |  | Start date |
| `BITIS_TARIHI` | timestamp |  | End date |
| `GECERLI_SUBELER` | blob |  | Branches it applies to |
| `GUN_PTS` | smallint |  | Valid on Monday? |
| `GUN_SAL` | smallint |  | Valid on Tuesday? |
| `GUN_CAR` | smallint |  | Valid on Wednesday? |
| `GUN_PER` | smallint |  | Valid on Thursday? |
| `GUN_CUM` | smallint |  | Valid on Friday? |
| `GUN_CTS` | smallint |  | Valid on Saturday? |
| `GUN_PAZ` | smallint |  | Valid on Sunday? |
| `SAAT_PTS_1` | timestamp |  | Monday time 1 |
| `SAAT_PTS_2` | timestamp |  | Monday time 2 |
| `SAAT_SAL_1` | timestamp |  | Tuesday time 1 |
| `SAAT_SAL_2` | timestamp |  | Tuesday time 2 |
| `SAAT_CAR_1` | timestamp |  | Wednesday time 1 |
| `SAAT_CAR_2` | timestamp |  | Wednesday time 2 |
| `SAAT_PER_1` | timestamp |  | Thursday time 1 |
| `SAAT_PER_2` | timestamp |  | Thursday time 2 |
| `SAAT_CUM_1` | timestamp |  | Friday time 1 |
| `SAAT_CUM_2` | timestamp |  | Friday time 2 |
| `SAAT_CTS_1` | timestamp |  | Saturday time 1 |
| `SAAT_CTS_2` | timestamp |  | Saturday time 2 |
| `SAAT_PAZ_1` | timestamp |  | Sunday time 1 |
| `SAAT_PAZ_2` | timestamp |  | Sunday time 2 |
| `CARI_GRUBU` | varchar | 35 | Account main group |
| `CARI_ARA_GRUBU` | varchar | 35 | Account middle group |
| `CARI_ALT_GRUBU` | varchar | 35 | Account sub group |
| `CARI_ULKESI` | varchar | 25 | Account country |
| `CARI_ILI` | varchar | 25 | Account province |
| `CARI_ILCESI` | varchar | 25 | Account district |
| `PROMOSYON_TIPI` | smallint |  | Promotion type |
| `PROMOSYON_LIMITI` | double precision |  | Promotion limit |
| `PROMOSYON_MAX_MIKTAR` | double precision |  | Maximum promotion quantity |
| `KAYIT_TARIHI` | timestamp |  | Creation time |
| `KAYDEDEN` | varchar | 20 | User who created the record |
| `DEGISTIREN` | varchar | 20 | User who last changed the record |
| `DEGISTIRME_TARIHI` | timestamp |  | Last change time |
| `SIRA_NO` | integer |  | Line number |
| `PROMOSYON_MAX_MIKTAR_2` | double precision |  | Maximum promotion quantity in the second unit |
| `CARI_BLKODU` | bigint |  | Number of the linked record (`CARI.BLKODU`) |
| `FARKLI_PROMOSYONLA_KULLANMA` | smallint |  | Option about use together with another promotion |
| `IND_STOK_TIPI` | integer |  | Stock type of the discount |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CARI_BLKODU` | [`CARI`](04-cari.md#cari) | matches BLKODU * |

## PROMOSYON_TANIM_URUN

Items given in a promotion

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `BLMASKODU` | bigint |  | Number of the parent record |
| `BLSTKODU` | bigint |  | Number of the linked record (`STOK.BLKODU`) |
| `STOKKODU` | varchar | 30 | Item code |
| `STOK_ADI` | varchar | 250 | Item name |
| `INDIRIM_ORANI` | double precision |  | Discount rate |
| `INDIRIM_TUTARI` | double precision |  | Discount amount |
| `MARKASI` | varchar | 50 | Brand |
| `MODELI` | varchar | 50 | Model |
| `GRUP` | varchar | 35 | Group |
| `ARA_GRUP` | varchar | 35 | Middle group |
| `ALT_GRUP` | varchar | 35 | Sub group |
| `FIYATI` | double precision |  | Price |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLMASKODU` | [`PROMOSYON_TANIM`](#promosyon_tanim) | matches BLKODU * |
| `BLSTKODU` | [`STOK`](01-stok-kart.md#stok) | matches BLKODU |

## PROMOSYON_TANIM_SATIS_SART

Sales conditions of a promotion

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `BLMASKODU` | bigint |  | Number of the parent record |
| `BLSTKODU` | bigint |  | Number of the linked record (`STOK.BLKODU`) |
| `STOKKODU` | varchar | 30 | Item code |
| `STOK_ADI` | varchar | 250 | Item name |
| `MARKASI` | varchar | 50 | Brand |
| `MODELI` | varchar | 50 | Model |
| `GRUP` | varchar | 35 | Group |
| `ARA_GRUP` | varchar | 35 | Middle group |
| `ALT_GRUP` | varchar | 35 | Sub group |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLMASKODU` | [`PROMOSYON_TANIM`](#promosyon_tanim) | matches BLKODU * |
| `BLSTKODU` | [`STOK`](01-stok-kart.md#stok) | matches BLKODU |

## PROMOSYON_SATIS

Sales where a promotion was applied

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `BAG_KODU` | varchar | 30 | Link code |
| `HARCANAN_ADET` | integer |  | Spent quantity |
| `KALAN_ADET` | integer |  | Remaining quantity |
| `INDIRIM_TUTARI` | double precision |  | Discount amount |
| `BLPRMKODU` | bigint |  | Number of the linked record (`PROMOSYON_TANIM.BLKODU`) |
| `KAZANILAN_ADET` | integer |  | Quantity earned |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLPRMKODU` | [`PROMOSYON_TANIM`](#promosyon_tanim) | matches BLKODU * |

## PROMOSYON_SATIS_DT

Lines of a sale with a promotion

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `BLMASKODU` | bigint |  | Number of the parent record |
| `BLSTKODU` | bigint |  | Number of the linked record (`STOK.BLKODU`) |
| `INDIRIM_TUTARI` | double precision |  | Discount amount |
| `BLHRKODU` | bigint |  | Number of the linked transaction line |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLMASKODU` | [`PROMOSYON_SATIS`](#promosyon_satis) | matches BLKODU * |
| `BLSTKODU` | [`STOK`](01-stok-kart.md#stok) | matches BLKODU |

## BONUS_TANIM

Bonus (points) definitions

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `TANIMI` | varchar | 20 | Definition |
| `ALT_LIMIT` | double precision |  | Lower limit |
| `UST_LIMIT` | double precision |  | Upper limit |
| `ODEME_LIMIT` | double precision |  | Payment limit |
| `BONUS_TIPI` | smallint |  | Bonus type |
| `BONUS_TUTAR` | double precision |  | Bonus amount |
| `BONUS_ADET` | integer |  | Bonus quantity |
| `BONUS_YUZDE` | double precision |  | Bonus percentage |
| `BASLANGIC_TARIHI` | timestamp |  | Start date |
| `BITIS_TARIHI` | timestamp |  | End date |
| `KPB_KARSILIGI` | double precision |  | Equivalent in the main currency |
| `DURUMU_C` | integer |  | Status (computed from other fields) |
| `KUSURATLI_BONUS_MIKTARI` | double precision |  | Bonus quantity with decimals |

## BONUS_TANIM_KADEME

Tiers of a bonus definition

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `BLMASKODU` | bigint |  | Number of the parent record |
| `BSL_TUTAR` | double precision |  | Start amount |
| `BTS_TUTAR` | double precision |  | End amount |
| `BONUS_YUZDE` | double precision |  | Bonus percentage |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLMASKODU` | [`BONUS_TANIM`](#bonus_tanim) | matches BLKODU * |

## BONUSHR

Bonus earning and spending movements

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `BLCRKODU` | bigint |  | Number of the linked record (`CARI.BLKODU`) |
| `BLCHKODU` | bigint |  | Number of the linked record (`CARIHR.BLKODU`) |
| `TARIHI` | timestamp |  | Date |
| `BORC_TUTARI` | double precision |  | Debit amount |
| `ALACAK_TUTARI` | double precision |  | Credit amount |
| `ACIKLAMA` | varchar | 100 | Description |
| `KAYDEDEN` | varchar | 20 | User who created the record |
| `DEGISTIREN` | varchar | 20 | User who last changed the record |
| `DEGISTIRME_TARIHI` | timestamp |  | Last change time |
| `SUBE_KODU` | varchar | 30 | Branch code |
| `BONUS_MIKTARI` | double precision |  | Bonus quantity |
| `SILINDI` | smallint |  | Is deleted? Filter with `SILINDI = 0` in reports |
| `ENTEGRASYON` | varchar | 30 | Link to the module that created the movement |
| `OFFLINE_DURUM` | smallint |  | Offline synchronisation status |
| `KAYIT_TARIHI` | timestamp |  | Creation time |
| `OFFLINE_GUID` | varchar | 40 | Offline synchronisation ID |
| `BLBNSTNKODU` | bigint |  | Number of the linked record (`BONUS_TANIM.BLKODU`) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLCRKODU` | [`CARI`](04-cari.md#cari) | matches BLKODU |
| `BLCHKODU` | [`CARIHR`](04-cari.md#carihr) | matches BLKODU |
| `BLBNSTNKODU` | [`BONUS_TANIM`](#bonus_tanim) | matches BLKODU * |

## HEDIYE_KART

Gift cards

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `BLCRKODU` | bigint |  | Number of the linked record (`CARI.BLKODU`) |
| `KARTNO` | varchar | 50 | Card number |
| `YUKLENEN` | double precision |  | Loaded |
| `HARCANAN` | double precision |  | Spent |
| `KALAN` | double precision |  | Remaining |
| `DOVIZ_BIRIMI` | varchar | 6 | Currency |
| `AKTIF` | smallint |  | Is active? (1 active, 0 inactive) |
| `SON_KULLANMA_TARIHI` | timestamp |  | Expiry date |
| `KAYDEDEN` | varchar | 20 | User who created the record |
| `KAYIT_TARIHI` | timestamp |  | Creation time |
| `DEGISTIREN` | varchar | 20 | User who last changed the record |
| `DEGISTIRME_TARIHI` | timestamp |  | Last change time |
| `TEK_KULLANIMLIK` | smallint |  | Single use option |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLCRKODU` | [`CARI`](04-cari.md#cari) | matches BLKODU |

## VADEORANLARI

Term difference rates

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `BASLAMATARIHI` | timestamp |  | Start date |
| `BITISTARIHI` | timestamp |  | End date |
| `KPBDVZ` | smallint |  | Whether the document is in local or foreign currency |
| `VADEORANI` | double precision |  | Term rate |
| `DOVIZBIRIMI` | varchar | 4 | Currency |
