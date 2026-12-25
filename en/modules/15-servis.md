# Technical Service

[← Home](../README.md) · [Türkçe](../../moduller/15-servis.md) · 16 tables

| Table | Description |
|---|---|
| [`SERVIS`](#servis) | Service slips |
| [`SERVISHR`](#servishr) | Lines of a service slip |
| [`SERVIS_ISLEM`](#servis_islem) | Service operation definitions |
| [`SERVIS_FIS_ISLEMLERI`](#servis_fis_islemleri) | Operations done on a service slip |
| [`SERVIS_FIS_PERSONEL`](#servis_fis_personel) | Staff on a service slip |
| [`SERVIS_FISDURUMU`](#servis_fisdurumu) | Service slip status definitions |
| [`SERVIS_ARAC`](#servis_arac) | Service vehicles |
| [`SERVIS_URUN`](#servis_urun) | Products in service |
| [`SERVIS_SOZLESME`](#servis_sozlesme) | Service contracts |
| [`SERVIS_SOZLESME_URUN`](#servis_sozlesme_urun) | Products in a service contract |
| [`SERVIS_DISSRV`](#servis_dissrv) | Items sent to external service |
| [`SERVIS_DISMODUL`](#servis_dismodul) | External module links of a service slip |
| [`SERVIS_KDV`](#servis_kdv) | Service slip totals by VAT rate |
| [`SERVIS_KUR`](#servis_kur) | Exchange rates used on a service slip |
| [`SERVIS_SERINO`](#servis_serino) | Serial numbers of a service line |
| [`TEKNIKDESTEK`](#teknikdestek) | Technical support records |

## SERVIS

Service slips

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `SERVIS_DURUMU` | smallint |  | Service status |
| `BLCRKODU` | bigint |  | Number of the linked record (`CARI.BLKODU`) |
| `CARIKODU` | varchar | 30 | Account code |
| `TICARI_UNVANI` | varchar | 250 | Company name |
| `ADI_SOYADI` | varchar | 101 | Full name |
| `VERGI_NO` | varchar | 20 | Tax number |
| `VERGI_DAIRESI` | varchar | 250 | Tax office |
| `TEL1` | varchar | 20 | Phone 1 |
| `FAKS` | varchar | 20 | Fax |
| `ADRESI` | varchar | 250 | Address |
| `ILI` | varchar | 25 | Province |
| `ILCESI` | varchar | 25 | District |
| `OZEL_KODU` | varchar | 20 | Special code |
| `KUL_STOK_FIYATI` | smallint |  | Number of the stock price to use |
| `SERVIS_NO` | varchar | 30 | Service slip number |
| `GRUBU` | varchar | 35 | Main group |
| `KDV_DURUMU` | smallint |  | VAT status (included or excluded) |
| `KDV_ORANI` | double precision |  | VAT rate |
| `DOVIZ_KULLAN` | smallint |  | Uses foreign currency? |
| `DOVIZ_BIRIMI` | varchar | 4 | Currency |
| `KPBDVZ` | smallint |  | Whether the document is in local or foreign currency |
| `TOPLAM_ISCILIK_KPB` | double precision |  | Labour total (local currency) |
| `TOPLAM_ARA_KPB` | double precision |  | Subtotal (local currency) |
| `YUVARLAMA_KPB` | double precision |  | Rounding (local currency) |
| `TOPLAM_KDV_KPB` | double precision |  | Total VAT (local currency) |
| `TOPLAM_GENEL_KPB` | double precision |  | Grand total (local currency) |
| `TOPLAM_ISCILIK_DVZ` | double precision |  | Labour total (foreign currency) |
| `TOPLAM_ARA_DVZ` | double precision |  | Subtotal (foreign currency) |
| `YUVARLAMA_DVZ` | double precision |  | Rounding (foreign currency) |
| `TOPLAM_KDV_DVZ` | double precision |  | Total VAT (foreign currency) |
| `TOPLAM_GENEL_DVZ` | double precision |  | Grand total (foreign currency) |
| `DEGISTIRME_TARIHI` | timestamp |  | Last change time |
| `KAYDEDEN` | varchar | 20 | User who created the record |
| `DEGISTIREN` | varchar | 20 | User who last changed the record |
| `SILINDI` | smallint |  | Is deleted? Filter with `SILINDI = 0` in reports |
| `GELIS_TARIHI` | timestamp |  | Arrival date |
| `GELIS_PERSONEL` | varchar | 40 | Staff who received it |
| `GELIS_MUSTERI` | varchar | 40 | Customer who brought it |
| `TESLIM_TARIHI` | timestamp |  | Delivery date |
| `TESLIM_PERSONEL` | varchar | 40 | Staff who delivered it |
| `TESLIM_MUSTERI` | varchar | 40 | Customer who collected it |
| `GECERLILIK_TARIHI` | timestamp |  | Valid until |
| `MUHASEBELENDI` | smallint |  | Has it been posted? |
| `MUHASEBE_FISNO` | varchar | 30 | Ledger slip number |
| `MUSTERI_ARIZA` | blob |  | Fault reported by the customer |
| `PAZ_DURUMU` | smallint |  | Sales commission status |
| `PAZ_PERSONEL` | varchar | 40 | Salesperson |
| `PAZ_PERS_BLKODU` | bigint |  | Record number of the salesperson |
| `PAZ_ISC_ORANI` | double precision |  | Labour commission rate |
| `PAZ_URUN_ORANI` | double precision |  | Commission rate by product |
| `URUN_ADI` | varchar | 250 | Product name |
| `MARKASI` | varchar | 50 | Brand |
| `MODELI` | varchar | 50 | Model |
| `SERI_NO` | varchar | 100 | Serial number |
| `SUBE_KODU` | varchar | 30 | Branch code |
| `ISK_KUL_CARI` | smallint |  | Apply account discount? |
| `ISK_ORAN_CARI` | double precision |  | Account discount rate |
| `ISK_TUTAR_CARI` | double precision |  | Account discount amount |
| `ISK_KUL_1` | smallint |  | Apply discount? 1 |
| `ISK_ORAN_1` | double precision |  | Discount rate 1 |
| `ISK_TUTAR_1` | double precision |  | Discount amount 1 |
| `ISK_KUL_2` | smallint |  | Apply discount? 2 |
| `ISK_ORAN_2` | double precision |  | Discount rate 2 |
| `ISK_TUTAR_2` | double precision |  | Discount amount 2 |
| `ISK_KUL_3` | smallint |  | Apply discount? 3 |
| `ISK_ORAN_3` | double precision |  | Discount rate 3 |
| `ISK_TUTAR_3` | double precision |  | Discount amount 3 |
| `ISK_KUL_STOK` | smallint |  | Apply item discount? |
| `ISK_TUTAR_STOK` | double precision |  | Item discount amount |
| `ISK_KUL_OZEL` | smallint |  | Apply special discount? |
| `ISK_TUTAR_OZEL` | double precision |  | Special discount amount |
| `ISK_KUL_ALT` | smallint |  | Apply bottom discount? |
| `ISK_ORAN_ALT` | double precision |  | Bottom discount rate |
| `ISK_TUTAR_ALT1` | double precision |  | Bottom discount amount 1 |
| `ISK_TUTAR_ALT2` | double precision |  | Bottom discount amount 2 |
| `TOPLAM_ISK_KPB` | double precision |  | Total discount (local currency) |
| `TOPLAM_ARA2_KPB` | double precision |  | Subtotal 2 (local currency) |
| `TOPLAM_ISK_STOK` | double precision |  | Total item discounts |
| `TOPLAM_ISK_FAT` | double precision |  | Total bottom discount of the invoice |
| `TOPLAM_ISK_YUZDESI` | double precision |  | Total discount percentage |
| `TOPLAM_ISK_DVZ` | double precision |  | Total discount (foreign currency) |
| `TOPLAM_ARA2_DVZ` | double precision |  | Subtotal 2 (foreign currency) |
| `CARIHRK_ISLE` | smallint |  | Create an account movement? (1 yes, 0 no) |
| `STOKHRK_ISLE` | smallint |  | Create a stock movement? (1 yes, 0 no) |
| `DVZ_HSISLE_CARI` | smallint |  | Amount to post to the customer or vendor account (foreign currency) |
| `DVZ_HSISLE_STOK` | smallint |  | Amount to post to the item account (foreign currency) |
| `ISK_TUTAR_CARI_DVZ` | double precision |  | Account discount amount (foreign currency) |
| `ISK_TUTAR_1_DVZ` | double precision |  | Discount amount 1 (foreign currency) |
| `ISK_TUTAR_2_DVZ` | double precision |  | Discount amount 2 (foreign currency) |
| `ISK_TUTAR_3_DVZ` | double precision |  | Discount amount 3 (foreign currency) |
| `ISK_TUTAR_STOK_DVZ` | double precision |  | Item discount amount (foreign currency) |
| `ISK_TUTAR_OZEL_DVZ` | double precision |  | Special discount amount (foreign currency) |
| `ISK_TUTAR_ALT1_DVZ` | double precision |  | Bottom discount amount 1 (foreign currency) |
| `ISK_TUTAR_ALT2_DVZ` | double precision |  | Bottom discount amount 2 (foreign currency) |
| `TOPLAM_ISK_STOK_DVZ` | double precision |  | Total item discounts (foreign currency) |
| `TOPLAM_ISK_FAT_DVZ` | double precision |  | Total bottom discount of the invoice (foreign currency) |
| `ACIKLAMA` | varchar | 100 | Description |
| `BAG_KODU` | varchar | 20 | Link code |
| `BLSERVISARACKODU` | bigint |  | Number of the linked record (`SERVIS_ARAC.BLKODU`) |
| `YUVARLAMA_KULLAN` | smallint |  | Uses rounding? |
| `CEP_TEL` | varchar | 20 | Mobile phone |
| `KAYIT_TARIHI` | timestamp |  | Creation time |
| `GARANTI_DURUMU` | smallint |  | Warranty status |
| `BLFIRSATKODU` | bigint |  | Number of the linked record (`FIRSAT.BLKODU`) |
| `BLKAMPANYAKODU` | bigint |  | Number of the linked record (`KAMPANYA.BLKODU`) |
| `ADRES_TANIMI` | varchar | 30 | Address definition |
| `MUSTERI_ARIZA_NOTU` | blob |  | Fault reported by the customer note |
| `ACIKLAMA_2` | blob |  | Description 2 |
| `TOPLAM_PARCA_KPB` | double precision |  | Parts total, main currency |
| `TOPLAM_PARCA_DVZ` | double precision |  | Parts total, foreign currency |
| `MUHASEBE_FISTARIHI` | timestamp |  | Ledger slip date |
| `EK_PARCALAR` | blob |  | Additional parts |
| `TOPLAM_YPLISLEM_KPB` | double precision |  | Total of the work done, main currency |
| `RANDEVU_DURUMU` | smallint |  | Appointment status |
| `DIS_BLCRKODU` | bigint |  | Number of the linked record (`CARI.BLKODU`) |
| `DIS_CARIKODU` | varchar | 30 | Account code of the external service |
| `DIS_TICARI_UNVANI` | varchar | 250 | Trade name of the external service |
| `DIS_ADI_SOYADI` | varchar | 40 | Name of the person at the external service |
| `DIS_GIDIS_TARIHI` | timestamp |  | Date sent to the external service |
| `DIS_DONUS_TARIHI` | timestamp |  | Date returned from the external service |
| `DIS_ACIKLAMA` | varchar | 500 | External service note |
| `BLSOZKODU` | bigint |  | Number of the linked record (`SERVIS_SOZLESME.BLKODU`) |
| `TOPLAM_DISSRV_1_KPB` | double precision |  | External service total 1, main currency |
| `TOPLAM_DISSRV_2_KPB` | double precision |  | External service total 2, main currency |
| `TOPLAM_DISSRV_FARK_KPB` | double precision |  | External service total difference, main currency |
| `OZELALANTANIM_2` | varchar | 30 | Custom field 2 * |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLCRKODU` | [`CARI`](04-cari.md#cari) | matches BLKODU |
| `BLSERVISARACKODU` | [`SERVIS_ARAC`](#servis_arac) | matches BLKODU |
| `BLFIRSATKODU` | [`FIRSAT`](05-crm.md#firsat) | matches BLKODU |
| `BLKAMPANYAKODU` | [`KAMPANYA`](03-fiyat.md#kampanya) | matches BLKODU |
| `DIS_BLCRKODU` | [`CARI`](04-cari.md#cari) | matches BLKODU * |
| `BLSOZKODU` | [`SERVIS_SOZLESME`](#servis_sozlesme) | matches BLKODU * |

## SERVISHR

Lines of a service slip

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `BLMASKODU` | bigint |  | Number of the parent record |
| `BLSTKODU` | bigint |  | Number of the linked record (`STOK.BLKODU`) |
| `STOKKODU` | varchar | 30 | Item code |
| `STOK_ADI` | varchar | 250 | Item name |
| `BIRIMI` | varchar | 15 | Unit |
| `BIRIMI_2` | varchar | 15 | Second unit |
| `MIKTARI` | double precision |  | Quantity |
| `MIKTARI_2` | double precision |  | Quantity in the second unit |
| `KPB_FIYATI` | double precision |  | Price (local currency) |
| `KPB_KDV_HARICFY` | double precision |  | Price excluding VAT (local currency) |
| `KPB_ARA_TUTAR` | double precision |  | Subtotal (local currency) |
| `DVZ_FIYATI` | double precision |  | Price (foreign currency) |
| `DVZ_KDV_HARICFY` | double precision |  | Price excluding VAT (foreign currency) |
| `DVZ_ARA_TUTAR` | double precision |  | Subtotal (foreign currency) |
| `DOVIZ_BIRIMI` | varchar | 4 | Currency |
| `BIRIM_CARPANI` | double precision |  | Unit conversion factor |
| `KDV_ORANI` | double precision |  | VAT rate |
| `KDV_TUTARI` | double precision |  | VAT amount |
| `KPB_TOPLAM_TUTAR` | double precision |  | Total amount (local currency) |
| `KPB_KDVLI_TUTAR` | double precision |  | Amount including VAT (local currency) |
| `DVZ_TOPLAM_TUTAR` | double precision |  | Total amount (foreign currency) |
| `DVZ_KDVLI_TUTAR` | double precision |  | Amount including VAT (foreign currency) |
| `DEPO_ADI` | varchar | 30 | Warehouse name |
| `MUH_KODU_GENEL` | varchar | 30 | Ledger account code |
| `OZEL_KODU` | varchar | 20 | Special code |
| `EKBILGI_1` | varchar | 30 | Extra information 1 |
| `EKBILGI_2` | varchar | 30 | Extra information 2 |
| `EKBILGI_3` | varchar | 30 | Extra information 3 |
| `EKBILGI_4` | varchar | 30 | Extra information 4 |
| `PAZ_PERSONEL` | varchar | 40 | Salesperson |
| `PAZ_PERS_BLKODU` | bigint |  | Record number of the salesperson |
| `PAZ_URUN_ORANI` | double precision |  | Commission rate by product |
| `PAZ_ISC_ORANI` | double precision |  | Labour commission rate |
| `BARKODU` | varchar | 100 | Barcode |
| `BLHZMKODU` | bigint |  | Number of the linked record (`HIZMET.BLKODU`) |
| `BIRIMLER` | blob |  | Unit details |
| `KPBDVZ` | smallint |  | Whether the document is in local or foreign currency |
| `ANA_STOKKODU` | varchar | 30 | Main item code |
| `ISK_ORAN_CARI` | double precision |  | Account discount rate |
| `ISK_TUTAR_CARI` | double precision |  | Account discount amount |
| `ISK_SNTUTAR_CARI` | double precision |  | Amount after account discount |
| `ISK_ORAN_1` | double precision |  | Discount rate 1 |
| `ISK_TUTAR_1` | double precision |  | Discount amount 1 |
| `ISK_SNTUTAR_1` | double precision |  | Amount after discount 1 |
| `ISK_ORAN_2` | double precision |  | Discount rate 2 |
| `ISK_TUTAR_2` | double precision |  | Discount amount 2 |
| `ISK_SNTUTAR_2` | double precision |  | Amount after discount 2 |
| `ISK_ORAN_3` | double precision |  | Discount rate 3 |
| `ISK_TUTAR_3` | double precision |  | Discount amount 3 |
| `ISK_SNTUTAR_3` | double precision |  | Amount after discount 3 |
| `ISK_ORAN_STOK` | double precision |  | Item discount rate |
| `ISK_TUTAR_STOK` | double precision |  | Item discount amount |
| `ISK_SNTUTAR_STOK` | double precision |  | Amount after item discount |
| `ISK_OZEL` | double precision |  | Special discount |
| `ISK_SNTUTAR_OZEL` | double precision |  | Amount after special discount |
| `KPB_IND_FIYAT` | double precision |  | Discounted price (local currency) |
| `KPB_IND_TUTAR` | double precision |  | Discounted amount (local currency) |
| `DVZ_IND_FIYAT` | double precision |  | Discounted price (foreign currency) |
| `DVZ_IND_TUTAR` | double precision |  | Discounted amount (foreign currency) |
| `KDV_DURUMU` | smallint |  | VAT status (included or excluded) |
| `SIRA_NO` | smallint |  | Line number |
| `ISK_TUTAR_CARI_DVZ` | double precision |  | Account discount amount (foreign currency) |
| `ISK_SNTUTAR_CARI_DVZ` | double precision |  | Amount after account discount (foreign currency) |
| `ISK_TUTAR_1_DVZ` | double precision |  | Discount amount 1 (foreign currency) |
| `ISK_SNTUTAR_1_DVZ` | double precision |  | Amount after discount 1 (foreign currency) |
| `ISK_TUTAR_2_DVZ` | double precision |  | Discount amount 2 (foreign currency) |
| `ISK_SNTUTAR_2_DVZ` | double precision |  | Amount after discount 2 (foreign currency) |
| `ISK_TUTAR_3_DVZ` | double precision |  | Discount amount 3 (foreign currency) |
| `ISK_SNTUTAR_3_DVZ` | double precision |  | Amount after discount 3 (foreign currency) |
| `ISK_TUTAR_STOK_DVZ` | double precision |  | Item discount amount (foreign currency) |
| `ISK_SNTUTAR_STOK_DVZ` | double precision |  | Amount after item discount (foreign currency) |
| `ISK_OZEL_DVZ` | double precision |  | Special discount (foreign currency) |
| `ISK_SNTUTAR_OZEL_DVZ` | double precision |  | Amount after special discount (foreign currency) |
| `DOVIZ_ALIS` | double precision |  | Buying rate at document time |
| `DOVIZ_SATIS` | double precision |  | Selling rate at document time |
| `KPB_FIYATI_2` | double precision |  | Price 2 (local currency) |
| `SERINO_KULLAN` | smallint |  | Uses serial numbers? |
| `DVZ_FIYATI_2` | double precision |  | Price 2 (foreign currency) |
| `STOK_ADI_YD` | varchar | 250 | Item name in a foreign language |
| `VARYANT_KODU` | varchar | 50 | Variant code |
| `VARYANT_ACIKLAMA` | varchar | 200 | Variant description |
| `BLPAKETKODU` | bigint |  | Number of the linked record (`STOK_PAKET.BLKODU`) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLMASKODU` | [`SERVIS`](#servis) | matches BLKODU * |
| `BLSTKODU` | [`STOK`](01-stok-kart.md#stok) | matches BLKODU |
| `BLHZMKODU` | [`HIZMET`](01-stok-kart.md#hizmet) | matches BLKODU |
| `BLPAKETKODU` | [`STOK_PAKET`](01-stok-kart.md#stok_paket) | matches BLKODU * |

## SERVIS_ISLEM

Service operation definitions

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `ISLEM_KODU` | varchar | 20 | Transaction code |
| `ISLEM_TANIMI` | varchar | 150 | Transaction definition |
| `UCRETI` | double precision |  | Fee |
| `BLHIZMETKODU` | integer |  | Number of the linked record (`HIZMET.BLKODU`) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLHIZMETKODU` | [`HIZMET`](01-stok-kart.md#hizmet) | matches BLKODU * |

## SERVIS_FIS_ISLEMLERI

Operations done on a service slip

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `BLMASKODU` | bigint |  | Number of the parent record |
| `ISLEM_KODU` | varchar | 20 | Transaction code |
| `ISLEM_TANIMI` | varchar | 150 | Transaction definition |
| `DURUMU` | smallint |  | Status |
| `ACIKLAMA` | varchar | 100 | Description |
| `UCRETI` | double precision |  | Fee |
| `BSL_TARIHI` | timestamp |  | Start date |
| `BTS_TARIHI` | timestamp |  | End date |
| `ISLEM_SAATI` | double precision |  | Transaction time |
| `SAATI_UCRETI` | double precision |  | Time fee |
| `BLHIZMETKODU` | integer |  | Number of the linked record (`HIZMET.BLKODU`) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLMASKODU` | [`SERVIS`](#servis) | matches BLKODU * |
| `BLHIZMETKODU` | [`HIZMET`](01-stok-kart.md#hizmet) | matches BLKODU * |

## SERVIS_FIS_PERSONEL

Staff on a service slip

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `BLMASKODU` | bigint |  | Number of the parent record |
| `BLCRKODU` | bigint |  | Number of the linked record (`CARI.BLKODU`) |
| `ADI_SOYADI` | varchar | 101 | Full name |
| `MODUL` | varchar | 20 | Module |
| `BLSRKODU` | bigint |  | Number of the linked record (`SERVIS.BLKODU`) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLMASKODU` | [`SERVIS`](#servis) | matches BLKODU * |
| `BLCRKODU` | [`CARI`](04-cari.md#cari) | matches BLKODU |
| `BLSRKODU` | [`SERVIS`](#servis) | matches BLKODU * |

## SERVIS_FISDURUMU

Service slip status definitions

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `TANIMI` | varchar | 25 | Definition |
| `ACIKLAMA` | varchar | 100 | Description |
| `VARSAYILAN` | smallint |  | Is the default? |
| `KODU` | smallint |  | Code |
| `RENK` | integer |  | Colour |
| `SIRA_NO` | smallint |  | Line number |
| `YETKI_KULLANIM` | blob |  | Usage permission |
| `ISYUKU` | smallint |  | Workload |
| `FIS_EDITONAY_KNT` | smallint |  | Approval check when editing the slip |

## SERVIS_ARAC

Service vehicles

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `PLAKA` | varchar | 10 | Licence plate |
| `ARAC_TANIMI` | varchar | 150 | Vehicle definition |
| `OZEL_KODU1` | varchar | 20 | Special code 1 |
| `OZEL_KODU2` | varchar | 20 | Special code 2 |
| `ACIKLAMA` | varchar | 300 | Description |
| `KAYIT_TARIHI` | timestamp |  | Creation time |
| `KAYDEDEN` | varchar | 20 | User who created the record |
| `DEGISTIREN` | varchar | 20 | User who last changed the record |
| `DEGISTIRME_TARIHI` | timestamp |  | Last change time |
| `SUBE_KODU` | varchar | 30 | Branch code |
| `SOFOR_ADI` | varchar | 40 | Driver name |
| `KAPASITE_HACIM` | double precision |  | Capacity volume |
| `SOFOR_TEL` | varchar | 20 | Driver phone |
| `TC_KIMLIK_NO` | varchar | 11 | National ID number |
| `VARSAYILAN` | smallint |  | Is the default? |
| `DORSE_PLAKA` | varchar | 10 | Trailer plate |
| `OFFLINE_GUID` | varchar | 40 | Offline synchronisation ID |
| `OFFLINE_DURUM` | smallint |  | Offline synchronisation status |
| `KAPASITE_TONAJ` | double precision |  | Tonnage capacity |

## SERVIS_URUN

Products in service

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `ACIKLAMA` | varchar | 100 | Description |
| `URUN_ADI` | varchar | 250 | Product name |

## SERVIS_SOZLESME

Service contracts

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `BLCRKODU` | bigint |  | Number of the linked record (`CARI.BLKODU`) |
| `KAYIT_TARIHI` | timestamp |  | Creation time |
| `BASLAMA_TARIHI` | timestamp |  | Start date |
| `BITIS_TARIHI` | timestamp |  | End date |
| `SORUMLU_PERSONEL` | varchar | 50 | Staff in charge |
| `SOZLESME_NO` | varchar | 30 | Contract number |
| `TUTAR` | double precision |  | Amount |
| `PERIYODIK_ZAMAN` | smallint |  | Periodic time |
| `DURUMU` | smallint |  | Status |
| `ACIKLAMA` | varchar | 200 | Description |
| `DEGISTIRME_TARIHI` | timestamp |  | Last change time |
| `KAYDEDEN` | varchar | 20 | User who created the record |
| `DEGISTIREN` | varchar | 20 | User who last changed the record |
| `SUBE_KODU` | varchar | 30 | Branch code |
| `SILINDI` | smallint |  | Is deleted? Filter with `SILINDI = 0` in reports |
| `OZEL_KODU` | varchar | 20 | Special code |
| `DOVIZ_BIRIMI` | varchar | 4 | Currency |
| `ISLEM_KODU` | varchar | 20 | Transaction code |
| `TEKNIK_PERSONEL` | varchar | 50 | Technician |
| `PERIYODIK_RAKAM` | smallint |  | Period number |
| `GELECEK_BAKIM_TARIHI` | timestamp |  | Next maintenance date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLCRKODU` | [`CARI`](04-cari.md#cari) | matches BLKODU |

## SERVIS_SOZLESME_URUN

Products in a service contract

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `BLMASKODU` | bigint |  | Number of the parent record |
| `BLCARISERVISKODU` | bigint |  | Number of the linked record (`CARI_SERVIS.BLKODU`) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLMASKODU` | [`SERVIS_SOZLESME`](#servis_sozlesme) | matches BLKODU * |
| `BLCARISERVISKODU` | [`CARI_SERVIS`](04-cari.md#cari_servis) | matches BLKODU * |

## SERVIS_DISSRV

Items sent to external service

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `BLMASKODU` | bigint |  | Number of the parent record |
| `BLCRKODU` | bigint |  | Number of the linked record (`CARI.BLKODU`) |
| `CARIKODU` | varchar | 30 | Account code |
| `TICARI_UNVANI` | varchar | 250 | Company name |
| `ADI_SOYADI` | varchar | 101 | Full name |
| `ACIKLAMA` | blob |  | Description |
| `GIDIS_TARIHI` | timestamp |  | Departure date |
| `GIDIS_EVRAKNO` | varchar | 30 | Departure document number |
| `DONUS_TARIHI` | timestamp |  | Return date |
| `DONUS_EVRAKNO` | varchar | 30 | Return document number |
| `ISLEM_UCRETI_1` | double precision |  | Transaction fee 1 |
| `ISLEM_UCRETI_2` | double precision |  | Transaction fee 2 |
| `KAYDEDEN` | varchar | 20 | User who created the record |
| `DEGISTIREN` | varchar | 20 | User who last changed the record |
| `DEGISTIRME_TARIHI` | timestamp |  | Last change time |
| `ISLEM_UCRETI_FARKI` | double precision |  | Transaction fee difference |
| `OZEL_KODU_1` | varchar | 20 | Special code 1 |
| `OZEL_KODU_2` | varchar | 20 | Special code 2 |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLMASKODU` | [`SERVIS`](#servis) | matches BLKODU * |
| `BLCRKODU` | [`CARI`](04-cari.md#cari) | matches BLKODU |

## SERVIS_DISMODUL

External module links of a service slip

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `MODUL` | varchar | 10 | Module |
| `TARIHI` | timestamp |  | Date |
| `EVRAK_NO` | varchar | 30 | Document number |
| `MODUL_ADI` | varchar | 20 | Module name |
| `BLSRVKODU` | bigint |  | Number of the linked record (`SERVIS.BLKODU`) |
| `BLDMKODU` | bigint |  | Number of the document in the external module; the module is in the `MODUL` field |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLSRVKODU` | [`SERVIS`](#servis) | matches BLKODU * |

## SERVIS_KDV

Service slip totals by VAT rate

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `BLMASKODU` | bigint |  | Number of the parent record |
| `KDV_ORANI` | double precision |  | VAT rate |
| `KDV_MATRAHI` | double precision |  | VAT tax base |
| `KDV_TUTARI` | double precision |  | VAT amount |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLMASKODU` | [`SERVIS`](#servis) | matches BLKODU * |

## SERVIS_KUR

Exchange rates used on a service slip

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `BLMASKODU` | bigint |  | Number of the parent record |
| `DOVIZ_BIRIMI` | varchar | 4 | Currency |
| `DOVIZ_ALIS` | double precision |  | Buying rate at document time |
| `DOVIZ_SATIS` | double precision |  | Selling rate at document time |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLMASKODU` | [`SERVIS`](#servis) | matches BLKODU * |

## SERVIS_SERINO

Serial numbers of a service line

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `BLMASKODU` | bigint |  | Number of the parent record |
| `BLSTKODU` | bigint |  | Number of the linked record (`STOK.BLKODU`) |
| `TUTAR_TURU` | smallint |  | Direction of the movement (1 in, 0 out) |
| `SERINO` | varchar | 100 | Serial number |
| `ANA_SERINO` | varchar | 100 | Main serial number |
| `TARIHI` | timestamp |  | Date |
| `OZEL_KODU` | varchar | 20 | Special code |
| `ACIKLAMA` | varchar | 60 | Description |
| `GARANTI_TARIHI` | timestamp |  | Warranty date |
| `MIKTARI` | double precision |  | Quantity |
| `BLSRKODU` | bigint |  | Number of the linked record (`SERVIS.BLKODU`) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLMASKODU` | [`SERVIS`](#servis) | matches BLKODU * |
| `BLSTKODU` | [`STOK`](01-stok-kart.md#stok) | matches BLKODU |
| `BLSRKODU` | [`SERVIS`](#servis) | matches BLKODU * |

## TEKNIKDESTEK

Technical support records

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `BLCRKODU` | bigint |  | Number of the linked record (`CARI.BLKODU`) |
| `BLSTKODU` | bigint |  | Number of the linked record (`STOK.BLKODU`) |
| `ADI` | varchar | 50 | Name |
| `SOYADI` | varchar | 50 | Last name |
| `TICARI_UNVANI` | varchar | 250 | Company name |
| `IL` | varchar | 25 | Province |
| `ILCE` | varchar | 25 | District |
| `ULKE` | varchar | 25 | Country |
| `TEL1` | varchar | 20 | Phone 1 |
| `TEL2` | varchar | 20 | Phone 2 |
| `CEP_TEL` | varchar | 20 | Mobile phone |
| `EV_TEL` | varchar | 20 | Home phone |
| `EMAIL` | varchar | 60 | E-mail |
| `OZEL_KODU1` | varchar | 20 | Special code 1 |
| `OZEL_KODU2` | varchar | 20 | Special code 2 |
| `DURUMU` | smallint |  | Status |
| `ONCELIK` | smallint |  | Priority |
| `KATEGORI` | smallint |  | Category |
| `TIPI` | smallint |  | Type |
| `ACIKLAMA` | blob |  | Description |
| `KAYITTARIHI` | timestamp |  | Creation time |
| `SORUMLU` | varchar | 20 | Person in charge |
| `KAYDEDEN` | varchar | 20 | User who created the record |
| `DEGISTIREN` | varchar | 20 | User who last changed the record |
| `DEGISTIRME_TARIHI` | timestamp |  | Last change time |
| `KONU` | varchar | 100 | Subject |
| `KODU` | varchar | 30 | Code |
| `ENTEGRASYON` | varchar | 30 | Link to the module that created the movement |
| `ADRESI` | varchar | 250 | Address |
| `BILDIRIMSEKLI` | smallint |  | How it was reported |
| `BLCRSRKODU` | bigint |  | Number of the linked record (`CARI_SERVIS.BLKODU`) |
| `DESTEK_SURESI` | smallint |  | Support duration |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLCRKODU` | [`CARI`](04-cari.md#cari) | matches BLKODU |
| `BLSTKODU` | [`STOK`](01-stok-kart.md#stok) | matches BLKODU |
| `BLCRSRKODU` | [`CARI_SERVIS`](04-cari.md#cari_servis) | matches BLKODU * |
