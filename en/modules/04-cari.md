# Customers and Vendors

[← Home](../README.md) · [Türkçe](../../moduller/04-cari.md) · 15 tables

| Table | Description |
|---|---|
| [`CARI`](#cari) | Customer and vendor cards |
| [`CARIHR`](#carihr) | Customer and vendor movements (debit and credit) |
| [`CARI_ADRES`](#cari_adres) | Addresses of an account * |
| [`CARI_YETKILI`](#cari_yetkili) | Contact persons of an account * |
| [`CARI_NOTLAR`](#cari_notlar) | Notes of an account * |
| [`CARI_DOVIZ`](#cari_doviz) | Currencies used by an account |
| [`CARI_YASL_DONEM`](#cari_yasl_donem) | Ageing periods |
| [`CARI_MANUEL_YASLANDIRMA`](#cari_manuel_yaslandirma) | Manual matching of debits and credits * |
| [`CARIHR_VALOR`](#carihr_valor) | Value dates of account movements * |
| [`CARI_PAZ_HEDEF`](#cari_paz_hedef) | Sales targets * |
| [`CARI_EK_KESINTILER`](#cari_ek_kesintiler) | Additional deductions for an account * |
| [`CARI_SERVIS`](#cari_servis) | Service details of an account * |
| [`CARI_ZINCIR_PAZARLAMA`](#cari_zincir_pazarlama) | Chain marketing records * |
| [`TAKSITHR`](#taksithr) | Instalment movements * |
| [`TASIYICI`](#tasiyici) | Carriers * |

## CARI

Customer and vendor cards

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `CARIKODU` | varchar | 30 | Account code |
| `GRUBU` | varchar | 35 | Main group |
| `ARA_GRUBU` | varchar | 35 | Middle group |
| `ALT_GRUBU` | varchar | 35 | Sub group |
| `OZEL_KODU1` | varchar | 20 | Special code 1 |
| `OZEL_KODU2` | varchar | 20 | Special code 2 |
| `OZEL_KODU3` | varchar | 20 | Special code 3 |
| `KAYIT_TARIHI` | timestamp |  | Creation time |
| `ADI` | varchar | 50 | Name |
| `SOYADI` | varchar | 50 | Last name |
| `TICARI_UNVANI` | varchar | 250 | Company name |
| `VERGI_DAIRESI` | varchar | 250 | Tax office |
| `VERGI_NO` | varchar | 20 | Tax number |
| `ISKONTO` | smallint |  | Discount |
| `ISKONTO_ORAN` | double precision |  | Discount rate |
| `TEL1` | varchar | 20 | Phone 1 |
| `TEL2` | varchar | 20 | Phone 2 |
| `EV_TEL` | varchar | 20 | Home phone |
| `CEP_TEL` | varchar | 20 | Mobile phone |
| `FAKS` | varchar | 20 | Fax |
| `E_MAIL` | varchar | 60 | E-mail |
| `WEB` | varchar | 100 | Web address |
| `DOVIZ_KULLAN` | smallint |  | Uses foreign currency? |
| `DOVIZ_BIRIMI` | varchar | 6 | Currency |
| `KREDI_LIMIT_UYARI` | smallint |  | Credit limit alert |
| `KREDI_LIMITI_CEKSENET` | smallint |  | Cheque and note credit limit |
| `VADE_KULLAN` | smallint |  | Uses payment terms? |
| `VADE_GUN` | smallint |  | Payment term in days |
| `VADE_AY` | smallint |  | Payment term in months |
| `VADE_ORANI` | double precision |  | Term rate |
| `PAZARLAMA_KULLAN` | smallint |  | Uses sales commission? |
| `PAZARLAMA_ORAN_URUN` | double precision |  | Product sales commission rate |
| `PAZARLAMA_ORAN_ISCILIK` | double precision |  | Labour commission rate |
| `MUHKODU_ALIS` | varchar | 30 | Purchase ledger account code |
| `MUHKODU_SATIS` | varchar | 30 | Sales ledger account code |
| `ADRESI_1` | varchar | 250 | Address 1 |
| `ILI_1` | varchar | 25 | Province 1 |
| `ILCESI_1` | varchar | 25 | District 1 |
| `KEFIL_ADISOYADI` | varchar | 101 | Guarantor's full name |
| `KEFIL_TEL1` | varchar | 20 | Guarantor phone 1 |
| `KEFIL_TEL2` | varchar | 20 | Guarantor phone 2 |
| `KEFIL_ADRES` | varchar | 250 | Guarantor address |
| `ADRESI_2` | varchar | 250 | Address 2 |
| `ILI_2` | varchar | 25 | Province 2 |
| `ILCESI_2` | varchar | 25 | District 2 |
| `STOK_FIYATI` | smallint |  | Sales price number used by the account |
| `YASLANDIRMA_GRUBU` | smallint |  | Ageing group |
| `RISKLI_MUSTERI` | smallint |  | Is a risky customer? |
| `RISK_NOTU` | varchar | 300 | Risk note |
| `BABA_ADI` | varchar | 20 | Father's name |
| `ANA_ADI` | varchar | 20 | Mother's name |
| `DOGUM_YERI` | varchar | 25 | Place of birth |
| `DOGUM_TARIHI` | timestamp |  | Date of birth |
| `TC_KIMLIK_NO` | varchar | 11 | National ID number |
| `MEDENI_HALI` | varchar | 15 | Marital status |
| `ILI` | varchar | 25 | Province |
| `ILCESI` | varchar | 25 | District |
| `SERI_NO` | varchar | 10 | Serial number |
| `SIRA_NO` | varchar | 10 | Line number |
| `UYRUGU` | varchar | 20 | Nationality |
| `CINSIYETI` | smallint |  | Gender |
| `KAYDEDEN` | varchar | 20 | User who created the record |
| `DEGISTIREN` | varchar | 20 | User who last changed the record |
| `DEGISTIRME_TARIHI` | timestamp |  | Last change time |
| `SILINDI` | smallint |  | Is deleted? Filter with `SILINDI = 0` in reports |
| `BANKA_ADI_1` | varchar | 25 | Bank name 1 |
| `BANKA_HESNO_1` | varchar | 25 | Bank account number 1 |
| `BANKA_ADI_2` | varchar | 25 | Bank name 2 |
| `BANKA_HESNO_2` | varchar | 25 | Bank account number 2 |
| `NOT_1` | varchar | 60 | Note 1 |
| `NOT_2` | varchar | 60 | Note 2 |
| `NOT_3` | varchar | 60 | Note 3 |
| `BONUS_TANIMI` | varchar | 20 | Bonus definition |
| `OZEL_TARIH` | timestamp |  | Special date |
| `AKTIF` | smallint |  | Is active? (1 active, 0 inactive) |
| `SEKTOR` | varchar | 50 | Sector |
| `BLKAMPANYAKODU` | bigint |  | Number of the linked record (`KAMPANYA.BLKODU`) |
| `TOPLAMALISVERIS` | double precision |  | Total shopping |
| `TOPLAMPUAN` | double precision |  | Total points |
| `ROTAKODU` | varchar | 50 | Route code |
| `SUBE_KODU` | varchar | 30 | Branch code |
| `ULKESI_1` | varchar | 25 | Country 1 |
| `ULKESI_2` | varchar | 25 | Country 2 |
| `BANKA_1_SUBE_ADI` | varchar | 25 | Bank 1 branch name |
| `BANKA_1_SUBE_KODU` | varchar | 10 | Bank 1 branch code |
| `BANKA_1_IBAN` | varchar | 40 | Bank 1 IBAN |
| `BANKA_1_SWIFT` | varchar | 25 | Bank 1 SWIFT code |
| `BANKA_2_SUBE_ADI` | varchar | 25 | Bank 2 branch name |
| `BANKA_2_SUBE_KODU` | varchar | 10 | Bank 2 branch code |
| `BANKA_2_IBAN` | varchar | 40 | Bank 2 IBAN |
| `BANKA_2_SWIFT` | varchar | 25 | Bank 2 SWIFT code |
| `ISK1_KULLAN` | smallint |  | Uses discount 1? |
| `ISK1_ORAN` | double precision |  | Discount 1 rate |
| `ISK2_KULLAN` | smallint |  | Uses discount 2? |
| `ISK2_ORAN` | double precision |  | Discount 2 rate |
| `ISK3_KULLAN` | smallint |  | Uses discount 3? |
| `ISK3_ORAN` | double precision |  | Discount 3 rate |
| `ADRESI_FATURA` | varchar | 250 | Invoice address |
| `ILI_FATURA` | varchar | 25 | Invoice province |
| `ILCESI_FATURA` | varchar | 25 | Invoice district |
| `ULKESI_FATURA` | varchar | 25 | Invoice country |
| `ADI_SOYADI` | varchar |  | Full name |
| `EFATURA_KULLAN` | smallint |  | Uses e-invoice? |
| `ROTA_GRUBU` | varchar | 20 | Route group |
| `ROTA_SIRASI` | integer |  | Route order |
| `OFFLINE_DURUM` | smallint |  | Offline synchronisation status |
| `SOURCE_APP` | varchar | 20 | Application that created the record |
| `EFATURA_SENARYO` | smallint |  | E-invoice scenario (1 basic, 2 commercial) |
| `UYARI_METNI` | blob |  | Alert text |
| `EFATURA_ADR_CADDE` | varchar | 30 | E-invoice address, street |
| `EFATURA_ADR_KOY` | varchar | 30 | E-invoice address, village |
| `EFATURA_ADR_BINAADI` | varchar | 30 | E-invoice address, building name |
| `EFATURA_ADR_DISNO` | varchar | 10 | E-invoice address, building number |
| `EFATURA_ADR_ICNO` | varchar | 10 | E-invoice address, door number |
| `EFATURA_ADR_PKODU` | varchar | 10 | E-invoice address, postcode |
| `TAKSITLI_MUSTERI` | smallint |  | Is an instalment customer? |
| `EFATURA_ADR_MAHALLE` | varchar | 30 | E-invoice address, neighbourhood |
| `EFATURA_ADR_BLOKADI` | varchar | 30 | E-invoice address, block name |
| `EFATURA_GONDTIPI` | smallint |  | E-invoice sending type |
| `EFATURA_HESAP` | smallint |  | E-invoice account |
| `OFFLINE_GUID` | varchar | 40 | Offline synchronisation ID |
| `EFATURA_POSTA_KUTUSU` | varchar | 100 | E-invoice mailbox alias |
| `EIRSALIYE_POSTA_KUTUSU` | varchar | 100 | E-delivery note mailbox alias |
| `EIRSALIYE_KULLAN` | smallint |  | Uses e-delivery note? |
| `EMUSTAHSIL_KULLAN` | smallint |  | Uses e-producer receipt? |
| `KAMU_KURUMU` | smallint |  | Is a public institution? |
| `PASIFLIK_TARIHI` | timestamp |  | Date it was made inactive |
| `POSTA_KODU_FATURA` | varchar | 10 | Postcode of the invoice address |
| `POSTA_KODU_1` | varchar | 10 | Postcode 1 |
| `POSTA_KODU_2` | varchar | 10 | Postcode 2 |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLKAMPANYAKODU` | [`KAMPANYA`](03-fiyat.md#kampanya) | matches BLKODU |

## CARIHR

Customer and vendor movements (debit and credit)

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `BLCRKODU` | bigint |  | Number of the linked record (`CARI.BLKODU`) |
| `OZEL_KODU` | varchar | 20 | Special code |
| `EVRAK_NO` | varchar | 20 | Document number |
| `TARIHI` | timestamp |  | Date |
| `VADESI` | timestamp |  | Due date |
| `MUH_DURUM` | smallint |  | Ledger status |
| `MUH_HESKODU` | varchar | 30 | Ledger account code |
| `DOVIZ_KULLAN` | smallint |  | Uses foreign currency? |
| `DOVIZ_ALIS` | double precision |  | Buying rate at document time |
| `DOVIZ_SATIS` | double precision |  | Selling rate at document time |
| `KPBDVZ` | smallint |  | Whether the document is in local or foreign currency |
| `DOVIZ_BIRIMI` | varchar | 4 | Currency |
| `DOVIZ_HES_ISLE` | smallint |  | Post to the currency account? |
| `ACIKLAMA` | varchar | 100 | Description |
| `KASA_ADI` | varchar | 20 | Cash account name |
| `BANKA_ADI` | varchar | 70 | Bank name |
| `KKARTI_DETAY` | varchar | 25 | Credit card detail |
| `ENTEGRASYON` | varchar | 30 | Link to the module that created the movement |
| `KPB_BTUT` | double precision |  | Debit amount (local currency) |
| `KPB_ATUT` | double precision |  | Credit amount (local currency) |
| `DVZ_BTUT` | double precision |  | Debit amount (foreign currency) |
| `DVZ_ATUT` | double precision |  | Credit amount (foreign currency) |
| `SILINDI` | smallint |  | Is deleted? Filter with `SILINDI = 0` in reports |
| `KAYDEDEN` | varchar | 20 | User who created the record |
| `DEGISTIREN` | varchar | 20 | User who last changed the record |
| `DEGISTIRME_TARIHI` | timestamp |  | Last change time |
| `ISLEM_TURU` | smallint |  | Source of the movement (9 invoice, 3 bank, 7 and 8 cheques and notes, 1 manual or opening; check in your installation) |
| `BLBNHSKODU` | bigint |  | Number of the linked record (`BANKA_HESAP.BLKODU`) |
| `POS_DETAY` | varchar | 25 | POS detail |
| `CEK_ODENDI` | smallint |  | Has the cheque been paid? |
| `GM_ENTEGRASYON` | smallint |  | General ledger transfer information |
| `PROVIZYON_TUTARI` | double precision |  | Provision amount |
| `MAKBUZNO` | varchar | 30 | Receipt number |
| `FATURA_DURUMU` | smallint |  | Invoice status |
| `BONUS_MIKTARI` | smallint |  | Bonus quantity |
| `BANKA_ISLEM_UCRETI` | double precision |  | Bank transaction fee |
| `DVZ_BTUT2` | double precision |  | Debit amount 2 (foreign currency) |
| `DVZ_ATUT2` | double precision |  | Credit amount 2 (foreign currency) |
| `DOVIZ_SATIS2` | double precision |  | Selling rate at document time 2 |
| `DOVIZ_ALIS2` | double precision |  | Buying rate at document time 2 |
| `DOVIZ_BIRIMI2` | varchar | 4 | Currency 2 |
| `POS_VADE_TARIHI` | timestamp |  | POS due date |
| `KP_DEVIR` | smallint |  | Is an opening (carry-forward) record? |
| `SUBE_KODU` | varchar | 30 | Branch code |
| `TAKSIT_SAYISI` | smallint |  | Number of instalments |
| `OFFLINE_DURUM` | smallint |  | Offline synchronisation status |
| `SOURCE_APP` | varchar | 20 | Application that created the record |
| `KAYIT_TARIHI` | timestamp |  | Creation time |
| `OZEL_KODU2` | varchar | 20 | Special code 2 |
| `EDF_BELGE_TURU` | varchar | 30 | E-ledger document type |
| `EDF_BELGE_TURU_DIG` | varchar | 30 | E-ledger other document type note |
| `OFFLINE_GUID` | varchar | 40 | Offline synchronisation ID |
| `BLITHALATKODU` | bigint |  | Number of the linked record (`ITHALAT.BLKODU`) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLCRKODU` | [`CARI`](#cari) | matches BLKODU |
| `BLBNHSKODU` | [`BANKA_HESAP`](10-kasa-banka.md#banka_hesap) | matches BLKODU |
| `BLITHALATKODU` | [`ITHALAT`](14-ithalat.md#ithalat) | matches BLKODU |

## CARI_ADRES

Addresses of an account *

> This table was seen in only one source; check its name and fields in your installation.

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `BLMASKODU` | bigint |  | Number of the parent record |
| `TANIMI` | varchar | 30 | Definition |
| `YETKILI` | varchar | 101 | Contact person |
| `ADRESI` | varchar | 250 | Address |
| `ULKESI` | varchar | 25 | Country |
| `ILI` | varchar | 25 | Province |
| `ILCESI` | varchar | 25 | District |
| `TEL` | varchar | 20 | Phone |
| `ACIKLAMA` | varchar | 250 | Description |
| `EFATURA_POSTA_KUTUSU` | varchar | 100 | E-invoice mailbox alias |
| `KAYDEDEN` | varchar | 20 | User who created the record |
| `DEGISTIREN` | varchar | 20 | User who last changed the record |
| `KAYIT_TARIHI` | timestamp |  | Creation time |
| `DEGISTIRME_TARIHI` | timestamp |  | Last change time |
| `OZEL_KODU1` | varchar | 20 | Special code 1 |
| `EIRSALIYE_POSTA_KUTUSU` | varchar | 100 | E-delivery note mailbox alias |
| `POSTA_KODU` | varchar | 10 | Postcode |
| `OFFLINE_GUID` | varchar | 40 | Offline synchronisation ID |
| `OFFLINE_DURUM` | smallint |  | Offline synchronisation status |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLMASKODU` | [`CARI`](#cari) | matches BLKODU * |

## CARI_YETKILI

Contact persons of an account *

> This table was seen in only one source; check its name and fields in your installation.

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `BLMASKODU` | bigint |  | Number of the parent record |
| `KODU` | varchar | 30 | Code |
| `ADI` | varchar | 50 | Name |
| `SOYADI` | varchar | 50 | Last name |
| `GOREVI` | varchar | 30 | Job title |
| `DAHILI_NO` | varchar | 20 | Extension number |
| `E_MAIL` | varchar | 60 | E-mail |
| `DOGUM_TARIHI` | timestamp |  | Date of birth |
| `DEPARTMANI` | varchar | 30 | Department |
| `OFFLINE_GUID` | varchar | 40 | Offline synchronisation ID |
| `OFFLINE_DURUM` | smallint |  | Offline synchronisation status |
| `AKTIF` | smallint |  | Is active? (1 active, 0 inactive) |
| `CINSIYET` | smallint |  | Gender |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLMASKODU` | [`CARI`](#cari) | matches BLKODU * |

## CARI_NOTLAR

Notes of an account *

> This table was seen in only one source; check its name and fields in your installation.

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `BLMASKODU` | bigint |  | Number of the parent record |
| `TARIHI` | timestamp |  | Date |
| `KODU` | varchar | 15 | Code |
| `ACIKLAMA` | varchar | 1000 | Description |
| `KAYDEDEN` | varchar | 20 | User who created the record |
| `DEGISTIREN` | varchar | 20 | User who last changed the record |
| `DEGISTIRME_TARIHI` | timestamp |  | Last change time |
| `KAYIT_TARIHI` | timestamp |  | Creation time |
| `OFFLINE_GUID` | varchar | 40 | Offline synchronisation ID |
| `OFFLINE_DURUM` | smallint |  | Offline synchronisation status |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLMASKODU` | [`CARI`](#cari) | matches BLKODU * |

## CARI_DOVIZ

Currencies used by an account

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `BLCRKODU` | bigint |  | Number of the linked record (`CARI.BLKODU`) |
| `KREDI_LIMITI` | double precision |  | Credit limit |
| `DOVIZ_BIRIMI` | varchar | 4 | Currency |
| `LIMIT_CEK_CIRO` | double precision |  | Endorsed cheque limit |
| `LIMIT_SENET_CIRO` | double precision |  | Endorsed note limit |
| `LIMIT_IRSALIYE` | double precision |  | Delivery note limit |
| `LIMIT_SIPARIS` | double precision |  | Order limit |
| `OFFLINE_GUID` | varchar | 40 | Offline synchronisation ID |
| `OFFLINE_DURUM` | smallint |  | Offline synchronisation status |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLCRKODU` | [`CARI`](#cari) | matches BLKODU |

## CARI_YASL_DONEM

Ageing periods

> The field list is not complete; only fields with a clear meaning are listed.

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BTS_TARIHI1` | timestamp |  | End date 1 |
| `BSL_TARIHI2` | timestamp |  | Start date 2 |
| `BTS_TARIHI2` | timestamp |  | End date 2 |
| `BSL_TARIHI3` | timestamp |  | Start date 3 |
| `BTS_TARIHI3` | timestamp |  | End date 3 |
| `BSL_TARIHI4` | timestamp |  | Start date 4 |
| `BTS_TARIHI4` | timestamp |  | End date 4 |
| `BSL_TARIHI5` | timestamp |  | Start date 5 |
| `BTS_TARIHI5` | timestamp |  | End date 5 |
| `BSL_TARIHI6` | timestamp |  | Start date 6 |
| `BTS_TARIHI6` | timestamp |  | End date 6 |
| `BSL_TARIHI7` | timestamp |  | Start date 7 |
| `BTS_TARIHI7` | timestamp |  | End date 7 |
| `BSL_TARIHI8` | timestamp |  | Start date 8 |
| `BTS_TARIHI8` | timestamp |  | End date 8 |
| `BSL_TARIHI9` | timestamp |  | Start date 9 |
| `BTS_TARIHI9` | timestamp |  | End date 9 |
| `BSL_TARIHI10` | timestamp |  | Start date 10 |
| `BTS_TARIHI10` | timestamp |  | End date 10 |

## CARI_MANUEL_YASLANDIRMA

Manual matching of debits and credits *

> This table was seen in only one source; check its name and fields in your installation.

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `BLCRKODU` | bigint |  | Number of the linked record (`CARI.BLKODU`) |
| `TUTAR` | double precision |  | Amount |
| `KAYDEDEN` | varchar | 20 | User who created the record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLCRKODU` | [`CARI`](#cari) | matches BLKODU |

## CARIHR_VALOR

Value dates of account movements *

> This table was seen in only one source; check its name and fields in your installation.

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `BLCRKODU` | bigint |  | Number of the linked record (`CARI.BLKODU`) |
| `KPBDVZ` | smallint |  | Whether the document is in local or foreign currency |
| `DOVIZ_BIRIMI` | varchar | 4 | Currency |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLCRKODU` | [`CARI`](#cari) | matches BLKODU |

## CARI_PAZ_HEDEF

Sales targets *

> This table was seen in only one source; check its name and fields in your installation.

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `BLCRKODU` | bigint |  | Number of the linked record (`CARI.BLKODU`) |
| `HESAP` | varchar | 6 | Account |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLCRKODU` | [`CARI`](#cari) | matches BLKODU |

## CARI_EK_KESINTILER

Additional deductions for an account *

> This table was seen in only one source; check its name and fields in your installation.

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `BLMASKODU` | bigint |  | Number of the parent record |
| `KESINTI_ORANI` | double precision |  | Deduction rate |
| `KESINTI_SABIT_TUTAR` | double precision |  | Fixed deduction amount |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLMASKODU` | [`CARI`](#cari) | matches BLKODU * |

## CARI_SERVIS

Service details of an account *

> This table was seen in only one source; check its name and fields in your installation.

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `BLCRKODU` | bigint |  | Number of the linked record (`CARI.BLKODU`) |
| `AKTIF` | smallint |  | Is active? (1 active, 0 inactive) |
| `URUN_ADI` | varchar | 250 | Product name |
| `MARKASI` | varchar | 50 | Brand |
| `MODELI` | varchar | 50 | Model |
| `SERI_NO` | varchar | 100 | Serial number |
| `BLSTKODU` | bigint |  | Number of the linked record (`STOK.BLKODU`) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLCRKODU` | [`CARI`](#cari) | matches BLKODU |
| `BLSTKODU` | [`STOK`](01-stok-kart.md#stok) | matches BLKODU |

## CARI_ZINCIR_PAZARLAMA

Chain marketing records *

> This table was seen in only one source; check its name and fields in your installation.

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `SIRA_NO` | integer |  | Line number |
| `PRIM_ORANI` | double precision |  | Commission rate |
| `UYELIK_UCRETI` | double precision |  | Membership fee |

## TAKSITHR

Instalment movements *

> This table was seen in only one source; check its name and fields in your installation.

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `TARIH` | timestamp |  | Date |
| `VADE` | timestamp |  | Term |
| `DOVIZ_BIRIMI` | varchar | 4 | Currency |
| `TUTAR` | double precision |  | Amount |
| `ACIKLAMA` | varchar | 100 | Description |
| `BAGKODU` | bigint |  | Link code |
| `BLCRKODU` | bigint |  | Number of the linked record (`CARI.BLKODU`) |
| `ISLEMTURU` | smallint |  | Transaction type |
| `IPTAL` | smallint |  | Is cancelled? |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLCRKODU` | [`CARI`](#cari) | matches BLKODU |

## TASIYICI

Carriers *

> This table was seen in only one source; check its name and fields in your installation.

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `TICARI_UNVANI` | varchar | 250 | Company name |
| `VERGI_NO` | varchar | 20 | Tax number |
| `VARSAYILAN` | smallint |  | Is the default? |
| `OFFLINE_GUID` | varchar | 40 | Offline synchronisation ID |
| `OFFLINE_DURUM` | smallint |  | Offline synchronisation status |
