# Stock Movements and Warehouses

[← Home](../README.md) · [Türkçe](../../moduller/02-stok-hareket.md) · 16 tables

| Table | Description |
|---|---|
| [`STOKHR`](#stokhr) | Stock movements (in and out) |
| [`STOKHR_MALIYET`](#stokhr_maliyet) | Costs of stock movements |
| [`STOK_DETAY_HAREKET`](#stok_detay_hareket) | Detailed stock movements |
| [`DEPO`](#depo) | Warehouses |
| [`STOK_DEPO`](#stok_depo) | Location and minimum, maximum quantities of an item in a warehouse |
| [`DEPO_LOKASYON_TANIM`](#depo_lokasyon_tanim) | Locations (shelf, bin) inside a warehouse |
| [`DEPO_LOKASYONHR`](#depo_lokasyonhr) | Warehouse location movements |
| [`STOK_BLOKE`](#stok_bloke) | Blocked (reserved) stock quantities |
| [`STOK_SAYIM_SONUC`](#stok_sayim_sonuc) | Stock count slips |
| [`STOK_SAYIM_SONUC_DT`](#stok_sayim_sonuc_dt) | Lines of a stock count slip |
| [`STOKDEPO_SAYIM`](#stokdepo_sayim) | Warehouse count records |
| [`SERI_NO`](#seri_no) | Serial numbers |
| [`SERILOT_NUMARA_TANIM`](#serilot_numara_tanim) | Serial and lot numbering definitions |
| [`SARFMLZM_FISI`](#sarfmlzm_fisi) | Consumable slips |
| [`SARFMLZM_FISI_DETAY`](#sarfmlzm_fisi_detay) | Lines of a consumable slip |
| [`STOK_SIPARIS_LISTESI`](#stok_siparis_listesi) | List of items to be ordered |

## STOKHR

Stock movements (in and out)

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `BLSTKODU` | bigint |  | Number of the linked record (`STOK.BLKODU`) |
| `TUTAR_TURU` | smallint |  | Direction of the movement (1 in, 0 out) |
| `TARIHI` | timestamp |  | Date |
| `EVRAK_NO` | varchar | 20 | Document number |
| `ACIKLAMA` | varchar | 100 | Description |
| `MIKTARI` | double precision |  | Quantity |
| `KPB_TUTARI` | double precision |  | Amount (local currency) |
| `KPB_FIYATI` | double precision |  | Price (local currency) |
| `DOVIZ_TUTARI` | double precision |  | Amount in foreign currency |
| `DOVIZ_FIYATI` | double precision |  | Price in foreign currency |
| `OZEL_KODU` | varchar | 20 | Special code |
| `CARIKODU` | varchar | 30 | Account code |
| `DOVIZ_KULLAN` | smallint |  | Uses foreign currency? |
| `KPBDVZ` | smallint |  | Whether the document is in local or foreign currency |
| `DOVIZ_BIRIMI` | varchar | 4 | Currency |
| `DOVIZ_HES_ISLE` | smallint |  | Post to the currency account? |
| `DOVIZ_ALIS` | double precision |  | Buying rate at document time |
| `DOVIZ_SATIS` | double precision |  | Selling rate at document time |
| `DEPO_ADI` | varchar | 30 | Warehouse name |
| `MIKTAR_2` | double precision |  | Quantity in the second unit |
| `KPB_GMIK` | double precision |  | Quantity in (local currency) |
| `KPB_CMIK` | double precision |  | Quantity out (local currency) |
| `KPB_GTUT` | double precision |  | Amount in (local currency) |
| `KPB_CTUT` | double precision |  | Amount out (local currency) |
| `DVZ_GMIK` | double precision |  | Quantity in (foreign currency) |
| `DVZ_CMIK` | double precision |  | Quantity out (foreign currency) |
| `DVZ_GTUT` | double precision |  | Amount in (foreign currency) |
| `DVZ_CTUT` | double precision |  | Amount out (foreign currency) |
| `ENTEGRASYON` | varchar | 30 | Link to the module that created the movement |
| `DEVIR` | smallint |  | Is an opening (carry-forward) record? |
| `IADE` | smallint |  | Is a return? |
| `SILINDI` | smallint |  | Is deleted? Filter with `SILINDI = 0` in reports |
| `KAYDEDEN` | varchar | 20 | User who created the record |
| `DEGISTIREN` | varchar | 20 | User who last changed the record |
| `DEGISTIRME_TARIHI` | timestamp |  | Last change time |
| `EKBILGI_1` | varchar | 30 | Extra information 1 |
| `EKBILGI_2` | varchar | 30 | Extra information 2 |
| `EKBILGI_3` | varchar | 30 | Extra information 3 |
| `EKBILGI_4` | varchar | 30 | Extra information 4 |
| `MALIYETE_EKLE` | smallint |  | Add to cost? |
| `BIRIM_2` | varchar | 15 | Second unit |
| `ANA_STOKKODU` | varchar | 30 | Main item code |
| `SUBE_KODU` | varchar | 30 | Branch code |
| `GM_ENTEGRASYON` | smallint |  | General ledger transfer information |
| `TRANSFER_IRSALIYESI` | smallint |  | Is it a transfer delivery note? |
| `EK_MALIYET_KPB` | double precision |  | Additional cost (local currency) |
| `EK_MALIYET_DVZ` | double precision |  | Additional cost (foreign currency) |
| `OFFLINE_DURUM` | smallint |  | Offline synchronisation status |
| `BLFHKODU` | bigint |  | Number of the linked record (`FATURAHR.BLKODU`) |
| `SOURCE_APP` | varchar | 20 | Application that created the record |
| `KAYIT_TARIHI` | timestamp |  | Creation time |
| `VARYANT_KODU` | varchar | 50 | Variant code |
| `VARYANT_ACIKLAMA` | varchar | 200 | Variant description |
| `BLDEPOTRS_KODU` | bigint |  | Number of the warehouse transfer record |
| `BLSAYIMKODU` | bigint |  | Number of the linked record (`STOK_SAYIM_SONUC.BLKODU`) |
| `KPB_GMIK_M` | double precision |  | Quantity in, in the main currency calculation |
| `KPB_GFYT_M` | double precision |  | Inbound price in the main currency |
| `KPB_CMIK_M` | double precision |  | Quantity out, in the main currency calculation |
| `KPB_CFYT_M` | double precision |  | Outbound price in the main currency |
| `DVZ_GMIK_M` | double precision |  | Quantity in, in the foreign currency calculation |
| `DVZ_GFYT_M` | double precision |  | Inbound price in foreign currency |
| `DVZ_CMIK_M` | double precision |  | Quantity out, in the foreign currency calculation |
| `DVZ_CFYT_M` | double precision |  | Outbound price in foreign currency |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLSTKODU` | [`STOK`](01-stok-kart.md#stok) | matches BLKODU |
| `BLFHKODU` | [`FATURAHR`](06-fatura.md#faturahr) | matches BLKODU |
| `BLSAYIMKODU` | [`STOK_SAYIM_SONUC`](#stok_sayim_sonuc) | matches BLKODU |

## STOKHR_MALIYET

Costs of stock movements

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `BLSTKODU` | bigint |  | Number of the linked record (`STOK.BLKODU`) |
| `BAG_KODU` | varchar | 30 | Link code |
| `ISLEM_TIPI` | smallint |  | Transaction type |
| `MIKTARI` | double precision |  | Quantity |
| `KPB_FIYATI` | double precision |  | Price (local currency) |
| `DVZ_FIYATI` | double precision |  | Price (foreign currency) |
| `SILINDI` | smallint |  | Is deleted? Filter with `SILINDI = 0` in reports |
| `BLHRKODU` | bigint |  | Number of the linked transaction line |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLSTKODU` | [`STOK`](01-stok-kart.md#stok) | matches BLKODU |

## STOK_DETAY_HAREKET

Detailed stock movements

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `STOK_TIPI` | smallint |  | Item type |
| `MODUL` | varchar | 30 | Module |
| `BLMASKODU` | bigint |  | Number of the parent record |
| `BLSTKODU` | bigint |  | Number of the linked record (`STOK.BLKODU`) |
| `STOKKODU` | varchar | 30 | Item code |
| `STOK_ADI` | varchar | 250 | Item name |
| `OZEL_DEGER` | varchar | 50 | Special value |
| `FARK_TUTARI` | double precision |  | Difference amount |
| `ACIKLAMA` | varchar | 100 | Description |
| `TANIMI` | varchar | 50 | Definition |
| `HESAP` | varchar | 4 | Account |
| `BIRIM_FIYATI` | double precision |  | Unit price |
| `MIKTARI` | double precision |  | Quantity |
| `BLHRKODU` | bigint |  | Number of the linked transaction line |
| `BLDETAY_KODU` | smallint |  | Number of the extra detail record |
| `BLDETAY_PARENTKODU` | bigint |  | Number of the parent extra detail record |
| `OZEL_DEGER_BLKODU` | bigint |  | Number of the special value record |
| `ZORUNLU_TANIM` | smallint |  | Mandatory definition option |
| `PARENT_TANIMI` | varchar | 50 | Definition of the parent record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLMASKODU` | [`STOK`](01-stok-kart.md#stok) | matches BLKODU * |
| `BLSTKODU` | [`STOK`](01-stok-kart.md#stok) | matches BLKODU |

## DEPO

Warehouses

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `DEPO_ADI` | varchar | 30 | Warehouse name |
| `YETKILISI` | varchar | 101 | Contact person |
| `TELEFON` | varchar | 20 | Phone |
| `FAKS` | varchar | 20 | Fax |
| `ADRESI` | varchar | 250 | Address |
| `KAYDEDEN` | varchar | 20 | User who created the record |
| `DEGISTIREN` | varchar | 20 | User who last changed the record |
| `DEGISTIRME_TARIHI` | timestamp |  | Last change time |
| `TERMINALLER` | blob |  | Terminals allowed to use it |
| `KULLANICILAR` | blob |  | Users allowed to use it |
| `SUBE_KODU` | varchar | 30 | Branch code |
| `AKTIF` | smallint |  | Is active? (1 active, 0 inactive) |
| `KAYIT_TARIHI` | timestamp |  | Creation time |

## STOK_DEPO

Location and minimum, maximum quantities of an item in a warehouse

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `BLSTKODU` | bigint |  | Number of the linked record (`STOK.BLKODU`) |
| `KORIDOR_NO` | varchar | 10 | Aisle number |
| `RAF_NO` | varchar | 10 | Shelf number |
| `YER_NO` | varchar | 10 | Position number |
| `DEPO_ADI` | varchar | 30 | Warehouse name |
| `MIKTAR_MINIMUM` | double precision |  | Minimum quantity |
| `MIKTAR_MAXIMUM` | double precision |  | Maximum quantity |
| `SIPARIS_EKLE` | smallint |  | Create an order automatically? |
| `SIPARIS_MINIMUM_MIKTAR` | double precision |  | Minimum order quantity |
| `SIPARIS_EKLENECEK_MIKTAR` | double precision |  | Quantity to add to the order |
| `SIPARIS_DURUMU` | smallint |  | Order status |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLSTKODU` | [`STOK`](01-stok-kart.md#stok) | matches BLKODU |

## DEPO_LOKASYON_TANIM

Locations (shelf, bin) inside a warehouse

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `BLMASKODU` | bigint |  | Number of the parent record |
| `KODU` | varchar | 30 | Code |
| `TANIMI` | varchar | 100 | Definition |
| `SIRALAMA` | smallint |  | Sort order |
| `UST_KODU` | varchar | 30 | Code of the parent record |
| `DEPO_ADI` | varchar | 30 | Warehouse name |
| `KONUM_X` | integer |  | Horizontal position |
| `KONUM_Y` | integer |  | Vertical position |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLMASKODU` | [`DEPO`](#depo) | matches BLKODU * |

## DEPO_LOKASYONHR

Warehouse location movements

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `BLMASKODU` | bigint |  | Number of the parent record |
| `BLSTKODU` | bigint |  | Number of the linked record (`STOK.BLKODU`) |
| `TARIHI` | timestamp |  | Date |
| `MIKTARI` | double precision |  | Quantity |
| `TUTAR_TURU` | smallint |  | Direction of the movement (1 in, 0 out) |
| `EVRAK_NO` | varchar | 30 | Document number |
| `KAYDEDEN` | varchar | 20 | User who created the record |
| `DEGISTIREN` | varchar | 20 | User who last changed the record |
| `DEGISTIRME_TARIHI` | timestamp |  | Last change time |
| `VARYANT_KODU` | varchar | 50 | Variant code |
| `VARYANT_ACIKLAMA` | varchar | 200 | Variant description |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLMASKODU` | [`DEPO`](#depo) | matches BLKODU * |
| `BLSTKODU` | [`STOK`](01-stok-kart.md#stok) | matches BLKODU |

## STOK_BLOKE

Blocked (reserved) stock quantities

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `BLSTKODU` | bigint |  | Number of the linked record (`STOK.BLKODU`) |
| `BLCRKODU` | bigint |  | Number of the linked record (`CARI.BLKODU`) |
| `GECERLILIK_TARIHI` | timestamp |  | Valid until |
| `BAG_NO` | varchar | 30 | Link number (ties records of the same transaction) |
| `MODUL` | varchar | 30 | Module |
| `EVRAK_NO` | varchar | 30 | Document number |
| `SILINDI` | smallint |  | Is deleted? Filter with `SILINDI = 0` in reports |
| `GIREN_MIKTAR` | double precision |  | Quantity in |
| `CIKAN_MIKTAR` | double precision |  | Quantity out |
| `SUBE_KODU` | varchar | 30 | Branch code |
| `DEPO_ADI` | varchar | 30 | Warehouse name |
| `ANA_STOKKODU` | varchar | 30 | Main item code |
| `OFFLINE_GUID` | varchar | 40 | Offline synchronisation ID |
| `OFFLINE_DURUM` | smallint |  | Offline synchronisation status |
| `VARYANT_KODU` | varchar | 50 | Variant code |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLSTKODU` | [`STOK`](01-stok-kart.md#stok) | matches BLKODU |
| `BLCRKODU` | [`CARI`](04-cari.md#cari) | matches BLKODU |

## STOK_SAYIM_SONUC

Stock count slips

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `DEPO_ADI` | varchar | 30 | Warehouse name |
| `SUBE_KODU` | varchar | 30 | Branch code |
| `ISLEM_TARIHI` | timestamp |  | Transaction date |
| `ACIKLAMA` | varchar | 100 | Description |
| `GM_ENTEGRASYON` | smallint |  | General ledger transfer information |
| `GM_HESKODU_BORC` | varchar | 30 | Debit ledger account code |
| `GM_HESKODU_ALACAK` | varchar | 30 | Credit ledger account code |
| `TOPLAM_TUTAR` | double precision |  | Total amount |
| `KAYDEDEN` | varchar | 20 | User who created the record |
| `KAYIT_TARIHI` | timestamp |  | Creation time |
| `MALIYET_TIPI` | smallint |  | Cost type |
| `HESAP` | varchar | 6 | Account |
| `OFFLINE_DURUM` | smallint |  | Offline synchronisation status |
| `OFFLINE_GUID` | varchar | 40 | Offline synchronisation ID |

## STOK_SAYIM_SONUC_DT

Lines of a stock count slip

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `BLMASKODU` | bigint |  | Number of the parent record |
| `BLSTKODU` | bigint |  | Number of the linked record (`STOK.BLKODU`) |
| `MIKTARI_ENV` | double precision |  | Inventory quantity |
| `MIKTARI_SAYIM` | double precision |  | Count quantity |
| `MIKTARI_FARK` | double precision |  | Quantity difference |
| `BIRIM_FIYATI` | double precision |  | Unit price |
| `TOPLAM_TUTAR` | double precision |  | Total amount |
| `VARYANT_KODU` | varchar | 50 | Variant code |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLMASKODU` | [`STOK_SAYIM_SONUC`](#stok_sayim_sonuc) | matches BLKODU * |
| `BLSTKODU` | [`STOK`](01-stok-kart.md#stok) | matches BLKODU |

## STOKDEPO_SAYIM

Warehouse count records

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `BLSTKODU` | bigint |  | Number of the linked record (`STOK.BLKODU`) |
| `MIKTARI` | double precision |  | Quantity |
| `BIRIMI` | varchar | 15 | Unit |
| `DEPO_ADI` | varchar | 30 | Warehouse name |
| `TARIHI` | timestamp |  | Date |
| `KAYDEDEN` | varchar | 20 | User who created the record |
| `DURUMU` | smallint |  | Status |
| `ACIKLAMA` | varchar | 50 | Description |
| `SERINO` | varchar | 40 | Serial number |
| `SOURCE_APP` | varchar | 20 | Application that created the record |
| `BLSAYIMKODU` | bigint |  | Number of the linked record (`STOK_SAYIM_SONUC.BLKODU`) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLSTKODU` | [`STOK`](01-stok-kart.md#stok) | matches BLKODU |
| `BLSAYIMKODU` | [`STOK_SAYIM_SONUC`](#stok_sayim_sonuc) | matches BLKODU |

## SERI_NO

Serial numbers

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `BLSTKODU` | bigint |  | Number of the linked record (`STOK.BLKODU`) |
| `BLFHKODU` | bigint |  | Number of the linked record (`FATURAHR.BLKODU`) |
| `ISLEM_TURU` | smallint |  | Transaction type |
| `SERINO` | varchar | 100 | Serial number |
| `ANA_SERINO` | varchar | 100 | Main serial number |
| `CARIKODU` | varchar | 30 | Account code |
| `TARIHI` | timestamp |  | Date |
| `OZEL_KODU` | varchar | 20 | Special code |
| `ACIKLAMA` | varchar | 60 | Description |
| `GARANTI_TARIHI` | timestamp |  | Warranty date |
| `SERVIS_NO` | varchar | 30 | Service slip number |
| `FATURA_NO` | varchar | 30 | Invoice number |
| `SILINDI` | smallint |  | Is deleted? Filter with `SILINDI = 0` in reports |
| `KAYDEDEN` | varchar | 20 | User who created the record |
| `DEGISTIREN` | varchar | 20 | User who last changed the record |
| `DEGISTIRME_TARIHI` | timestamp |  | Last change time |
| `BAG_NO` | varchar | 30 | Link number (ties records of the same transaction) |
| `ESKI_SERINO` | varchar | 40 | Old serial number |
| `SUBE_KODU` | varchar | 30 | Branch code |
| `GARANTI_ACIKLAMA` | varchar | 200 | Warranty description |
| `DEPO_ADI` | varchar | 30 | Warehouse name |
| `OFFLINE_DURUM` | smallint |  | Offline synchronisation status |
| `MIKTARI` | double precision |  | Quantity |
| `BLSHKODU` | bigint |  | Number of the linked record (`STOKHR.BLKODU`) |
| `SON_KULLANMA_TARIHI` | timestamp |  | Expiry date |
| `KAYIT_TARIHI` | timestamp |  | Creation time |
| `URETIM_TARIHI` | timestamp |  | Production date |
| `GARANTIDE` | smallint |  | Whether it is at warranty service |
| `GARANTIYE_GIDIS` | timestamp |  | Date sent to warranty service |
| `GARANTIDEN_DONUS` | timestamp |  | Date returned from warranty service |
| `GARANTIDEN_DEGISTI` | smallint |  | Whether it was replaced under warranty |
| `GARANTI_BLCRKODU` | bigint |  | Number of the linked record (`CARI.BLKODU`) |
| `IZLEME_TIPI` | smallint |  | Tracking type |
| `MLY_KPB_FIYATI` | double precision |  | Cost price in the main currency |
| `MLY_KPB_EK_MALIYET` | double precision |  | Additional cost in the main currency |
| `MLY_DOVIZ_FIYATI` | double precision |  | Cost price in foreign currency |
| `MLY_DOVIZ_BIRIMI` | varchar | 6 | Currency of the cost |
| `MLY_DOVIZ_KULLAN` | smallint |  | Option to use foreign currency for the cost |
| `MLY_DOVIZ_HES_ISLE` | smallint |  | Option to post the cost to the foreign currency account |
| `MLY_DOVIZ_EK_MALIYET` | double precision |  | Additional cost in foreign currency |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLSTKODU` | [`STOK`](01-stok-kart.md#stok) | matches BLKODU |
| `BLFHKODU` | [`FATURAHR`](06-fatura.md#faturahr) | matches BLKODU |
| `BLSHKODU` | [`STOKHR`](#stokhr) | matches BLKODU |
| `GARANTI_BLCRKODU` | [`CARI`](04-cari.md#cari) | matches BLKODU * |

## SERILOT_NUMARA_TANIM

Serial and lot numbering definitions

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `MODUL_KODU` | varchar | 20 | Module code |
| `FORMUL` | varchar | 200 | Formula |

## SARFMLZM_FISI

Consumable slips

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `KAYIT_TURU` | smallint |  | Record type |
| `KAYIT_TARIHI` | timestamp |  | Creation time |
| `EVRAK_NO` | varchar | 30 | Document number |
| `OZEL_KODU` | varchar | 20 | Special code |
| `DEPO_ADI` | varchar | 30 | Warehouse name |
| `DOVIZ_KULLAN` | smallint |  | Uses foreign currency? |
| `DVZ_HSISLE_STOK` | smallint |  | Amount to post to the item account (foreign currency) |
| `DOVIZ_BIRIMI` | varchar | 4 | Currency |
| `ACIKLAMA` | varchar | 250 | Description |
| `SUBE_KODU` | varchar | 30 | Branch code |
| `KAYDEDEN` | varchar | 20 | User who created the record |
| `DEGISTIREN` | varchar | 20 | User who last changed the record |
| `DEGISTIRME_TARIHI` | timestamp |  | Last change time |
| `EDF_BELGE_TURU` | varchar | 30 | E-ledger document type |
| `EDF_BELGE_TURU_DIG` | varchar | 30 | E-ledger other document type note |
| `SMFISI_TANIMI` | varchar | 150 | Consumables slip definition |
| `TOP_MIKTARI` | double precision |  | Total quantity |
| `TOP_MIKTARI_2` | double precision |  | Second total quantity |
| `TOP_KPB_TUTARI` | double precision |  | Total amount in the main currency |
| `TOP_DVZ_TUTARI` | double precision |  | Total amount in foreign currency |
| `YEVMIYE_BELGETURU` | varchar | 10 | Journal document type |

## SARFMLZM_FISI_DETAY

Lines of a consumable slip

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `BLSTKODU` | bigint |  | Number of the linked record (`STOK.BLKODU`) |
| `STOKKODU` | varchar | 30 | Item code |
| `STOK_ADI` | varchar | 250 | Item name |
| `DEPO_ADI` | varchar | 30 | Warehouse name |
| `OZEL_KODU` | varchar | 20 | Special code |
| `ISLEM_TARIHI` | timestamp |  | Transaction date |
| `BIRIM_CARPANI` | double precision |  | Unit conversion factor |
| `BIRIMLER` | blob |  | Unit details |
| `KPBDVZ` | smallint |  | Whether the document is in local or foreign currency |
| `DVZ_HSISLE_STOK` | smallint |  | Amount to post to the item account (foreign currency) |
| `DOVIZ_BIRIMI` | varchar | 4 | Currency |
| `DOVIZ_ALIS` | double precision |  | Buying rate at document time |
| `DOVIZ_SATIS` | double precision |  | Selling rate at document time |
| `BIRIMI` | varchar | 15 | Unit |
| `BIRIMI_2` | varchar | 15 | Second unit |
| `MIKTARI` | double precision |  | Quantity |
| `MIKTARI_2` | double precision |  | Quantity in the second unit |
| `FIYATI` | double precision |  | Price |
| `KPB_FIYATI` | double precision |  | Price (local currency) |
| `DVZ_FIYATI` | double precision |  | Price (foreign currency) |
| `KPB_TUTARI` | double precision |  | Amount (local currency) |
| `DVZ_TUTARI` | double precision |  | Amount (foreign currency) |
| `SATIR_ACIKLAMASI` | varchar | 100 | Line description |
| `MUH_KODU_GENEL` | varchar | 30 | Ledger account code |
| `BARKODU` | varchar | 100 | Barcode |
| `SERINO_KULLAN` | smallint |  | Uses serial numbers? |
| `MASRAF_MERKEZI` | varchar | 30 | Cost centre |
| `BLSMFKODU` | bigint |  | Number of the linked record (`SARFMLZM_FISI.BLKODU`) |
| `BELGETURU_KODU` | varchar | 10 | Document type code |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLSTKODU` | [`STOK`](01-stok-kart.md#stok) | matches BLKODU |
| `BLSMFKODU` | [`SARFMLZM_FISI`](#sarfmlzm_fisi) | matches BLKODU * |

## STOK_SIPARIS_LISTESI

List of items to be ordered

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `BLSTKODU` | bigint |  | Number of the linked record (`STOK.BLKODU`) |
| `MIKTARI` | double precision |  | Quantity |
| `EVRAK_NO` | varchar | 30 | Document number |
| `DURUMU` | smallint |  | Status |
| `ACIKLAMA` | varchar | 100 | Description |
| `KAYDEDEN` | varchar | 20 | User who created the record |
| `DEGISTIREN` | varchar | 20 | User who last changed the record |
| `BAGKODU` | varchar | 30 | Link code |
| `SUBE_KODU` | varchar | 30 | Branch code |
| `TARIHI` | timestamp |  | Date |
| `DEGISTIRME_TARIHI` | timestamp |  | Last change time |
| `SIPARIS_TURU` | smallint |  | Order type (1 sales, 2 purchase) |
| `TERMIN_TARIHI` | timestamp |  | Due date |
| `OZEL_KODU` | varchar | 20 | Special code |
| `BIRIMI` | varchar | 15 | Unit |
| `VARYANT_KODU` | varchar | 50 | Variant code |
| `BLTEDKODU` | bigint |  | Record number of the supplier |
| `TLP_DEPO_ADI` | varchar | 30 | Name of the requesting warehouse |
| `HDF_SUBE_KODU` | varchar | 30 | Target branch code |
| `HDF_DEPO_ADI` | varchar | 30 | Target warehouse name |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLSTKODU` | [`STOK`](01-stok-kart.md#stok) | matches BLKODU |
