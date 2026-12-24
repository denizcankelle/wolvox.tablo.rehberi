# Cost Accounting

[← Home](../README.md) · [Türkçe](../../moduller/13-maliyet.md) · 14 tables

| Table | Description |
|---|---|
| [`MLYMUH_DONEM`](#mlymuh_donem) | Cost accounting periods * |
| [`MLYMUH_DAGITIM`](#mlymuh_dagitim) | Expense allocation definitions * |
| [`MLYMUH_DAGITIM_DETAY`](#mlymuh_dagitim_detay) | Lines of an expense allocation * |
| [`MLYMUH_GENEL_GIDER`](#mlymuh_genel_gider) | Production overheads * |
| [`MLYMUH_GENEL_GIDER_HESKODU`](#mlymuh_genel_gider_heskodu) | Ledger accounts of an overhead * |
| [`MM_DONEM`](#mm_donem) | Cost centre periods * |
| [`MM_GIDER`](#mm_gider) | Cost centre expenses * |
| [`MM_GIDER_DETAY`](#mm_gider_detay) | Lines of a cost centre expense * |
| [`MM_DAGITIM_GIDER`](#mm_dagitim_gider) | Allocated expenses * |
| [`MM_DAGITIM_URETIM`](#mm_dagitim_uretim) | Allocation of expenses to production * |
| [`MM_DAGITIM_YEVMIYE`](#mm_dagitim_yevmiye) | Journal entries of an expense allocation * |
| [`MM_ILKMADDE`](#mm_ilkmadde) | Raw material slips * |
| [`MM_ILKMADDE_DETAY`](#mm_ilkmadde_detay) | Lines of a raw material slip * |
| [`MM_ILKMADDE_SERINO`](#mm_ilkmadde_serino) | Serial numbers of a raw material line * |

## MLYMUH_DONEM

Cost accounting periods *

> This table was seen in only one source; check its name and fields in your installation.

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `BSL_TARIHI` | timestamp |  | Start date |
| `BTS_TARIHI` | timestamp |  | End date |
| `DAGITIM_TIPI2` | smallint |  | Allocation type 2 |

## MLYMUH_DAGITIM

Expense allocation definitions *

> This table was seen in only one source; check its name and fields in your installation.

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `MODUL_KODU` | varchar | 15 | Module code |
| `TOPLAM` | double precision |  | Total |
| `DAGITIM_TIPI` | smallint |  | Allocation type |
| `DAGITIM_BIRIMI` | varchar | 25 | Allocation unit |

## MLYMUH_DAGITIM_DETAY

Lines of an expense allocation *

> This table was seen in only one source; check its name and fields in your installation.

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `BLMASKODU` | bigint |  | Number of the parent record |
| `MODUL_KODU` | varchar | 15 | Module code |
| `TUTAR` | double precision |  | Amount |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLMASKODU` | [`MLYMUH_DAGITIM`](#mlymuh_dagitim) | matches BLKODU * |

## MLYMUH_GENEL_GIDER

Production overheads *

> This table was seen in only one source; check its name and fields in your installation.

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `KODU` | varchar | 30 | Code |
| `ADI` | varchar | 50 | Name |
| `ACIKLAMA` | varchar | 100 | Description |
| `BIRIMI` | varchar | 15 | Unit |
| `TIPI` | smallint |  | Type |
| `MODUL_KODU` | varchar | 10 | Module code |
| `DURUMU` | smallint |  | Status |
| `SIRA_NO` | smallint |  | Line number |

## MLYMUH_GENEL_GIDER_HESKODU

Ledger accounts of an overhead *

> This table was seen in only one source; check its name and fields in your installation.

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `BLMASKODU` | bigint |  | Number of the parent record |
| `HESAP_KODU` | varchar | 30 | Account code |
| `HESAP_ADI` | varchar | 250 | Account name |
| `MODUL_KODU` | varchar | 10 | Module code |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLMASKODU` | [`MLYMUH_GENEL_GIDER`](#mlymuh_genel_gider) | matches BLKODU * |

## MM_DONEM

Cost centre periods *

> This table was seen in only one source; check its name and fields in your installation.

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `BASLANGIC_TARIHI` | timestamp |  | Start date |
| `BITIS_TARIHI` | timestamp |  | End date |
| `DONEM_TANIMI` | varchar | 100 | Period definition |
| `ACIKLAMA` | varchar | 100 | Description |

## MM_GIDER

Cost centre expenses *

> This table was seen in only one source; check its name and fields in your installation.

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `GIDER_KODU` | varchar | 30 | Expense code |
| `GIDER_TANIMI` | varchar | 100 | Expense definition |
| `AKTIF` | smallint |  | Is active? (1 active, 0 inactive) |
| `ACIKLAMA` | varchar | 100 | Description |

## MM_GIDER_DETAY

Lines of a cost centre expense *

> This table was seen in only one source; check its name and fields in your installation.

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `HESAP_KODU` | varchar | 30 | Account code |
| `HESAP_ADI` | varchar | 250 | Account name |
| `GIDER_YANSIMA_HESKODU` | varchar | 30 | Expense reflection account code |

## MM_DAGITIM_GIDER

Allocated expenses *

> This table was seen in only one source; check its name and fields in your installation.

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `URUN_TIPI` | smallint |  | Product type |
| `BLSTKODU` | bigint |  | Number of the linked record (`STOK.BLKODU`) |
| `STOKKODU` | varchar | 30 | Item code |
| `STOK_ADI` | varchar | 250 | Item name |
| `DEPO_ADI` | varchar | 30 | Warehouse name |
| `URETIM_KODU` | varchar | 30 | Production number |
| `URETILEN_MIKTAR` | double precision |  | Produced quantity |
| `GIDER_TUTARI` | double precision |  | Expense amount |
| `SIRALAMA` | integer |  | Sort order |
| `SEVIYE` | integer |  | Level |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLSTKODU` | [`STOK`](01-stok-kart.md#stok) | matches BLKODU |

## MM_DAGITIM_URETIM

Allocation of expenses to production *

> This table was seen in only one source; check its name and fields in your installation.

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `URUN_TIPI` | smallint |  | Product type |
| `DAGITIM_TURU` | smallint |  | Allocation type |
| `BLSTKODU` | bigint |  | Number of the linked record (`STOK.BLKODU`) |
| `STOKKODU` | varchar | 30 | Item code |
| `STOK_ADI` | varchar | 250 | Item name |
| `DEPO_ADI` | varchar | 30 | Warehouse name |
| `URETIM_KODU` | varchar | 30 | Production number |
| `URETILEN_MIKTAR` | double precision |  | Produced quantity |
| `GIDER_TUTARI` | double precision |  | Expense amount |
| `GENEL_TOPLAM` | double precision |  | Grand total |
| `SIRALAMA` | integer |  | Sort order |
| `SEVIYE` | integer |  | Level |
| `KAYIT_TARIHI` | timestamp |  | Creation time |
| `KAYDEDEN` | varchar | 20 | User who created the record |
| `DEGISTIREN` | varchar | 20 | User who last changed the record |
| `DEGISTIRME_TARIHI` | timestamp |  | Last change time |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLSTKODU` | [`STOK`](01-stok-kart.md#stok) | matches BLKODU |

## MM_DAGITIM_YEVMIYE

Journal entries of an expense allocation *

> This table was seen in only one source; check its name and fields in your installation.

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `GIDER_TANIMI` | varchar | 100 | Expense definition |
| `HESAP_KODU` | varchar | 30 | Account code |
| `HESAP_ADI` | varchar | 250 | Account name |
| `GIDER_TUTARI` | double precision |  | Expense amount |
| `KALAN_TUTAR` | double precision |  | Remaining amount |
| `GIDER_YANSIMA_HESKODU` | varchar | 30 | Expense reflection account code |

## MM_ILKMADDE

Raw material slips *

> This table was seen in only one source; check its name and fields in your installation.

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `KAYIT_TARIHI` | timestamp |  | Creation time |
| `EVRAK_NO` | varchar | 30 | Document number |
| `OZEL_KODU` | varchar | 20 | Special code |
| `DEPO_ADI` | varchar | 30 | Warehouse name |
| `DOVIZ_BIRIMI` | varchar | 4 | Currency |
| `ACIKLAMA` | varchar | 250 | Description |
| `SUBE_KODU` | varchar | 30 | Branch code |
| `KAYDEDEN` | varchar | 20 | User who created the record |
| `DEGISTIREN` | varchar | 20 | User who last changed the record |
| `DEGISTIRME_TARIHI` | timestamp |  | Last change time |

## MM_ILKMADDE_DETAY

Lines of a raw material slip *

> This table was seen in only one source; check its name and fields in your installation.

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `BLSTKODU` | bigint |  | Number of the linked record (`STOK.BLKODU`) |
| `STOKKODU` | varchar | 30 | Item code |
| `STOK_ADI` | varchar | 250 | Item name |
| `DEPO_ADI` | varchar | 30 | Warehouse name |
| `URETIM_KODU` | varchar | 30 | Production number |
| `SATIR_ACIKLAMASI` | varchar | 250 | Line description |
| `BIRIMI` | varchar | 15 | Unit |
| `BIRIMI_2` | varchar | 15 | Second unit |
| `BIRIM_CARPANI` | double precision |  | Unit conversion factor |
| `BIRIMLER` | blob |  | Unit details |
| `DOVIZ_BIRIMI` | varchar | 4 | Currency |
| `DOVIZ_KUR_SATIS` | double precision |  | Selling exchange rate |
| `MIKTARI` | double precision |  | Quantity |
| `FIYATI` | double precision |  | Price |
| `KPB_FIYATI` | double precision |  | Price (local currency) |
| `DVZ_FIYATI` | double precision |  | Price (foreign currency) |
| `SERINO_KULLAN` | smallint |  | Uses serial numbers? |
| `MALIYET_TIPI` | smallint |  | Cost type |
| `MALIYET_EK` | smallint |  | Additional cost |
| `MALIYET_TUTARI` | double precision |  | Cost amount |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLSTKODU` | [`STOK`](01-stok-kart.md#stok) | matches BLKODU |

## MM_ILKMADDE_SERINO

Serial numbers of a raw material line *

> This table was seen in only one source; check its name and fields in your installation.

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `BLSTKODU` | bigint |  | Number of the linked record (`STOK.BLKODU`) |
| `TARIHI` | timestamp |  | Date |
| `SERINO` | varchar | 100 | Serial number |
| `ANA_SERINO` | varchar | 100 | Main serial number |
| `OZEL_KODU` | varchar | 20 | Special code |
| `ACIKLAMA` | varchar | 250 | Description |
| `MIKTARI` | double precision |  | Quantity |
| `SON_KULLANMA_TARIHI` | timestamp |  | Expiry date |
| `URETIM_TARIHI` | timestamp |  | Production date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLSTKODU` | [`STOK`](01-stok-kart.md#stok) | matches BLKODU |
