# Cheques, Notes and Currency

[← Home](../README.md) · [Türkçe](../../moduller/11-cek-doviz.md) · 7 tables

| Table | Description |
|---|---|
| [`CEK_SENET`](#cek_senet) | Cheques and promissory notes |
| [`CEK_SENET_DT`](#cek_senet_dt) | Movements of cheques and notes |
| [`CEK_SENET_BORDRO`](#cek_senet_bordro) | Cheque and note payrolls |
| [`GM_CEKSENET`](#gm_ceksenet) | General ledger links of cheques and notes |
| [`DOVIZ`](#doviz) | Currencies and rates |
| [`DOVIZ_HAREKET`](#doviz_hareket) | Currency movements |
| [`DOVIZ_BUROSU`](#doviz_burosu) | Exchange office transactions |

## CEK_SENET

Cheques and promissory notes

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `EVRAK_TURU` | smallint |  | Document type (1 customer cheque, 2 customer note, 3 own cheque, 4 own note) |
| `EVRAK_DURUMU` | smallint |  | Document status |
| `BANKA_DURUMU` | smallint |  | Bank status |
| `TARIHI` | timestamp |  | Date |
| `VADESI` | timestamp |  | Due date |
| `ODEME_TARIHI` | timestamp |  | Payment date |
| `BANKA_ADI` | varchar | 70 | Bank name |
| `KASA_ADI` | varchar | 20 | Cash account name |
| `EVRAK_NO` | varchar | 30 | Document number |
| `KESIDE_YERI` | varchar | 30 | Place of issue |
| `EVRAK_BANKA` | varchar | 40 | Bank of the document |
| `BANKA_SUBESI` | varchar | 30 | Bank branch |
| `BANKA_HESAPNO` | varchar | 32 | Bank account number |
| `KPBDVZ` | smallint |  | Whether the document is in local or foreign currency |
| `KPB_TUTARI` | double precision |  | Amount (local currency) |
| `DOVIZ_TUTARI` | double precision |  | Amount in foreign currency |
| `DOVIZ_BIRIMI` | varchar | 4 | Currency |
| `DOVIZ_ALIS` | double precision |  | Buying rate at document time |
| `DOVIZ_SATIS` | double precision |  | Selling rate at document time |
| `ODKS_ADI` | varchar | 50 | Payer's first name |
| `ODKS_SOYADI` | varchar | 50 | Payer's last name |
| `ODKS_UNVANI` | varchar | 250 | Payer's company name |
| `ODKS_TEL` | varchar | 15 | Payer's phone |
| `ODKS_ADRESI` | varchar | 250 | Payer's address |
| `KEFIL_ADI` | varchar | 50 | Guarantor name |
| `KEFIL_SOYADI` | varchar | 50 | Guarantor last name |
| `KEFIL_VERGI_NO` | varchar | 20 | Guarantor tax number |
| `KEFIL_VERGI_DR` | varchar | 250 | Guarantor tax office |
| `KEFIL_ADRESI` | varchar | 250 | Guarantor address |
| `KEFIL_TELEFON` | varchar | 20 | Guarantor phone |
| `CIRO1` | varchar | 100 | Endorsement 1 |
| `CIRO2` | varchar | 100 | Endorsement 2 |
| `NOT1` | varchar | 100 | Note 1 |
| `NOT2` | varchar | 100 | Note 2 |
| `TEMINAT_MI` | smallint |  | Is it a guarantee? |
| `KAYDEDEN` | varchar | 20 | User who created the record |
| `DEGISTIREN` | varchar | 20 | User who last changed the record |
| `DEGISTIRME_TARIHI` | timestamp |  | Last change time |
| `BLBNHSKODU` | bigint |  | Number of the linked record (`BANKA_HESAP.BLKODU`) |
| `SILINDI` | smallint |  | Is deleted? Filter with `SILINDI = 0` in reports |
| `BLCRKODU` | bigint |  | Number of the linked record (`CARI.BLKODU`) |
| `PROTESTO_OLDU` | smallint |  | Has it been protested? |
| `ODKS_CARIKODU` | varchar | 30 | Payer's account code |
| `CEK_TANIMI` | varchar | 30 | Cheque definition |
| `GM_ENTEGRASYON` | smallint |  | General ledger transfer information |
| `DOVIZ_HES_ISLE` | smallint |  | Post to the currency account? |
| `OZEL_KODU` | varchar | 20 | Special code |
| `DEVIR` | smallint |  | Is an opening (carry-forward) record? |
| `ASIL_BORCLU` | smallint |  | Principal debtor |
| `OZEL_KODU2` | varchar | 20 | Special code 2 |
| `OFFLINE_DURUM` | smallint |  | Offline synchronisation status |
| `SOURCE_APP` | varchar | 20 | Application that created the record |
| `ODENEN_TUTAR` | double precision |  | Paid amount |
| `KALAN_TUTAR` | double precision |  | Remaining amount |
| `CIROBLCRKODU` | bigint |  | Number of the linked record (`CARI.BLKODU`) |
| `HAVUZ_SISTEMI` | smallint |  | Pool system option |
| `TEMINAT_SENET_DEVIR` | double precision |  | Collateral note amount carried forward |
| `GM_PORTFOY_HSKODU` | varchar | 30 | Portfolio ledger account code |
| `ODENEN_TUTAR_DEVIR` | double precision |  | Paid amount carried forward |
| `PROTESTO_MASRAFI_KPB` | double precision |  | Protest fee, main currency |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLBNHSKODU` | [`BANKA_HESAP`](10-kasa-banka.md#banka_hesap) | matches BLKODU |
| `BLCRKODU` | [`CARI`](04-cari.md#cari) | matches BLKODU |
| `CIROBLCRKODU` | [`CARI`](04-cari.md#cari) | matches BLKODU * |

## CEK_SENET_DT

Movements of cheques and notes

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `BLCSKODU` | bigint |  | Number of the linked record (`CEK_SENET.BLKODU`) |
| `TARIHI` | timestamp |  | Date |
| `ISLEM_TIPI` | varchar | 50 | Transaction type |
| `ISLEM_KODU` | varchar | 50 | Transaction code |
| `EVRAK_NO` | varchar | 30 | Document number |
| `ACIKLAMA` | varchar | 100 | Description |
| `BAG_NO` | varchar | 30 | Link number (ties records of the same transaction) |
| `CS_DURUMU` | smallint |  | Status of the cheque or note |
| `BANKA_DURUMU` | smallint |  | Bank status |
| `BORDRO_NO` | varchar | 30 | Payroll slip number |
| `TICARI_UNVANI` | varchar | 250 | Company name |
| `CS_DURUMU_YENI` | smallint |  | New status of the cheque or note |
| `BANKA_DURUMU_YENI` | smallint |  | New status at the bank |
| `BLBNHSKODU` | bigint |  | Number of the linked record (`BANKA_HESAP.BLKODU`) |
| `BANKA_ADI` | varchar | 70 | Bank name |
| `SUBE_KODU` | varchar | 30 | Branch code |
| `CH_ISLEM_TURU` | smallint |  | Transaction type of the account movement |
| `ODEME_TUTARI` | double precision |  | Payment amount |
| `ODEME_KAYNAK` | varchar | 50 | Source of the payment |
| `BAG_NO2` | varchar | 30 | Link number (ties records of the same transaction) 2 |
| `ODEME_KPB_KARSILIGI` | double precision |  | Payment equivalent in the main currency |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLCSKODU` | [`CEK_SENET`](#cek_senet) | matches BLKODU |
| `BLBNHSKODU` | [`BANKA_HESAP`](10-kasa-banka.md#banka_hesap) | matches BLKODU |

## CEK_SENET_BORDRO

Cheque and note payrolls

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `BORDRO_NO` | varchar | 30 | Payroll slip number |
| `TARIHI` | timestamp |  | Date |
| `ACIKLAMA` | varchar | 100 | Description |
| `KAYDEDEN` | varchar | 20 | User who created the record |
| `DEGISTIREN` | varchar | 20 | User who last changed the record |
| `DEGISTIRME_TARIHI` | timestamp |  | Last change time |
| `ISLEM_TIPI` | smallint |  | Transaction type |
| `VALOR_TARIHI` | timestamp |  | Value date |
| `BLCRKODU` | bigint |  | Number of the linked record (`CARI.BLKODU`) |
| `OZEL_KODU` | varchar | 20 | Special code |
| `SUBE_KODU` | varchar | 30 | Branch code |
| `OFFLINE_DURUM` | smallint |  | Offline synchronisation status |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLCRKODU` | [`CARI`](04-cari.md#cari) | matches BLKODU |

## GM_CEKSENET

General ledger links of cheques and notes

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `SUBE_KODU` | varchar | 30 | Branch code |
| `MC_PORTFOY` | varchar | 30 | Account for customer cheques in portfolio |
| `MS_PORTFOY` | varchar | 30 | Account for customer notes in portfolio |
| `MC_TAKAS` | varchar | 30 | Account for customer cheques in clearing |
| `MS_TAKAS` | varchar | 30 | Account for customer notes in clearing |
| `MC_TEMINAT` | varchar | 30 | Account for customer cheques given as collateral |
| `MS_TEMINAT` | varchar | 30 | Account for customer notes given as collateral |
| `KS_ODENMEDI` | varchar | 30 | Account for own unpaid notes |
| `KS_TEMINAT` | varchar | 30 | Account for own notes given as collateral |
| `KC_ODENMEDI` | varchar | 30 | Account for own unpaid cheques |
| `MC_BANKAKREDI` | varchar | 30 | Account for customer cheques in a bank loan |

## DOVIZ

Currencies and rates

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `DOVIZ_BIRIMI` | varchar | 25 | Currency |
| `DOVIZ_SIMGESI` | varchar | 4 | Currency symbol |
| `TARIHI` | timestamp |  | Date |
| `ALIS_FIYATI` | double precision |  | Purchase price |
| `SATIS_FIYATI` | double precision |  | Sales price |
| `OZEL_KODU` | varchar | 15 | Special code |
| `PARA_ORANI` | smallint |  | Number of units the rate is given for (divide for currencies quoted per 100) |
| `NOT_1` | varchar | 60 | Note 1 |
| `NOT_2` | varchar | 60 | Note 2 |
| `KAYDEDEN` | varchar | 20 | User who created the record |
| `DEGISTIREN` | varchar | 20 | User who last changed the record |
| `DEGISTIRME_TARIHI` | timestamp |  | Last change time |
| `GUNLUK_KUR_UYARISI` | smallint |  | Daily exchange rate alert option |
| `KUR_HASSASIYETI` | integer |  | Decimal precision of the rate |
| `KUCUK_BIRIMI` | varchar | 25 | Minor currency unit |
| `KUCUK_SIMGESI` | varchar | 4 | Symbol of the minor currency unit |

## DOVIZ_HAREKET

Currency movements

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `DOVIZ_BIRIMI` | varchar | 4 | Currency |
| `ALIS_FIYATI` | double precision |  | Purchase price |
| `SATIS_FIYATI` | double precision |  | Sales price |
| `TARIHI` | timestamp |  | Date |
| `OZEL_KODU` | varchar | 20 | Special code |
| `ACIKLAMA` | varchar | 60 | Description |
| `KAYDEDEN` | varchar | 20 | User who created the record |
| `DEGISTIREN` | varchar | 20 | User who last changed the record |
| `DEGISTIRME_TARIHI` | timestamp |  | Last change time |
| `SUBE_KODU` | varchar | 30 | Branch code |
| `KAYIT_TARIHI` | timestamp |  | Creation time |

## DOVIZ_BUROSU

Exchange office transactions

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `BLCRKODU` | bigint |  | Number of the linked record (`CARI.BLKODU`) |
| `ISLEM_TARIHI` | timestamp |  | Transaction date |
| `TUTAR_TURU` | smallint |  | Direction of the movement (1 in, 0 out) |
| `DOVIZ_TUTARI` | double precision |  | Amount in foreign currency |
| `DOVIZ_BIRIMI` | varchar | 4 | Currency |
| `DOVIZ_ALIS` | double precision |  | Buying rate at document time |
| `DOVIZ_SATIS` | double precision |  | Selling rate at document time |
| `KPB_TUTARI` | double precision |  | Amount (local currency) |
| `YUVARLAMA_TUTARI` | double precision |  | Rounding amount |
| `KAYDEDEN` | varchar | 20 | User who created the record |
| `DEGISTIREN` | varchar | 20 | User who last changed the record |
| `DEGISTIRME_TARIHI` | timestamp |  | Last change time |
| `SUBE_KODU` | varchar | 30 | Branch code |
| `CIKAN_KASA` | varchar | 20 | Cash box paid out from |
| `GIREN_KASA` | varchar | 20 | Cash box paid into |
| `ALINACAK_TUTAR` | double precision |  | Amount to receive |
| `ALINAN_TUTAR` | double precision |  | Amount received |
| `PARA_USTU` | double precision |  | Change given |
| `BLKHKODU1` | bigint |  | Number of the linked record (`KASAHR.BLKODU`) |
| `BLKHKODU2` | bigint |  | Number of the linked record (`KASAHR.BLKODU`) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLCRKODU` | [`CARI`](04-cari.md#cari) | matches BLKODU |
| `BLKHKODU1` | [`KASAHR`](10-kasa-banka.md#kasahr) | matches BLKODU * |
| `BLKHKODU2` | [`KASAHR`](10-kasa-banka.md#kasahr) | matches BLKODU * |
