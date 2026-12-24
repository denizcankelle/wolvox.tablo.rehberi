# CRM and Follow-up

[← Home](../README.md) · [Türkçe](../../moduller/05-crm.md) · 18 tables

| Table | Description |
|---|---|
| [`FIRSAT`](#firsat) | Sales opportunities * |
| [`CRM_CARI_LISTE`](#crm_cari_liste) | CRM account lists * |
| [`CRM_CARI_LISTE_DETAY`](#crm_cari_liste_detay) | Lines of a CRM account list * |
| [`CRM_DURUM_TANIM`](#crm_durum_tanim) | CRM status definitions * |
| [`ANKET`](#anket) | Surveys * |
| [`ANKET_DT`](#anket_dt) | Survey questions * |
| [`ANKET_DTCVP`](#anket_dtcvp) | Answer options of a survey question * |
| [`ANKET_SONUC`](#anket_sonuc) | Survey results * |
| [`MMERKEZI_HR`](#mmerkezi_hr) | Customer centre call records * |
| [`CALLERID_LISTE`](#callerid_liste) | Caller ID records * |
| [`ROTA_PLANLAMA`](#rota_planlama) | Visit route plans * |
| [`ROTA_HAREKET`](#rota_hareket) | Visit route movements * |
| [`UYARI_HATIRLATMA`](#uyari_hatirlatma) | Alerts and reminders |
| [`MAIL_SMS_SABLON`](#mail_sms_sablon) | E-mail and SMS templates * |
| [`MAIL_SMS_LOG`](#mail_sms_log) | Log of e-mails and SMS messages sent * |
| [`KEYWORDS_TANIM`](#keywords_tanim) | Keyword definitions * |
| [`KEYWORDS_KAYIT`](#keywords_kayit) | Keywords given to records * |
| [`NOT_TANIMLARI`](#not_tanimlari) | Ready-made note definitions * |

## FIRSAT

Sales opportunities *

> This table was seen in only one source; check its name and fields in your installation.

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `BLCRKODU` | bigint |  | Number of the linked record (`CARI.BLKODU`) |
| `BLKAMPANYAKODU` | bigint |  | Number of the linked record (`KAMPANYA.BLKODU`) |
| `DURUMU` | smallint |  | Status |
| `OZEL_KODU1` | varchar | 20 | Special code 1 |
| `OZEL_KODU2` | varchar | 20 | Special code 2 |
| `KAYITTARIHI` | timestamp |  | Creation time |
| `ACIKLAMA` | blob |  | Description |
| `KAYDEDEN` | varchar | 20 | User who created the record |
| `DEGISTIREN` | varchar | 20 | User who last changed the record |
| `DEGISTIRME_TARIHI` | timestamp |  | Last change time |
| `SUBE_KODU` | varchar | 30 | Branch code |
| `BLCARIYETKILIKODU` | bigint |  | Number of the linked record (`CARI_YETKILI.BLKODU`) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLCRKODU` | [`CARI`](04-cari.md#cari) | matches BLKODU |
| `BLKAMPANYAKODU` | [`KAMPANYA`](03-fiyat.md#kampanya) | matches BLKODU |
| `BLCARIYETKILIKODU` | [`CARI_YETKILI`](04-cari.md#cari_yetkili) | matches BLKODU |

## CRM_CARI_LISTE

CRM account lists *

> This table was seen in only one source; check its name and fields in your installation.

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `ACIKLAMA` | varchar | 200 | Description |
| `AKTIF` | smallint |  | Is active? (1 active, 0 inactive) |

## CRM_CARI_LISTE_DETAY

Lines of a CRM account list *

> This table was seen in only one source; check its name and fields in your installation.

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `BLMASKODU` | bigint |  | Number of the parent record |
| `BLCRKODU` | bigint |  | Number of the linked record (`CARI.BLKODU`) |
| `SORUMLU` | varchar | 100 | Person in charge |
| `ACIKLAMA` | varchar | 200 | Description |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLMASKODU` | [`CRM_CARI_LISTE`](#crm_cari_liste) | matches BLKODU * |
| `BLCRKODU` | [`CARI`](04-cari.md#cari) | matches BLKODU |

## CRM_DURUM_TANIM

CRM status definitions *

> This table was seen in only one source; check its name and fields in your installation.

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `KODU` | smallint |  | Code |
| `TANIMI` | varchar | 50 | Definition |
| `VARSAYILAN` | smallint |  | Is the default? |
| `MODUL` | varchar | 30 | Module |
| `SIRALAMA` | smallint |  | Sort order |

## ANKET

Surveys *

> This table was seen in only one source; check its name and fields in your installation.

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `KODU` | varchar | 30 | Code |
| `TANIMI` | varchar | 300 | Definition |
| `OZEL_KODU` | varchar | 50 | Special code |
| `GRUBU` | varchar | 100 | Main group |
| `ACIKLAMA` | varchar | 500 | Description |
| `TARIH` | timestamp |  | Date |
| `DURUMU` | smallint |  | Status |
| `KAYDEDEN` | varchar | 20 | User who created the record |
| `DEGISTIREN` | varchar | 20 | User who last changed the record |
| `DEGISTIRME_TARIHI` | timestamp |  | Last change time |
| `SUBE_KODU` | varchar | 30 | Branch code |
| `GECERLI_SUBELER` | blob |  | Branches it applies to |

## ANKET_DT

Survey questions *

> This table was seen in only one source; check its name and fields in your installation.

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `BLMASKODU` | bigint |  | Number of the parent record |
| `SORU` | varchar | 1000 | Question |
| `SIRA` | integer |  | Order |
| `AKTIF` | smallint |  | Is active? (1 active, 0 inactive) |
| `KAYDEDEN` | varchar | 20 | User who created the record |
| `DEGISTIREN` | varchar | 20 | User who last changed the record |
| `DEGISTIRME_TARIHI` | timestamp |  | Last change time |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLMASKODU` | [`ANKET`](#anket) | matches BLKODU * |

## ANKET_DTCVP

Answer options of a survey question *

> This table was seen in only one source; check its name and fields in your installation.

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `SIRA` | integer |  | Order |
| `CEVAP` | varchar | 200 | Answer |
| `KAYDEDEN` | varchar | 20 | User who created the record |
| `DEGISTIREN` | varchar | 20 | User who last changed the record |
| `DEGISTIRME_TARIHI` | timestamp |  | Last change time |

## ANKET_SONUC

Survey results *

> This table was seen in only one source; check its name and fields in your installation.

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `ENTEGRASYON` | varchar | 50 | Link to the module that created the movement |
| `ADISOYADI` | varchar | 101 | Full name |
| `CEVAP` | varchar | 500 | Answer |
| `KAYDEDEN` | varchar | 20 | User who created the record |
| `DEGISTIREN` | varchar | 20 | User who last changed the record |
| `DEGISTIRME_TARIHI` | timestamp |  | Last change time |
| `TARIH` | timestamp |  | Date |
| `BLCARIYETKILIKODU` | bigint |  | Number of the linked record (`CARI_YETKILI.BLKODU`) |
| `SUBE_KODU` | varchar | 30 | Branch code |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLCARIYETKILIKODU` | [`CARI_YETKILI`](04-cari.md#cari_yetkili) | matches BLKODU |

## MMERKEZI_HR

Customer centre call records *

> This table was seen in only one source; check its name and fields in your installation.

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `MODUL_KODU` | varchar | 10 | Module code |
| `BLMASKODU` | bigint |  | Number of the parent record |
| `ORAN` | double precision |  | Rate |
| `TUTAR` | double precision |  | Amount |

## CALLERID_LISTE

Caller ID records *

> This table was seen in only one source; check its name and fields in your installation.

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `TARIHI` | timestamp |  | Date |
| `TICARI_UNVANI` | varchar | 250 | Company name |
| `YETKILISI` | varchar | 101 | Contact person |
| `TELEFON_NO` | varchar | 20 | Phone number |
| `OKUNDU` | smallint |  | Has it been read? |
| `SUBE_KODU` | varchar | 30 | Branch code |
| `SURE` | integer |  | Duration |
| `DAHILI_NO` | varchar | 100 | Extension number |

## ROTA_PLANLAMA

Visit route plans *

> This table was seen in only one source; check its name and fields in your installation.

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `TARIHI` | timestamp |  | Date |
| `ARAC_PLAKA` | varchar | 10 | Vehicle plate |
| `CIKIS_TARIHI` | timestamp |  | Exit date |
| `DONUS_TARIHI` | timestamp |  | Return date |
| `BASLANGIC_KM` | integer |  | Start kilometres |
| `BITIS_KM` | integer |  | End kilometres |
| `SUBE_KODU` | varchar | 30 | Branch code |
| `KAYDEDEN` | varchar | 20 | User who created the record |
| `DEGISTIREN` | varchar | 20 | User who last changed the record |
| `DEGISTIRME_TARIHI` | timestamp |  | Last change time |
| `ROTA_GRUBU` | varchar | 20 | Route group |
| `ACIKLAMA` | varchar | 500 | Description |
| `MODUL` | varchar | 20 | Module |
| `GUNLER` | varchar | 20 | Days |

## ROTA_HAREKET

Visit route movements *

> This table was seen in only one source; check its name and fields in your installation.

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `BLMASKODU` | bigint |  | Number of the parent record |
| `BLCRKODU` | bigint |  | Number of the linked record (`CARI.BLKODU`) |
| `GIRIS_TARIHI` | timestamp |  | Entry date |
| `CIKIS_TARIHI` | timestamp |  | Exit date |
| `ACIKLAMA` | varchar | 100 | Description |
| `CARI_KODU` | varchar |  | Account code |
| `TICARI_UNVANI` | varchar |  | Company name |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLCRKODU` | [`CARI`](04-cari.md#cari) | matches BLKODU |

## UYARI_HATIRLATMA

Alerts and reminders

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `MODUL` | varchar | 30 | Module |
| `KONTROL_ET` | smallint |  | Check it? |

## MAIL_SMS_SABLON

E-mail and SMS templates *

> This table was seen in only one source; check its name and fields in your installation.

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `MODUL` | varchar | 30 | Module |
| `DURUMU` | smallint |  | Status |
| `ESKI_DURUM` | varchar | 50 | Old status |
| `YENI_DURUM` | varchar | 50 | New status |
| `MAIL_KONUSU` | varchar | 100 | Subject of the e-mail |
| `ONAY_DURUMU` | smallint |  | Approval status |
| `MAIL_CARI_MAIL` | smallint |  | E-mail address of the account |

## MAIL_SMS_LOG

Log of e-mails and SMS messages sent *

> This table was seen in only one source; check its name and fields in your installation.

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `MODUL` | varchar | 30 | Module |
| `BLMASKODU` | bigint |  | Number of the parent record |
| `GONDERIM_TIPI` | smallint |  | Sending type |
| `KONU` | varchar | 100 | Subject |
| `MESAJ` | blob |  | Message |
| `TARIHI` | timestamp |  | Date |
| `KAYDEDEN` | varchar | 20 | User who created the record |
| `MODUL2` | varchar | 20 | Module 2 |

## KEYWORDS_TANIM

Keyword definitions *

> This table was seen in only one source; check its name and fields in your installation.

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `TANIMI` | varchar | 100 | Definition |
| `MODUL` | varchar | 20 | Module |

## KEYWORDS_KAYIT

Keywords given to records *

> This table was seen in only one source; check its name and fields in your installation.

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `BLMASKODU` | bigint |  | Number of the parent record |
| `MODUL` | varchar | 20 | Module |

## NOT_TANIMLARI

Ready-made note definitions *

> This table was seen in only one source; check its name and fields in your installation.

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `ACIKLAMA` | varchar | 100 | Description |
| `KODU` | varchar | 15 | Code |
