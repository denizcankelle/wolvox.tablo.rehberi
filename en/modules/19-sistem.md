# System and Settings

[← Home](../README.md) · [Türkçe](../../moduller/19-sistem.md) · 17 tables

| Table | Description |
|---|---|
| [`AYAR`](#ayar) | Program settings |
| [`SUBE_AYAR`](#sube_ayar) | Branches and their settings * |
| [`ZORUNLU_ALANLAR`](#zorunlu_alanlar) | Mandatory field definitions |
| [`OZELALANGRUP`](#ozelalangrup) | Custom field groups |
| [`OZELALANTANIM`](#ozelalantanim) | Custom field definitions |
| [`KULLANICI_OZELRAPOR`](#kullanici_ozelrapor) | Custom reports of a user * |
| [`LANG_CUSTOMIZE`](#lang_customize) | Custom translations of screen texts |
| [`DEGISIM_LOG`](#degisim_log) | Record change log |
| [`BELGELOG`](#belgelog) | Document transaction log * |
| [`BELGEKILIT`](#belgekilit) | Locks of open documents * |
| [`USERLOGIN_LOG`](#userlogin_log) | User login log * |
| [`WEBENT_LOG_TABLE`](#webent_log_table) | Web integration change log |
| [`OFFLINE_UPDATE_LOG`](#offline_update_log) | Offline synchronisation log * |
| [`FRANCHISESYNC`](#franchisesync) | Franchise synchronisation records * |
| [`DOKUMAN_KAYIT`](#dokuman_kayit) | Documents attached to records * |
| [`EVENTS`](#events) | Calendar events * |
| [`RESOURCES`](#resources) | Calendar resources (people, vehicles and so on) * |

## AYAR

Program settings

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `PARA_BIRIMI` | varchar | 25 | Currency |
| `PARA_ORAN` | smallint |  | Money rate |
| `DOVIZ_KULLAN` | smallint |  | Uses foreign currency? |
| `DOVIZ_BIRIMI` | varchar | 4 | Currency |
| `DOVIZ_HASSASIYET` | smallint |  | Currency number of decimal places |
| `DOVIZ_ISLEMI_1` | smallint |  | Currency transaction 1 |
| `DOVIZ_ISLEMI_2` | smallint |  | Currency transaction 2 |
| `DOVIZ_ISLEMI_3` | smallint |  | Currency transaction 3 |
| `DOVIZ_ISLEMI_4` | smallint |  | Currency transaction 4 |
| `ONAY_TARIHI` | timestamp |  | Approval date |
| `KASA_ADI` | varchar | 20 | Cash account name |
| `DEPO_ADI` | varchar | 30 | Warehouse name |
| `SERINO_GUN` | smallint |  | Serial number day |
| `SERINO_AY` | smallint |  | Serial number month |
| `SERINO_YIL` | smallint |  | Serial number year |
| `STOK_LIMIT_KONTROL` | smallint |  | Stock limit check |
| `GM_ENTEGRASYON_TIPI` | smallint |  | General ledger transfer type |
| `GM_BONUS_HESAP_KODU` | varchar | 30 | Bonus ledger account code |
| `STOK_BARKOD_TIPI` | smallint |  | Item barcode type |
| `STOK_BARKOD_ULKE` | varchar | 3 | Country code of the item barcode |
| `BIRIM_UCRETI_ELEKTRIK` | double precision |  | Electricity unit fee |
| `STOK_ALIS_FIYATI_KONTROL` | smallint |  | Purchase price check |
| `GENEL_BLOB` | blob |  | Extra data (binary) |
| `SERINO_ISLEMTURU` | smallint |  | Serial number transaction type |
| `BONUS_MATRAHI` | smallint |  | Bonus tax base |
| `STOK_BIRIMI` | varchar | 15 | Item unit |
| `STOK_BAKIYE_UYARI` | smallint |  | Item balance alert |
| `BONUS_ODEME_TIPI` | smallint |  | Bonus payment type |
| `CARI_KREDI_LIMIT_UYARI` | smallint |  | Account credit limit alert |

## SUBE_AYAR

Branches and their settings *

> This table was seen in only one source; check its name and fields in your installation.

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `HESAPKODU_100` | varchar | 30 | Code of the 100 cash account |
| `HESAPKODU_120` | varchar | 30 | Code of the 120 receivables account |
| `SUBE_KODU` | varchar | 30 | Branch code |
| `HESAPKODU_131` | varchar | 30 | Code of the 131 account |

## ZORUNLU_ALANLAR

Mandatory field definitions

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | double precision |  | Record number (primary key) |
| `TABLO_ADI` | varchar | 40 | Table name |
| `ALAN_ADI` | varchar | 40 | Field name |
| `ALAN_TIPI` | smallint |  | Field type |
| `MODUL_KODU` | varchar | 40 | Module code |

## OZELALANGRUP

Custom field groups

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `BASLIK` | varchar | 25 | Title |
| `AKTIF` | smallint |  | Is active? (1 active, 0 inactive) |
| `MODUL` | varchar | 30 | Module |
| `SIRALAMA` | integer |  | Sort order |

## OZELALANTANIM

Custom field definitions

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `BASLIK` | varchar | 25 | Title |
| `AKTIF` | smallint |  | Is active? (1 active, 0 inactive) |
| `SIRALAMA` | integer |  | Sort order |
| `UZUNLUK` | integer |  | Length |

## KULLANICI_OZELRAPOR

Custom reports of a user *

> This table was seen in only one source; check its name and fields in your installation.

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `SURUM` | smallint |  | Version |
| `KAYDEDEN` | varchar | 20 | User who created the record |
| `DEGISTIREN` | varchar | 20 | User who last changed the record |
| `KAYIT_TARIHI` | timestamp |  | Creation time |
| `DEGISTIRME_TARIHI` | timestamp |  | Last change time |

## LANG_CUSTOMIZE

Custom translations of screen texts

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `ORJ_TEXT` | varchar | 100 | Original text |
| `TRS_TEXT` | varchar | 100 | Translated text |

## DEGISIM_LOG

Record change log

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `TARIHI` | timestamp |  | Date |
| `TABLO_ADI` | varchar | 32 | Table name |
| `BLMASKODU` | bigint |  | Number of the parent record |
| `KULLANICI` | varchar | 20 | User |

## BELGELOG

Document transaction log *

> This table was seen in only one source; check its name and fields in your installation.

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `KAYIT_TARIHI` | timestamp |  | Creation time |
| `MODUL` | varchar | 20 | Module |
| `BLMASKODU` | bigint |  | Number of the parent record |
| `BASLIK` | varchar | 50 | Title |
| `ACIKLAMA` | varchar | 250 | Description |
| `OKUNDU` | smallint |  | Has it been read? |

## BELGEKILIT

Locks of open documents *

> This table was seen in only one source; check its name and fields in your installation.

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `KAYIT_TARIHI` | timestamp |  | Creation time |
| `BLMASKODU` | bigint |  | Number of the parent record |

## USERLOGIN_LOG

User login log *

> This table was seen in only one source; check its name and fields in your installation.

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `TARIHI` | timestamp |  | Date |
| `ACIKLAMA` | varchar | 150 | Description |

## WEBENT_LOG_TABLE

Web integration change log

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `MODUL` | varchar | 64 | Module |
| `TARIHI` | timestamp |  | Date |
| `DURUMU` | varchar | 1 | Status |
| `STOKKODU` | varchar | 30 | Item code |

## OFFLINE_UPDATE_LOG

Offline synchronisation log *

> This table was seen in only one source; check its name and fields in your installation.

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `MODUL` | varchar | 64 | Module |
| `TARIHI` | timestamp |  | Date |
| `DURUMU` | varchar | 1 | Status |
| `OFFLINE_GUID` | varchar | 40 | Offline synchronisation ID |

## FRANCHISESYNC

Franchise synchronisation records *

> This table was seen in only one source; check its name and fields in your installation.

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `TABLO` | varchar | 50 | Table |

## DOKUMAN_KAYIT

Documents attached to records *

> This table was seen in only one source; check its name and fields in your installation.

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `ACIKLAMA` | varchar | 150 | Description |
| `DURUMU` | smallint |  | Status |
| `OZEL_KODU1` | varchar | 20 | Special code 1 |
| `OZEL_KODU2` | varchar | 20 | Special code 2 |
| `OZEL_KODU3` | varchar | 20 | Special code 3 |
| `GRUBU` | varchar | 35 | Main group |
| `ARA_GRUBU` | varchar | 35 | Middle group |
| `ALT_GRUBU` | varchar | 35 | Sub group |
| `BLCRKODU` | bigint |  | Number of the linked record (`CARI.BLKODU`) |
| `BLSTKODU` | bigint |  | Number of the linked record (`STOK.BLKODU`) |
| `NOTLAR` | blob |  | Notes |
| `TARIHI` | timestamp |  | Date |
| `KAYDEDEN` | varchar | 20 | User who created the record |
| `DEGISTIREN` | varchar | 20 | User who last changed the record |
| `KAYIT_TARIHI` | timestamp |  | Creation time |
| `DEGISTIRME_TARIHI` | timestamp |  | Last change time |
| `SUBE_KODU` | varchar | 30 | Branch code |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLCRKODU` | [`CARI`](04-cari.md#cari) | matches BLKODU |
| `BLSTKODU` | [`STOK`](01-stok-kart.md#stok) | matches BLKODU |

## EVENTS

Calendar events *

> This table was seen in only one source; check its name and fields in your installation.

> The field list is not complete; only fields with a clear meaning are listed.

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DESCRIPTION` | varchar | 255 | Description |
| `NOTES` | varchar | 3000 | Note |
| `BLCRKODU` | varchar | 10 | Number of the linked record (`CARI.BLKODU`) |
| `TIPI` | varchar | 20 | Type |
| `DURUMU` | varchar | 4 | Status |
| `BLKAMPANYAKODU` | varchar | 10 | Number of the linked record (`KAMPANYA.BLKODU`) |
| `BLFIRSATKODU` | varchar | 10 | Number of the linked record (`FIRSAT.BLKODU`) |
| `KAYDEDEN` | varchar | 20 | User who created the record |
| `DEGISTIREN` | varchar | 20 | User who last changed the record |
| `DEGISTIRME_TARIHI` | timestamp |  | Last change time |
| `KODU` | varchar | 30 | Code |
| `ENTEGRASYON` | varchar | 30 | Link to the module that created the movement |
| `OZEL_KODU1` | varchar | 30 | Special code 1 |
| `OZEL_KODU2` | varchar | 30 | Special code 2 |
| `OZEL_KODU3` | varchar | 30 | Special code 3 |
| `BLCARIYETKILIKODU` | bigint |  | Number of the linked record (`CARI_YETKILI.BLKODU`) |
| `KAYIT_TARIHI` | timestamp |  | Creation time |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLCRKODU` | [`CARI`](04-cari.md#cari) | matches BLKODU |
| `BLKAMPANYAKODU` | [`KAMPANYA`](03-fiyat.md#kampanya) | matches BLKODU |
| `BLFIRSATKODU` | [`FIRSAT`](05-crm.md#firsat) | matches BLKODU |
| `BLCARIYETKILIKODU` | [`CARI_YETKILI`](04-cari.md#cari_yetkili) | matches BLKODU |

## RESOURCES

Calendar resources (people, vehicles and so on) *

> This table was seen in only one source; check its name and fields in your installation.

> The field list is not complete; only fields with a clear meaning are listed.

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DESCRIPTION` | varchar | 255 | Description |
| `NOTES` | varchar | 255 | Note |
