# Retail and Quick Sales

[← Home](../README.md) · [Türkçe](../../moduller/16-perakende.md) · 17 tables

| Table | Description |
|---|---|
| [`HSATIS_KASA_SAYIM`](#hsatis_kasa_sayim) | Quick sales cash counts |
| [`GUN_SONU`](#gun_sonu) | End-of-day closings |
| [`GUNSONUHR`](#gunsonuhr) | Lines of an end-of-day closing |
| [`VARDIYAHR`](#vardiyahr) | Shift movements |
| [`OKC_ANDROID_SATIS`](#okc_android_satis) | Sales from Android cash registers * |
| [`KREDILIKART`](#kredilikart) | Credit (prepaid) cards |
| [`KREDILIKARTHR`](#kredilikarthr) | Credit card (prepaid) movements |
| [`KREDILIKARTKONTOR`](#kredilikartkontor) | Prepaid card top-ups |
| [`KREDILIKART_ADETLIHR`](#kredilikart_adetlihr) | Quantity-based prepaid card movements |
| [`ONODEME_TANIM`](#onodeme_tanim) | Prepayment definitions |
| [`ONODEME_SATIS`](#onodeme_satis) | Prepaid sales |
| [`ONODEME_DETAY`](#onodeme_detay) | Lines of a prepayment |
| [`TUPSU`](#tupsu) | Gas cylinder and water orders |
| [`TUPSU_DT`](#tupsu_dt) | Lines of a gas cylinder and water order |
| [`TUPSU_DEGISIM`](#tupsu_degisim) | Gas cylinder exchange records |
| [`TUPSU_STOK_ESLESTIRME`](#tupsu_stok_eslestirme) | Matching of full and empty cylinder items |
| [`SATIR_IPTAL`](#satir_iptal) | Cancelled sales lines |

## HSATIS_KASA_SAYIM

Quick sales cash counts

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `TARIHI` | timestamp |  | Date |
| `KAYIT_TARIHI` | timestamp |  | Creation time |
| `DOVIZ_KULLAN` | smallint |  | Uses foreign currency? |
| `KPBDVZ` | smallint |  | Whether the document is in local or foreign currency |
| `DOVIZ_BIRIMI` | varchar | 4 | Currency |
| `KASA_ADI` | varchar | 20 | Cash account name |
| `BANKA_ADI` | varchar | 70 | Bank name |
| `KPB_ATUT` | double precision |  | Credit amount (local currency) |
| `DVZ_ATUT` | double precision |  | Credit amount (foreign currency) |
| `ISLEM_TURU` | smallint |  | Transaction type |
| `BLBNHSKODU` | bigint |  | Number of the linked record (`BANKA_HESAP.BLKODU`) |
| `POS_DETAY` | varchar | 25 | POS detail |
| `SUBE_KODU` | varchar | 30 | Branch code |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLBNHSKODU` | [`BANKA_HESAP`](10-kasa-banka.md#banka_hesap) | matches BLKODU |

## GUN_SONU

End-of-day closings

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `HESAP` | varchar | 4 | Account |
| `BORC` | double precision |  | Debit |
| `ALACAK` | double precision |  | Credit |
| `SUBE_KODU` | varchar | 30 | Branch code |
| `TARIHI` | timestamp |  | Date |
| `STENV_BAKIYE` | double precision |  | Stock inventory balance |
| `RESTAURANT_GUNSONU` | timestamp |  | Restaurant end of day time |
| `GUNSONUTIPI` | smallint |  | End of day type |
| `BLGRKODU` | bigint |  | Number of the linked group record |

## GUNSONUHR

Lines of an end-of-day closing

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `BASLANGIC` | timestamp |  | Start |
| `BITIS` | timestamp |  | End |
| `OFFLINE_DURUM` | smallint |  | Offline synchronisation status |
| `OFFLINE_GUID` | varchar | 40 | Offline synchronisation ID |
| `SUBE_KODU` | varchar | 30 | Branch code |
| `KAYDEDEN` | varchar | 20 | User who created the record |
| `NET_TOPLAM` | double precision |  | Net total |
| `HESAPZAMANI` | timestamp |  | Account time |
| `GUNSONUTIPI` | smallint |  | End of day type |
| `BLGRKODU` | bigint |  | Number of the linked group record |

## VARDIYAHR

Shift movements

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `BASLANGIC` | timestamp |  | Start |
| `BITIS` | timestamp |  | End |
| `SUBE_KODU` | varchar | 30 | Branch code |
| `KAYDEDEN` | varchar | 20 | User who created the record |
| `OFFLINE_DURUM` | smallint |  | Offline synchronisation status |
| `OFFLINE_GUID` | varchar | 40 | Offline synchronisation ID |
| `HESAPZAMANI` | timestamp |  | Account time |

## OKC_ANDROID_SATIS

Sales from Android cash registers *

> This table was seen in only one source; check its name and fields in your installation.

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `TARIH` | timestamp |  | Date |
| `GONDERIM_TIPI` | varchar | 30 | Sending type |
| `FIS_NO` | varchar | 30 | Slip number |
| `BLCRKODU` | bigint |  | Number of the linked record (`CARI.BLKODU`) |
| `CARI_ADISOYADI` | varchar | 250 | Full name of the account |
| `SUBE_KODU` | varchar | 30 | Branch code |
| `BLFISKODU` | bigint |  | Number of the linked record (`ADISYONFIS.BLKODU`) |
| `ADISYONNO` | integer |  | Bill number |
| `MASAADI` | varchar | 20 | Table name (restaurant) |
| `SOURCE_APP` | varchar | 100 | Application that created the record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLCRKODU` | [`CARI`](04-cari.md#cari) | matches BLKODU |
| `BLFISKODU` | [`ADISYONFIS`](17-restoran.md#adisyonfis) | matches BLKODU |

## KREDILIKART

Credit (prepaid) cards

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `KARTNO` | varchar | 32 | Card number |
| `AKTIF` | smallint |  | Is active? (1 active, 0 inactive) |
| `KAYITTARIHI` | timestamp |  | Creation time |
| `KARTTIPI` | varchar | 20 | Card type |
| `BLCRKODU` | bigint |  | Number of the linked record (`CARI.BLKODU`) |
| `ACIKLAMA` | varchar | 100 | Description |
| `DOVIZ_BIRIMI` | varchar | 6 | Currency |
| `GRUP_1` | varchar | 20 | Group 1 |
| `GRUP_2` | varchar | 20 | Group 2 |
| `GRUP_3` | varchar | 20 | Group 3 |
| `GRUP_4` | varchar | 20 | Group 4 |
| `GRUP_5` | varchar | 20 | Group 5 |
| `GRUP_6` | varchar | 20 | Group 6 |
| `GRUP_7` | varchar | 20 | Group 7 |
| `GRUP_8` | varchar | 20 | Group 8 |
| `GRUP_9` | varchar | 20 | Group 9 |
| `GRUP_10` | varchar | 20 | Group 10 |
| `EKBILGI1` | varchar | 100 | Extra information 1 |
| `EKBILGI2` | varchar | 100 | Extra information 2 |
| `EKBILGI3` | varchar | 100 | Extra information 3 |
| `EKBILGI4` | varchar | 100 | Extra information 4 |
| `EKBILGI5` | varchar | 100 | Extra information 5 |
| `OFFLINE_DURUM` | smallint |  | Offline synchronisation status |
| `OFFLINE_GUID` | varchar | 40 | Offline synchronisation ID |
| `DEPOZITO_UCRETI` | double precision |  | Deposit fee |
| `SONKULLANIMTARIHI` | timestamp |  | Expiry date |
| `PESINHARCANAN` | double precision |  | Prepaid amount spent |
| `GRUPLAR` | varchar | 250 | Groups |
| `MALISORUMLUCARIKODU` | varchar | 30 | Account code of the financially responsible party |
| `MALISORUMLUUCRET` | double precision |  | Fee of the financially responsible party |
| `MALISORUMLUPARABIRIMI` | varchar | 6 | Currency of the financially responsible party fee |
| `GUNLUKLIMIT` | double precision |  | Daily limit |
| `OPSIYONLIMIT` | double precision |  | Option limit |
| `MUAFIYET_1` | double precision |  | Exemption 1 |
| `MUAFIYET_2` | double precision |  | Exemption 2 |
| `MUAFIYET_3` | double precision |  | Exemption 3 |
| `MUAFIYETISLEMTURU_1` | smallint |  | Transaction type of exemption 1 |
| `MUAFIYETISLEMTURU_2` | smallint |  | Transaction type of exemption 2 |
| `MUAFIYETISLEMTURU_3` | smallint |  | Transaction type of exemption 3 |
| `MUAFIYETBASLAMA_1` | timestamp |  | Start of exemption 1 |
| `MUAFIYETBASLAMA_2` | timestamp |  | Start of exemption 2 |
| `MUAFIYETBASLAMA_3` | timestamp |  | Start of exemption 3 |
| `MUAFIYETBITIS_1` | timestamp |  | End of exemption 1 |
| `MUAFIYETBITIS_2` | timestamp |  | End of exemption 2 |
| `MUAFIYETBITIS_3` | timestamp |  | End of exemption 3 |
| `GUNLUKADET` | integer |  | Daily count |
| `KARTVERILDI` | smallint |  | Whether the card was issued |
| `KARTVERILIS_TARIHI` | timestamp |  | Card issue date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLCRKODU` | [`CARI`](04-cari.md#cari) | matches BLKODU |

## KREDILIKARTHR

Credit card (prepaid) movements

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `BLMASKODU` | bigint |  | Number of the parent record |
| `BLCHKODU` | bigint |  | Number of the linked record (`CARIHR.BLKODU`) |
| `BORC` | double precision |  | Debit |
| `ALACAK` | double precision |  | Credit |
| `KAYITTARIHI` | timestamp |  | Creation time |
| `HAREKET_TURU` | smallint |  | Movement type |
| `OFFLINE_DURUM` | smallint |  | Offline synchronisation status |
| `OFFLINE_GUID` | varchar | 40 | Offline synchronisation ID |
| `BLFISKODU` | bigint |  | Number of the linked record (`ADISYONFIS.BLKODU`) |
| `SILINDI_DRM` | smallint |  | Deletion status |
| `PESINTUTAR_OZELKOD` | varchar | 30 | Special code of the prepaid amount |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLMASKODU` | [`KREDILIKART`](#kredilikart) | matches BLKODU * |
| `BLCHKODU` | [`CARIHR`](04-cari.md#carihr) | matches BLKODU |
| `BLFISKODU` | [`ADISYONFIS`](17-restoran.md#adisyonfis) | matches BLKODU |

## KREDILIKARTKONTOR

Prepaid card top-ups

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `BLMASKODU` | bigint |  | Number of the parent record |
| `KREDI` | integer |  | Credit |
| `TIP` | smallint |  | Type |
| `ILK_KREDI` | integer |  | First credit |
| `KAYITTARIHI` | timestamp |  | Creation time |
| `TURNIKELER` | varchar | 100 | Turnstiles |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLMASKODU` | [`KREDILIKART`](#kredilikart) | matches BLKODU * |

## KREDILIKART_ADETLIHR

Quantity-based prepaid card movements

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `TARIH` | timestamp |  | Date |
| `KARTNO` | varchar | 32 | Card number |
| `ISLEM_DETAY` | varchar | 100 | Transaction detail |
| `BLKARTKODU` | bigint |  | Number of the linked record (`KREDILIKART.BLKODU`) |
| `KKART_ISLEMTIPI` | smallint |  | Card transaction type |
| `DUSULEN_KONTOR` | bigint |  | Units deducted |
| `CIHAZSTOK_KODU` | varchar | 100 | Stock code of the device |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLKARTKODU` | [`KREDILIKART`](#kredilikart) | matches BLKODU * |

## ONODEME_TANIM

Prepayment definitions

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `TANIMI` | varchar | 100 | Definition |
| `BLSTKODU` | bigint |  | Number of the linked record (`STOK.BLKODU`) |
| `MIKTAR` | integer |  | Quantity |
| `GECERLILIK_SURESI` | integer |  | Validity duration |
| `KULLANIM_FIYATI` | double precision |  | Usage price |
| `SATIS_FIYATI` | double precision |  | Sales price |
| `GUNLUK_LIMIT` | integer |  | Daily limit |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLSTKODU` | [`STOK`](01-stok-kart.md#stok) | matches BLKODU |

## ONODEME_SATIS

Prepaid sales

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `BLCRKODU` | bigint |  | Number of the linked record (`CARI.BLKODU`) |
| `BLSTKODU` | bigint |  | Number of the linked record (`STOK.BLKODU`) |
| `SATIS_TARIHI` | timestamp |  | Sales date |
| `MIKTARI` | double precision |  | Quantity |
| `GECERLILIK_TARIHI` | timestamp |  | Valid until |
| `FIYATI` | double precision |  | Price |
| `TUTARI` | double precision |  | Amount |
| `BLFTKODU` | bigint |  | Number of the linked record (`FATURA.BLKODU`) |
| `IPTAL` | smallint |  | Is cancelled? |
| `KAYDEDEN` | varchar | 20 | User who created the record |
| `DEGISTIREN` | varchar | 20 | User who last changed the record |
| `DEGISTIRME_TARIHI` | timestamp |  | Last change time |
| `GUNLUK_LIMIT` | integer |  | Daily limit |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLCRKODU` | [`CARI`](04-cari.md#cari) | matches BLKODU |
| `BLSTKODU` | [`STOK`](01-stok-kart.md#stok) | matches BLKODU |
| `BLFTKODU` | [`FATURA`](06-fatura.md#fatura) | matches BLKODU |

## ONODEME_DETAY

Lines of a prepayment

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `BLMASKODU` | bigint |  | Number of the parent record |
| `TARIHI` | timestamp |  | Date |
| `EVRAK_NO` | varchar | 30 | Document number |
| `MIKTARI` | double precision |  | Quantity |
| `ENTEGRASYON` | varchar | 30 | Link to the module that created the movement |

## TUPSU

Gas cylinder and water orders

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `BLCRKODU` | bigint |  | Number of the linked record (`CARI.BLKODU`) |
| `FIS_NO` | varchar | 30 | Slip number |
| `TARIHI` | timestamp |  | Date |
| `ACIKLAMA` | varchar | 100 | Description |
| `MUHASEBELENDI` | smallint |  | Has it been posted? |
| `TOPLAM_TUTAR` | double precision |  | Total amount |
| `KAYDEDEN` | varchar | 20 | User who created the record |
| `DEGISTIREN` | varchar | 20 | User who last changed the record |
| `DEGISTIRME_TARIHI` | timestamp |  | Last change time |
| `SILINDI` | smallint |  | Is deleted? Filter with `SILINDI = 0` in reports |
| `SUBE_KODU` | varchar | 30 | Branch code |
| `TESLIM_EDEN` | varchar | 50 | Person delivering |
| `TESLIM_TARIHI` | timestamp |  | Delivery date |
| `DEPO_ADI` | varchar | 30 | Warehouse name |
| `TESLIM_EDILDI` | smallint |  | Whether it was delivered |
| `TOPLAM_TUTAR_HAR` | double precision |  | Total amount of the transactions |
| `TOPLAM_TUTAR_DEG` | double precision |  | Total amount of the exchanges |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLCRKODU` | [`CARI`](04-cari.md#cari) | matches BLKODU |

## TUPSU_DT

Lines of a gas cylinder and water order

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `BLSTKODU` | bigint |  | Number of the linked record (`STOK.BLKODU`) |
| `STOKKODU` | varchar | 30 | Item code |
| `STOK_ADI` | varchar | 250 | Item name |
| `BIRIMI` | varchar | 15 | Unit |
| `MIKTARI` | double precision |  | Quantity |
| `FIYATI` | double precision |  | Price |
| `TUTARI` | double precision |  | Amount |
| `BLMASKODU` | bigint |  | Number of the parent record |
| `ARA_TUTAR` | double precision |  | Subtotal |
| `MUHASEBELENDI` | smallint |  | Has it been posted? |
| `DEP_MIKTARI` | double precision |  | Deposit quantity |
| `DEP_FIYATI` | double precision |  | Deposit price |
| `DEP_TUTAR` | double precision |  | Deposit amount |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLSTKODU` | [`STOK`](01-stok-kart.md#stok) | matches BLKODU |
| `BLMASKODU` | [`TUPSU`](#tupsu) | matches BLKODU * |

## TUPSU_DEGISIM

Gas cylinder exchange records

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `BLMASKODU` | bigint |  | Number of the parent record |
| `MIKTARI` | double precision |  | Quantity |
| `FIYATI` | double precision |  | Price |
| `TUTARI` | double precision |  | Amount |
| `ACIKLAMA` | varchar | 150 | Description |
| `MUHASEBELENDI` | smallint |  | Has it been posted? |
| `BLDOLUSTKODU` | bigint |  | Number of the linked record (`STOK.BLKODU`) |
| `BLBOSSTKODU` | bigint |  | Number of the linked record (`STOK.BLKODU`) |
| `BOS_STOKKODU` | varchar | 30 | Stock code of the empty container |
| `BOS_STOKADI` | varchar | 70 | Stock name of the empty container |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLMASKODU` | [`TUPSU`](#tupsu) | matches BLKODU * |
| `BLDOLUSTKODU` | [`STOK`](01-stok-kart.md#stok) | matches BLKODU * |
| `BLBOSSTKODU` | [`STOK`](01-stok-kart.md#stok) | matches BLKODU * |

## TUPSU_STOK_ESLESTIRME

Matching of full and empty cylinder items

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `FIYATI` | double precision |  | Price |
| `VARSAYILAN` | smallint |  | Is the default? |
| `BLDOLUSTKODU` | bigint |  | Number of the linked record (`STOK.BLKODU`) |
| `BLBOSSTKODU` | bigint |  | Number of the linked record (`STOK.BLKODU`) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLDOLUSTKODU` | [`STOK`](01-stok-kart.md#stok) | matches BLKODU * |
| `BLBOSSTKODU` | [`STOK`](01-stok-kart.md#stok) | matches BLKODU * |

## SATIR_IPTAL

Cancelled sales lines

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `BLFTKODU` | bigint |  | Number of the linked record (`FATURA.BLKODU`) |
| `BLSTKODU` | bigint |  | Number of the linked record (`STOK.BLKODU`) |
| `KAYDEDEN` | varchar | 20 | User who created the record |
| `KAYIT_TARIHI` | timestamp |  | Creation time |
| `STOK_ADI` | varchar | 250 | Item name |
| `BIRIMI` | varchar | 15 | Unit |
| `MIKTARI` | double precision |  | Quantity |
| `TUTARI` | double precision |  | Amount |
| `SUBE_KODU` | varchar | 30 | Branch code |
| `IPTAL_NEDENI` | varchar | 255 | Cancellation reason |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLFTKODU` | [`FATURA`](06-fatura.md#fatura) | matches BLKODU |
| `BLSTKODU` | [`STOK`](01-stok-kart.md#stok) | matches BLKODU |
