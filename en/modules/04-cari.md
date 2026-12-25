# Customers and Vendors

[← Home](../README.md) · [Türkçe](../../moduller/04-cari.md) · 15 tables

| Table | Description |
|---|---|
| [`CARI`](#cari) | Customer and vendor cards |
| [`CARIHR`](#carihr) | Customer and vendor movements (debit and credit) |
| [`CARI_ADRES`](#cari_adres) | Addresses of an account |
| [`CARI_YETKILI`](#cari_yetkili) | Contact persons of an account |
| [`CARI_NOTLAR`](#cari_notlar) | Notes of an account |
| [`CARI_DOVIZ`](#cari_doviz) | Currencies used by an account |
| [`CARI_YASL_DONEM`](#cari_yasl_donem) | Ageing periods |
| [`CARI_MANUEL_YASLANDIRMA`](#cari_manuel_yaslandirma) | Manual matching of debits and credits |
| [`CARIHR_VALOR`](#carihr_valor) | Value dates of account movements |
| [`CARI_PAZ_HEDEF`](#cari_paz_hedef) | Sales targets |
| [`CARI_EK_KESINTILER`](#cari_ek_kesintiler) | Additional deductions for an account |
| [`CARI_SERVIS`](#cari_servis) | Service details of an account |
| [`CARI_ZINCIR_PAZARLAMA`](#cari_zincir_pazarlama) | Chain marketing records |
| [`TAKSITHR`](#taksithr) | Instalment movements |
| [`TASIYICI`](#tasiyici) | Carriers |

## CARI

Customer and vendor cards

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
| `ADI_SOYADI` | varchar | 101 | Full name |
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
| `ICQ` | varchar | 20 | ICQ number |
| `K_KARTI1` | varchar | 40 | First credit card data |
| `K_KARTI2` | varchar | 40 | Second credit card data |
| `HUVIYET_NO` | varchar | 20 | Identity document number |
| `HUVIYET_TURU` | varchar | 20 | Identity document type |
| `DINI` | varchar | 15 | Religion |
| `CILTNO` | varchar | 10 | Civil registry volume number |
| `AILE_SIRA_NO` | varchar | 10 | Civil registry family number |
| `NUFUS_DAIRESI` | varchar | 20 | Registry office that issued the ID |
| `VERILIS_NEDENI` | varchar | 20 | Reason the ID was issued |
| `MAHKOY` | varchar | 20 | Neighbourhood or village |
| `GARSON` | smallint |  | Waiter option |
| `PDASIFRE` | varchar | 10 | Handheld terminal password |
| `WEB_USER_NAME` | varchar | 50 | Web user name |
| `WEB_USER_PASSW` | varchar | 32 | Web user password |
| `PDA_ENTEGRASYON` | varchar | 50 | Handheld terminal integration data |
| `PAZ_BLCRKODU` | bigint |  | Account record number of the salesperson |
| `SERVIS_PERSONELI` | smallint |  | Service staff option |
| `POTANSIYELMUSTERIDURUMU` | smallint |  | Lead status |
| `POTANSIYELMUSTERIKAYNAGI` | smallint |  | Lead source |
| `YILLIKKAZANC` | double precision |  | Annual earnings |
| `CALISANSAYISI` | smallint |  | Number of employees |
| `RATING` | smallint |  | Rating |
| `USTPAZ_BLKODU` | bigint |  | Account record number of the senior salesperson |
| `USTPAZ_BAGTARIHI` | timestamp |  | Date linked to the senior salesperson |
| `KAN_GRUBU` | varchar | 10 | Blood type |
| `ZP_UYE_PRIMI_VERILDI` | smallint |  | Whether the chain marketing member bonus was given |
| `OFFLINEBLCRKODU` | bigint |  | Record number in offline work |
| `KAREKOD_TRSALAN` | varchar | 32 | QR code transfer field |
| `ALICI_GRUBU` | smallint |  | Buyer group |
| `KONUM1_LAT` | varchar | 20 | Latitude of the location |
| `KONUM1_LNG` | varchar | 20 | Longitude of the location |
| `EFATURA_ADR_ID` | varchar | 10 | e-Invoice address number |
| `ROTA_ARALIK` | integer |  | Route interval |
| `PAZARLAMACI_USER` | varchar | 20 | User name of the salesperson |
| `KEFIL_TCNO` | varchar | 11 | National ID number of the guarantor |
| `RAPOR_RENGI` | integer |  | Colour in reports |
| `EFATURA_GERCEK_KISI` | smallint |  | Natural person option for e-Invoice |
| `AFT_EK_KESINTI_KULLAN` | smallint |  | Option to use extra deductions on purchase invoices |
| `PAZ_HEDEF_TIPI` | smallint |  | Salesperson target type |
| `SEVK_ADRESI_FATURADAN_AL` | smallint |  | Option to take the delivery address from the invoice |
| `FINCLOUDY_ID` | integer |  | FinCloudy record number |
| `ZODEME_YONTEMI` | smallint |  | Meaning not known |
| `ZODEME_TURU` | smallint |  | Meaning not known |
| `ZODEME_KISMI_ORANI` | double precision |  | Meaning not known |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLKAMPANYAKODU` | [`KAMPANYA`](03-fiyat.md#kampanya) | matches BLKODU |

## CARIHR

Customer and vendor movements (debit and credit)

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
| `BLTRANSFERKODU` | bigint |  | Number of the opposite transaction in a transfer |
| `TEMINAT_BLKODU` | bigint |  | Number of the collateral record |
| `KK_VADE_ERTELEME` | smallint |  | Credit card payment deferral |
| `ENT_GRUBU` | varchar | 35 | Integration group |
| `ENT_ARA_GRUBU` | varchar | 35 | Integration middle group |
| `ENT_ALT_GRUBU` | varchar | 35 | Integration subgroup |
| `FIN_TRANSEFER_BLKODU` | bigint |  | Number of the finance transfer record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLCRKODU` | [`CARI`](#cari) | matches BLKODU |
| `BLBNHSKODU` | [`BANKA_HESAP`](10-kasa-banka.md#banka_hesap) | matches BLKODU |
| `BLITHALATKODU` | [`ITHALAT`](14-ithalat.md#ithalat) | matches BLKODU |

## CARI_ADRES

Addresses of an account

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

Contact persons of an account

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
| `CEP_TELEFONU` | varchar | 20 | Mobile phone |
| `SMS_GONDER` | smallint |  | Option to send SMS |
| `WEB_USER_NAME` | varchar | 50 | Web user name |
| `WEB_USER_PASSW` | varchar | 32 | Web user password |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLMASKODU` | [`CARI`](#cari) | matches BLKODU * |

## CARI_NOTLAR

Notes of an account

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
| `LIMIT_ACIK_HESAP` | double precision |  | Open account limit |
| `LIMIT_CEK_KENDI` | double precision |  | Limit for own cheques |
| `LIMIT_SENET_KENDI` | double precision |  | Limit for own promissory notes |
| `LIMIT_YASLANDIRMA` | double precision |  | Ageing limit |
| `EK_GUN_YASLANDIRMA` | integer |  | Extra days in ageing |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLCRKODU` | [`CARI`](#cari) | matches BLKODU |

## CARI_YASL_DONEM

Ageing periods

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
| `USERID` | bigint |  | User number |
| `BSL_TARIHI11` | timestamp |  | Start of period 11 |
| `BTS_TARIHI11` | timestamp |  | End of period 11 |
| `BSL_TARIHI12` | timestamp |  | Start of period 12 |
| `BTS_TARIHI12` | timestamp |  | End of period 12 |
| `BSL_TARIHI13` | timestamp |  | Start of period 13 |
| `BTS_TARIHI13` | timestamp |  | End of period 13 |
| `BSL_TARIHI14` | timestamp |  | Start of period 14 |

## CARI_MANUEL_YASLANDIRMA

Manual matching of debits and credits

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `BLCRKODU` | bigint |  | Number of the linked record (`CARI.BLKODU`) |
| `TUTAR` | double precision |  | Amount |
| `KAYDEDEN` | varchar | 20 | User who created the record |
| `BLBRCKODU` | bigint |  | Number of the linked record (`CARIHR.BLKODU`) |
| `BLALCKODU` | bigint |  | Number of the linked record (`CARIHR.BLKODU`) |
| `KAPATMA_TARIHI` | timestamp |  | Closing date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLCRKODU` | [`CARI`](#cari) | matches BLKODU |
| `BLBRCKODU` | [`CARIHR`](#carihr) | matches BLKODU * |
| `BLALCKODU` | [`CARIHR`](#carihr) | matches BLKODU * |

## CARIHR_VALOR

Value dates of account movements

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `BLCRKODU` | bigint |  | Number of the linked record (`CARI.BLKODU`) |
| `KPBDVZ` | smallint |  | Whether the document is in local or foreign currency |
| `DOVIZ_BIRIMI` | varchar | 4 | Currency |
| `BRC_TUTARI` | double precision |  | Debit amount |
| `ALC_TUTARI` | double precision |  | Credit amount |
| `BRC_ISLEM_TARIHI` | timestamp |  | Transaction date of the debit |
| `BRC_VADE_TARIHI` | timestamp |  | Due date of the debit |
| `ALC_ISLEM_TARIHI` | timestamp |  | Transaction date of the credit |
| `ALC_VADE_TARIHI` | timestamp |  | Due date of the credit |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLCRKODU` | [`CARI`](#cari) | matches BLKODU |

## CARI_PAZ_HEDEF

Sales targets

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `BLCRKODU` | bigint |  | Number of the linked record (`CARI.BLKODU`) |
| `HESAP` | varchar | 6 | Account |
| `VALUE_1` | double precision |  | Target value 1 |
| `VALUE_2` | double precision |  | Target value 2 |
| `VALUE_3` | double precision |  | Target value 3 |
| `VALUE_4` | double precision |  | Target value 4 |
| `VALUE_5` | double precision |  | Target value 5 |
| `VALUE_6` | double precision |  | Target value 6 |
| `VALUE_7` | double precision |  | Target value 7 |
| `VALUE_8` | double precision |  | Target value 8 |
| `VALUE_9` | double precision |  | Target value 9 |
| `VALUE_10` | double precision |  | Target value 10 |
| `VALUE_11` | double precision |  | Target value 11 |
| `VALUE_12` | double precision |  | Target value 12 |
| `VALUE_13` | double precision |  | Target value 13 |
| `VALUE_14` | double precision |  | Target value 14 |
| `VALUE_15` | double precision |  | Target value 15 |
| `VALUE_16` | double precision |  | Target value 16 |
| `VALUE_17` | double precision |  | Target value 17 |
| `VALUE_18` | double precision |  | Target value 18 |
| `VALUE_19` | double precision |  | Target value 19 |
| `VALUE_20` | double precision |  | Target value 20 |
| `VALUE_21` | double precision |  | Target value 21 |
| `VALUE_22` | double precision |  | Target value 22 |
| `VALUE_23` | double precision |  | Target value 23 |
| `VALUE_24` | double precision |  | Target value 24 |
| `VALUE_25` | double precision |  | Target value 25 |
| `VALUE_26` | double precision |  | Target value 26 |
| `VALUE_27` | double precision |  | Target value 27 |
| `VALUE_28` | double precision |  | Target value 28 |
| `VALUE_29` | double precision |  | Target value 29 |
| `VALUE_30` | double precision |  | Target value 30 |
| `VALUE_31` | double precision |  | Target value 31 |
| `VALUE_32` | double precision |  | Target value 32 |
| `VALUE_33` | double precision |  | Target value 33 |
| `VALUE_34` | double precision |  | Target value 34 |
| `VALUE_35` | double precision |  | Target value 35 |
| `VALUE_36` | double precision |  | Target value 36 |
| `VALUE_37` | double precision |  | Target value 37 |
| `VALUE_38` | double precision |  | Target value 38 |
| `VALUE_39` | double precision |  | Target value 39 |
| `VALUE_40` | double precision |  | Target value 40 |
| `VALUE_41` | double precision |  | Target value 41 |
| `VALUE_42` | double precision |  | Target value 42 |
| `VALUE_43` | double precision |  | Target value 43 |
| `VALUE_44` | double precision |  | Target value 44 |
| `VALUE_45` | double precision |  | Target value 45 |
| `VALUE_46` | double precision |  | Target value 46 |
| `VALUE_47` | double precision |  | Target value 47 |
| `VALUE_48` | double precision |  | Target value 48 |
| `VALUE_49` | double precision |  | Target value 49 |
| `VALUE_50` | double precision |  | Target value 50 |
| `VALUE_51` | double precision |  | Target value 51 |
| `VALUE_52` | double precision |  | Target value 52 |
| `VALUE_53` | double precision |  | Target value 53 |
| `VALUE_54` | double precision |  | Target value 54 |
| `VALUE_55` | double precision |  | Target value 55 |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLCRKODU` | [`CARI`](#cari) | matches BLKODU |

## CARI_EK_KESINTILER

Additional deductions for an account

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `BLMASKODU` | bigint |  | Number of the parent record |
| `KESINTI_ORANI` | double precision |  | Deduction rate |
| `KESINTI_SABIT_TUTAR` | double precision |  | Fixed deduction amount |
| `BLTNMKODU` | bigint |  | Number of the linked record (`FATURA_KESINTI_TANIM.BLKODU`) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLMASKODU` | [`CARI`](#cari) | matches BLKODU * |
| `BLTNMKODU` | [`FATURA_KESINTI_TANIM`](06-fatura.md#fatura_kesinti_tanim) | matches BLKODU * |

## CARI_SERVIS

Service details of an account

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

Chain marketing records

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `SIRA_NO` | integer |  | Line number |
| `PRIM_ORANI` | double precision |  | Commission rate |
| `UYELIK_UCRETI` | double precision |  | Membership fee |

## TAKSITHR

Instalment movements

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
| `FAIZISLET` | smallint |  | Option to charge interest |
| `ODEDI` | smallint |  | Whether it was paid |
| `BLCRHRKODU` | bigint |  | Number of the linked record (`CARIHR.BLKODU`) |
| `ODEMETARIHI` | timestamp |  | Payment date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLCRKODU` | [`CARI`](#cari) | matches BLKODU |
| `BLCRHRKODU` | [`CARIHR`](#carihr) | matches BLKODU * |

## TASIYICI

Carriers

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
