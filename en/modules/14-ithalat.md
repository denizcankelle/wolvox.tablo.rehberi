# Imports

[← Home](../README.md) · [Türkçe](../../moduller/14-ithalat.md) · 5 tables

| Table | Description |
|---|---|
| [`ITHALAT`](#ithalat) | Import files |
| [`ITHALAT_GIRIS`](#ithalat_giris) | Import receipts |
| [`ITHALAT_GIRIS_STOK`](#ithalat_giris_stok) | Items of an import receipt |
| [`ITHALAT_GIRIS_MALIYET`](#ithalat_giris_maliyet) | Additional costs of an import receipt |
| [`ITHALAT_GIRIS_SERINO`](#ithalat_giris_serino) | Serial numbers of an import receipt |

## ITHALAT

Import files

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `KODU` | varchar | 30 | Code |
| `ACIKLAMA` | varchar | 100 | Description |
| `DURUMU` | smallint |  | Status |
| `ACILIS_TARIHI` | timestamp |  | Opening date |
| `KAPANIS_TARIHI` | timestamp |  | Closing date |
| `BLCRKODU` | bigint |  | Number of the linked record (`CARI.BLKODU`) |
| `ULKE_TIPI` | smallint |  | Country type |
| `ULKE_KODU` | varchar | 10 | Country code |
| `ULKE_ADI` | varchar | 50 | Country name |
| `TESLIM_SEKLI` | smallint |  | Delivery method |
| `ODEME_SEKLI` | smallint |  | Payment method |
| `HESAP` | varchar | 6 | Account |
| `GUMRUK_KODU` | varchar | 10 | Customs code |
| `GUMRUK_ADI` | varchar | 100 | Customs name |
| `TASIMA_SEKLI` | smallint |  | Transport method |
| `MENSEI_ULKE_TIPI` | smallint |  | Origin country type |
| `MENSEI_ULKE_KODU` | varchar | 10 | Origin country code |
| `MENSEI_ULKE_ADI` | varchar | 50 | Origin country name |
| `KAYDEDEN` | varchar | 20 | User who created the record |
| `DEGISTIREN` | varchar | 20 | User who last changed the record |
| `KAYIT_TARIHI` | timestamp |  | Creation time |
| `DEGISTIRME_TARIHI` | timestamp |  | Last change time |
| `SUBE_KODU` | varchar | 30 | Branch code |
| `STOK_HESAP_KODU` | varchar | 30 | Item account code |
| `GUMRUK_BYN_TARIHI` | timestamp |  | Customs declaration date |
| `GUMRUK_BYN_NO` | varchar | 30 | Customs declaration number |
| `TASIYICI_BLCRKODU` | bigint |  | Number of the linked record (`CARI.BLKODU`) |
| `GUMRUK_MUSAVIR_BLCRKODU` | bigint |  | Number of the linked record (`CARI.BLKODU`) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLCRKODU` | [`CARI`](04-cari.md#cari) | matches BLKODU |
| `TASIYICI_BLCRKODU` | [`CARI`](04-cari.md#cari) | matches BLKODU * |
| `GUMRUK_MUSAVIR_BLCRKODU` | [`CARI`](04-cari.md#cari) | matches BLKODU * |

## ITHALAT_GIRIS

Import receipts

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `KODU` | varchar | 30 | Code |
| `ACIKLAMA` | varchar | 100 | Description |
| `TARIHI` | timestamp |  | Date |
| `KAYDEDEN` | varchar | 20 | User who created the record |
| `DEGISTIREN` | varchar | 20 | User who last changed the record |
| `KAYIT_TARIHI` | timestamp |  | Creation time |
| `DEGISTIRME_TARIHI` | timestamp |  | Last change time |
| `SUBE_KODU` | varchar | 30 | Branch code |
| `DEPO_ADI` | varchar | 30 | Warehouse name |
| `ITHALAT_BLKODU` | bigint |  | Number of the linked record (`ITHALAT.BLKODU`) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ITHALAT_BLKODU` | [`ITHALAT`](#ithalat) | matches BLKODU * |

## ITHALAT_GIRIS_STOK

Items of an import receipt

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `BLMASKODU` | bigint |  | Number of the parent record |
| `BLFHKODU` | bigint |  | Number of the linked record (`FATURAHR.BLKODU`) |
| `MIKTARI` | double precision |  | Quantity |
| `KPB_FIYATI` | double precision |  | Price (local currency) |
| `KPB_FIYATI_SON` | double precision |  | Last price (local currency) |
| `KPB_TUTARI` | double precision |  | Amount (local currency) |
| `KPB_TUTARI_SON` | double precision |  | Last amount (local currency) |
| `DVZ_FIYATI` | double precision |  | Price (foreign currency) |
| `DVZ_FIYATI_SON` | double precision |  | Last price (foreign currency) |
| `DVZ_TUTARI` | double precision |  | Amount (foreign currency) |
| `DVZ_TUTARI_SON` | double precision |  | Last amount (foreign currency) |
| `DOVIZ_ALIS` | double precision |  | Buying rate at document time |
| `DOVIZ_SATIS` | double precision |  | Selling rate at document time |
| `KPB_EKMLY_FIYATI` | double precision |  | Additional cost price, main currency |
| `KPB_EKMLY_TUTARI` | double precision |  | Additional cost amount, main currency |
| `DVZ_EKMLY_FIYATI` | double precision |  | Additional cost price, foreign currency |
| `DVZ_EKMLY_TUTARI` | double precision |  | Additional cost amount, foreign currency |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLMASKODU` | [`ITHALAT_GIRIS`](#ithalat_giris) | matches BLKODU * |
| `BLFHKODU` | [`FATURAHR`](06-fatura.md#faturahr) | matches BLKODU |

## ITHALAT_GIRIS_MALIYET

Additional costs of an import receipt

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `BLMASKODU` | bigint |  | Number of the parent record |
| `BLFHKODU` | bigint |  | Number of the linked record (`FATURAHR.BLKODU`) |
| `DAGITIM_SEKLI` | smallint |  | Allocation method |
| `DAGITIM_TUTARI` | double precision |  | Allocation amount |
| `BLFORMULKODU` | bigint |  | Number of the linked record (`ENBOY_FORMUL_TANIM.BLKODU`) |
| `TUM_URUNLERE_YANSIT` | smallint |  | Option to spread over all products |
| `DAGITILAN_TUTAR` | double precision |  | Amount distributed |
| `DAGITIM_BLFHKODLARI` | varchar | 500 | Invoice lines the amount was spread over |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLMASKODU` | [`ITHALAT_GIRIS`](#ithalat_giris) | matches BLKODU * |
| `BLFHKODU` | [`FATURAHR`](06-fatura.md#faturahr) | matches BLKODU |
| `BLFORMULKODU` | [`ENBOY_FORMUL_TANIM`](01-stok-kart.md#enboy_formul_tanim) | matches BLKODU |

## ITHALAT_GIRIS_SERINO

Serial numbers of an import receipt

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `BLSTKODU` | bigint |  | Number of the linked record (`STOK.BLKODU`) |
| `TUTAR_TURU` | smallint |  | Direction of the movement (1 in, 0 out) |
| `SERINO` | varchar | 100 | Serial number |
| `ANA_SERINO` | varchar | 100 | Main serial number |
| `TARIHI` | timestamp |  | Date |
| `OZEL_KODU` | varchar | 20 | Special code |
| `ACIKLAMA` | varchar | 60 | Description |
| `GARANTI_TARIHI` | timestamp |  | Warranty date |
| `SERVIS_NO` | varchar | 30 | Service slip number |
| `MIKTARI` | double precision |  | Quantity |
| `SON_KULLANMA_TARIHI` | timestamp |  | Expiry date |
| `URETIM_TARIHI` | timestamp |  | Production date |
| `BLIHKODU` | bigint |  | Number of the linked record (`ITHALAT_GIRIS_STOK.BLKODU`) |
| `BLIGKODU` | bigint |  | Number of the linked record (`ITHALAT_GIRIS.BLKODU`) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLSTKODU` | [`STOK`](01-stok-kart.md#stok) | matches BLKODU |
| `BLIGKODU` | [`ITHALAT_GIRIS`](#ithalat_giris) | matches BLKODU * |
| `BLIHKODU` | [`ITHALAT_GIRIS_STOK`](#ithalat_giris_stok) | matches BLKODU * |
