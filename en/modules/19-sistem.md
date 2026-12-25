# System and Settings

[← Home](../README.md) · [Türkçe](../../moduller/19-sistem.md) · 21 tables

| Table | Description |
|---|---|
| [`AYAR`](#ayar) | Program settings |
| [`SUBE_AYAR`](#sube_ayar) | Branches and their settings |
| [`ZORUNLU_ALANLAR`](#zorunlu_alanlar) | Mandatory field definitions |
| [`OZELALANGRUP`](#ozelalangrup) | Custom field groups |
| [`OZELALANTANIM`](#ozelalantanim) | Custom field definitions |
| [`KULLANICI_OZELRAPOR`](#kullanici_ozelrapor) | Custom reports of a user |
| [`LANG_CUSTOMIZE`](#lang_customize) | Custom translations of screen texts |
| [`DEGISIM_LOG`](#degisim_log) | Record change log |
| [`BELGELOG`](#belgelog) | Document transaction log |
| [`BELGEKILIT`](#belgekilit) | Locks of open documents |
| [`USERLOGIN_LOG`](#userlogin_log) | User login log |
| [`WEBENT_LOG_TABLE`](#webent_log_table) | Web integration change log |
| [`OFFLINE_UPDATE_LOG`](#offline_update_log) | Offline synchronisation log |
| [`FRANCHISESYNC`](#franchisesync) | Franchise synchronisation records |
| [`DOKUMAN_KAYIT`](#dokuman_kayit) | Documents attached to records |
| [`EVENTS`](#events) | Calendar events |
| [`RESOURCES`](#resources) | Calendar resources (people, vehicles and so on) |
| [`GENELKAPSAM`](#genelkapsam) | General scope definitions |
| [`GEN_IDT`](#gen_idt) | Record number generators |
| [`SCRIPT`](#script) | Scripts attached to screen events * |
| [`CUSTOMER_LOG`](#customer_log) | Log of program and computer information * |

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

Branches and their settings

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `HESAPKODU_100` | varchar | 30 | Code of the 100 cash account |
| `HESAPKODU_120` | varchar | 30 | Code of the 120 receivables account |
| `SUBE_KODU` | varchar | 30 | Branch code |
| `HESAPKODU_131` | varchar | 30 | Code of the 131 account |
| `HESAPKODU_130` | varchar | 30 | Code of account 130 |
| `HESAPKODU_IPTALNOSHOW` | varchar | 30 | Account code for cancellation and no-show income |
| `HESAPKODU_OTELMUSTERI` | varchar | 30 | Hotel customer account code |
| `HESAPKODU_OTELMUSTERI_ALIS` | varchar | 30 | Hotel customer purchase account code |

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

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `BASLIK` | varchar | 25 | Title |
| `AKTIF` | smallint |  | Is active? (1 active, 0 inactive) |
| `SIRALAMA` | integer |  | Sort order |
| `UZUNLUK` | integer |  | Length |
| `BLGRUPKODU` | bigint |  | Number of the linked group record |
| `VERITIPI` | integer |  | Data type |
| `SECENEKLER` | blob |  | Choices |
| `FILTRELEMEAKTIF` | smallint |  | Filtering option |
| `DISPLAYFORMAT` | varchar | 20 | Display format |
| `COMBO_READONLY` | smallint |  | Whether the drop-down list only allows picking * |

## KULLANICI_OZELRAPOR

Custom reports of a user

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
| `DBINDEX` | smallint |  | Database index |
| `RAPORADI` | varchar | 100 | Report name |
| `PRGKODU` | varchar | 20 | Program code |
| `SQL` | blob |  | SQL query |
| `PARAMS` | blob |  | Parameters |
| `PARAMSTYPE` | blob |  | Parameter types |
| `ONCALCFIELDS` | blob |  | Script run when fields are calculated |
| `ONGETCELLPARAMS` | blob |  | Script that sets the cell appearance |
| `GRIDDBLCLICK` | blob |  | Script run on a double click in the grid |
| `YETKILER` | blob |  | Permissions |
| `PSSCRIPT` | smallint |  | Option to use scripts |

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

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `TARIHI` | timestamp |  | Date |
| `TABLO_ADI` | varchar | 32 | Table name |
| `BLMASKODU` | bigint |  | Number of the parent record |
| `KULLANICI` | varchar | 20 | User |
| `DEGISIM_LOGU` | blob |  | Change log |
| `MAKINE_ID` | varchar | 25 | Computer identifier |
| `UYGULAMA` | varchar | 50 | Application |

## BELGELOG

Document transaction log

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
| `BLMASKODU2` | bigint |  | Number of the second parent record |
| `OKUNDU_TARIHI` | timestamp |  | Time it was read |
| `DOUBLE_ALAN1` | double precision |  | Extra decimal field |
| `INT_ALAN1` | bigint |  | Extra integer field |

## BELGEKILIT

Locks of open documents

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `KAYIT_TARIHI` | timestamp |  | Creation time |
| `BLMASKODU` | bigint |  | Number of the parent record |
| `KILITLEYEN` | varchar | 100 | User who locked it |
| `MODULADI` | varchar | 30 | Module name |

## USERLOGIN_LOG

User login log

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `TARIHI` | timestamp |  | Date |
| `ACIKLAMA` | varchar | 150 | Description |
| `USER_NAME` | varchar | 50 | User name |
| `USER_AGENT` | varchar | 150 | Browser information |
| `USER_SESSION` | varchar | 150 | Session identifier |
| `USER_IP` | varchar | 50 | IP address of the user |

## WEBENT_LOG_TABLE

Web integration change log

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `MODUL` | varchar | 64 | Module |
| `TARIHI` | timestamp |  | Date |
| `DURUMU` | varchar | 1 | Status |
| `STOKKODU` | varchar | 30 | Item code |
| `BLMODULKODU` | bigint |  | Number of the changed record |
| `BAGKODU` | varchar | 64 | Link code * |
| `CLIENTKODU` | varchar | 32 | Client code |

## OFFLINE_UPDATE_LOG

Offline synchronisation log

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `MODUL` | varchar | 64 | Module |
| `TARIHI` | timestamp |  | Date |
| `DURUMU` | varchar | 1 | Status |
| `OFFLINE_GUID` | varchar | 40 | Offline synchronisation ID |
| `BLMODULKODU` | bigint |  | Number of the changed record |

## FRANCHISESYNC

Franchise synchronisation records

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `TABLO` | varchar | 50 | Table |
| `REMOTEBLKODU` | bigint |  | Record number in the remote system |
| `LOCALBLKODU` | bigint |  | Number of the local record |

## DOKUMAN_KAYIT

Documents attached to records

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
| `DOKUMAN_NO` | varchar | 30 | Document number |
| `UYARI_TARIHI` | timestamp |  | Alert date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLCRKODU` | [`CARI`](04-cari.md#cari) | matches BLKODU |
| `BLSTKODU` | [`STOK`](01-stok-kart.md#stok) | matches BLKODU |

## EVENTS

Calendar events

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
| `RECORDID` | integer |  | Record number |
| `STARTTIME` | timestamp |  | Start time |
| `ENDTIME` | timestamp |  | End time |
| `RESOURCEID` | varchar | 20 | Resource number |
| `CATEGORY` | integer |  | Category |
| `ALLDAYEVENT` | varchar | 1 | All-day event option |
| `DINGPATH` | varchar | 255 | Path of the alert sound |
| `ALARMSET` | varchar | 1 | Alarm set option |
| `ALARMADVANCE` | integer |  | How far ahead the alarm sounds |
| `ALARMADVANCETYPE` | double precision |  | Unit of the alarm lead time |
| `SNOOZETIME` | timestamp |  | Snooze time |
| `REPEATCODE` | double precision |  | Repeat code |
| `CUSTOMINTERVAL` | integer |  | Custom repeat interval |
| `REPEATRANGEEND` | timestamp |  | End date of the repeat |
| `ORGANIZERDEGOSTER` | varchar | 1 | Option to show in the organizer |
| `BLTEKNIKDESTEKKODU` | varchar | 10 | Number of the linked record (`TEKNIKDESTEK.BLKODU`) |
| `ONAYLAYANLAR` | varchar | 500 | Approvers |
| `BLCIKODU` | bigint |  | Number of the linked record (`CALLERID_LISTE.BLKODU`) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLCRKODU` | [`CARI`](04-cari.md#cari) | matches BLKODU |
| `BLKAMPANYAKODU` | [`KAMPANYA`](03-fiyat.md#kampanya) | matches BLKODU |
| `BLFIRSATKODU` | [`FIRSAT`](05-crm.md#firsat) | matches BLKODU |
| `BLCARIYETKILIKODU` | [`CARI_YETKILI`](04-cari.md#cari_yetkili) | matches BLKODU |
| `BLTEKNIKDESTEKKODU` | [`TEKNIKDESTEK`](15-servis.md#teknikdestek) | matches BLKODU * |
| `BLCIKODU` | [`CALLERID_LISTE`](05-crm.md#callerid_liste) | matches BLKODU * |

## RESOURCES

Calendar resources (people, vehicles and so on)

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DESCRIPTION` | varchar | 255 | Description |
| `NOTES` | varchar | 255 | Note |
| `RESOURCEID` | integer |  | Resource number |
| `IMAGEINDEX` | integer |  | Image index |
| `ACTIVE` | varchar | 1 | Whether it is active |

## GENELKAPSAM

General scope definitions

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `MASTERKODU` | varchar | 30 | Master code |
| `GRUP_TIPI` | varchar | 30 | Group type |
| `GRUP_TANIMI` | varchar | 100 | Group name |
| `YETKI` | smallint |  | Permission |
| `KAYIT_TURU` | smallint |  | Record type |
| `MIKTARI` | double precision |  | Quantity |
| `TARIH1` | timestamp |  | Start date |
| `TARIH2` | timestamp |  | End date |
| `SAAT1` | timestamp |  | Start time |
| `SAAT2` | timestamp |  | End time |
| `FIYATI` | double precision |  | Price |

## GEN_IDT

Record number generators

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `GEN_NAME` | varchar | 32 | Generator name |
| `GEN_VALUE` | bigint |  | Generator value |
| `GEN_DESCRIPTION` | varchar | 100 | Generator description |

## SCRIPT

Scripts attached to screen events *

> This table was seen in only one source; check its name and fields in your installation.

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) * |
| `SURUM` | smallint |  | Version * |
| `COMPNAME` | varchar | 100 | Component name * |
| `COMPBASENAME` | varchar | 100 | Parent component name * |
| `EVENTNAME` | varchar | 100 | Event name * |
| `BEFORE_SCRIPT` | blob |  | Script run before the event * |
| `AFTER_SCRIPT` | blob |  | Script run after the event * |
| `PRGKODU` | varchar | 20 | Program code * |
| `PREFIX` | varchar | 20 | Prefix * |

## CUSTOMER_LOG

Log of program and computer information *

> This table was seen in only one source; check its name and fields in your installation.

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) * |
| `LOG_TYPE` | smallint |  | Log type * |
| `PROPERTY_NAME` | varchar | 100 | Property name * |
| `PROPERTY_VALUE` | varchar | 200 | Property value * |
| `PRGKODU` | varchar | 20 | Program code * |
| `MAKINEID` | varchar | 100 | Computer identifier * |
| `KAYIT_TARIHI` | timestamp |  | Creation time * |
| `UNIQUE_CNT` | bigint |  | Uniqueness counter * |
