# Item Cards

[← Home](../README.md) · [Türkçe](../../moduller/01-stok-kart.md) · 30 tables

| Table | Description |
|---|---|
| [`STOK`](#stok) | Item cards |
| [`STOK_BARKOD`](#stok_barkod) | Additional barcodes of an item |
| [`STOK_BIRIMLERI`](#stok_birimleri) | Additional units of an item and their conversion factors |
| [`STOK_TEDARIKCI`](#stok_tedarikci) | Suppliers of an item |
| [`STOK_ALTERNATIF`](#stok_alternatif) | Alternative items |
| [`STOK_ALT_URUNLER`](#stok_alt_urunler) | Sub-products of an item |
| [`STOK_UYUMLU_MARKALAR`](#stok_uyumlu_markalar) | Brands and models an item is compatible with |
| [`STOK_KATEGORI`](#stok_kategori) | Item categories |
| [`STOK_EK_DETAY`](#stok_ek_detay) | Extra details of an item card |
| [`STOK_OZELLIK_TANIM`](#stok_ozellik_tanim) | Item feature definitions |
| [`STOK_OZELLIK_TANIM_DT`](#stok_ozellik_tanim_dt) | Values of an item feature definition |
| [`STOK_KAREKOD_TANIM`](#stok_karekod_tanim) | QR code reading definitions |
| [`STOK_ETICVARYANT`](#stok_eticvaryant) | E-commerce variants of an item |
| [`STOK_PAKET`](#stok_paket) | Package (set) item definitions |
| [`STOK_PAKET_DT`](#stok_paket_dt) | Items inside a package |
| [`STOK_PAKET_DT_SRV`](#stok_paket_dt_srv) | Service lines of a package |
| [`STOK_GMUHASEBE`](#stok_gmuhasebe) | General ledger account links of an item |
| [`VARYANT`](#varyant) | Variant definitions (colour, size and so on) |
| [`VARYANT_GRP`](#varyant_grp) | Variant groups |
| [`GRUP`](#grup) | Main groups (items, accounts and other modules) |
| [`GRUP_ARA`](#grup_ara) | Middle groups |
| [`GRUP_ALT`](#grup_alt) | Sub groups |
| [`MARKA`](#marka) | Brands |
| [`MODEL`](#model) | Models |
| [`RENK_TANIM`](#renk_tanim) | Colours |
| [`BEDEN_TANIM`](#beden_tanim) | Sizes |
| [`BARKOD_TIPI`](#barkod_tipi) | Barcode types |
| [`HIZMET`](#hizmet) | Service cards |
| [`ENBOY_FORMUL_TANIM`](#enboy_formul_tanim) | Width and length formulas |
| [`ENBOY_FORMUL_DETAY`](#enboy_formul_detay) | Details of a width and length formula |

## STOK

Item cards

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `STOKKODU` | varchar | 30 | Item code |
| `STOK_ADI` | varchar | 250 | Item name |
| `OZEL_KODU1` | varchar | 20 | Special code 1 |
| `OZEL_KODU2` | varchar | 20 | Special code 2 |
| `OZEL_KODU3` | varchar | 20 | Special code 3 |
| `ARA_GRUBU` | varchar | 35 | Middle group |
| `ALT_GRUBU` | varchar | 35 | Sub group |
| `BIRIMI` | varchar | 15 | Unit |
| `KDV_ORANI` | double precision |  | VAT rate |
| `ALIS_ISKONTO_KULLAN` | smallint |  | Uses purchase discounts? |
| `SATIS_ISKONTO_KULLAN` | smallint |  | Uses sales discounts? |
| `ALIS_ISKONTO_ORANI` | double precision |  | Purchase discount rate |
| `SATIS_ISKONTO_ORANI` | double precision |  | Sales discount rate |
| `KAYIT_TARIHI` | timestamp |  | Creation time |
| `DOVIZ_KULLAN` | smallint |  | Uses foreign currency? |
| `DOVIZ_BIRIMI` | varchar | 4 | Currency |
| `BAKIYE_UYARI` | smallint |  | Balance alert |
| `MIKTAR_MINIMUM` | double precision |  | Minimum quantity |
| `MIKTAR_MAXIMUM` | double precision |  | Maximum quantity |
| `KALITE` | varchar | 10 | Quality |
| `URETICI_FIRMA` | varchar | 30 | Manufacturer |
| `ACIKLAMA1` | varchar | 60 | Description 1 |
| `ACIKLAMA2` | varchar | 60 | Description 2 |
| `ACIKLAMA3` | varchar | 60 | Description 3 |
| `DEPO_ADI` | varchar | 30 | Warehouse name |
| `SIPARIS_EKLE` | smallint |  | Create an order automatically? |
| `SIPARIS_MINIMUM_MIKTAR` | integer |  | Minimum order quantity |
| `SIPARIS_EKLENECEK_MIKTAR` | integer |  | Quantity to add to the order |
| `MUH_ALIS` | varchar | 30 | Purchase ledger account |
| `MUH_SATIS_YI` | varchar | 30 | Domestic sales ledger account |
| `MUH_SATIS_YD` | varchar | 30 | Export sales ledger account |
| `MUH_IADE_YI` | varchar | 30 | Domestic returns ledger account |
| `MUH_IADE_YD` | varchar | 25 | Export returns ledger account |
| `KAYDEDEN` | varchar | 20 | User who created the record |
| `DEGISTIREN` | varchar | 20 | User who last changed the record |
| `DEGISTIRME_TARIHI` | timestamp |  | Last change time |
| `GRUBU` | varchar | 35 | Main group |
| `VADE_GUNU` | smallint |  | Payment term in days |
| `OTV_ORANI` | double precision |  | Excise duty rate |
| `OTV_BIRIMI` | double precision |  | Excise duty per unit |
| `OIV_ORANI` | double precision |  | Communication tax rate |
| `BIRIMLER` | blob |  | Unit details |
| `BARKODU` | varchar | 100 | Barcode |
| `ANA_STOK` | smallint |  | Main item |
| `ANA_STOKKODU` | varchar | 30 | Main item code |
| `RENK` | varchar | 50 | Colour |
| `BEDEN` | varchar | 20 | Size |
| `MARKASI` | varchar | 50 | Brand |
| `MODELI` | varchar | 50 | Model |
| `BIRIMI_2` | varchar | 15 | Second unit |
| `WEBDE_GORUNSUN` | smallint |  | Show on the web site? |
| `AKTIF` | smallint |  | Is active? (1 active, 0 inactive) |
| `SIPARIS_DURUMU` | smallint |  | Order status |
| `PAZARLAMACI_KAR_ORANI` | double precision |  | Salesperson profit rate |
| `STOK_ADI_YD` | varchar | 250 | Item name in a foreign language |
| `BIRIM_AGIRLIK` | double precision |  | Unit weight |
| `STISK1_KULLAN` | smallint |  | Uses sales discount 1? |
| `STISK1_ORANI` | double precision |  | Sales discount rate 1 |
| `STISK2_KULLAN` | smallint |  | Uses sales discount 2? |
| `STISK2_ORANI` | double precision |  | Sales discount rate 2 |
| `STISK3_KULLAN` | smallint |  | Uses sales discount 3? |
| `STISK3_ORANI` | double precision |  | Sales discount rate 3 |
| `ASORTI_KULLAN` | smallint |  | Uses assortments? |
| `ETICARET_ACIKLAMA` | blob |  | E-commerce description |
| `SERINO_KULLAN` | smallint |  | Uses serial numbers? |
| `OZELLIK_TANIMI` | varchar | 30 | Feature definition |
| `KDV_ORANI_ALIS` | double precision |  | Purchase VAT rate |
| `RESIM_YOLU` | varchar | 150 | Path of the picture file |
| `ALISISK1_KULLAN` | smallint |  | Uses purchase discount 1? |
| `ALISISK1_ORANI` | double precision |  | Purchase discount rate 1 |
| `ALISISK2_KULLAN` | smallint |  | Uses purchase discount 2? |
| `ALISISK2_ORANI` | double precision |  | Purchase discount rate 2 |
| `ALISISK3_KULLAN` | smallint |  | Uses purchase discount 3? |
| `ALISISK3_ORANI` | double precision |  | Purchase discount rate 3 |
| `TEVKIFAT_ORANI_1` | double precision |  | VAT withholding rate numerator |
| `TEVKIFAT_ORANI_2` | double precision |  | VAT withholding rate denominator |
| `KDV_85_KULLAN` | smallint |  | Uses the old 8/5 VAT rule? |
| `MUH_MALIYET_HESABI` | varchar | 30 | Cost ledger account |
| `BIRIM_AGIRLIK_BRUT` | double precision |  | Gross unit weight |
| `FORMUL_HACIM` | bigint |  | Formula volume |
| `OFFLINE_DURUM` | smallint |  | Offline synchronisation status |
| `LOT_PARCALANABILIR` | smallint |  | Can the lot be split? |
| `KDV_ORANI_SATIS_TPT` | double precision |  | Wholesale VAT rate |
| `BONUS_ORANI` | double precision |  | Bonus rate |
| `SOURCE_APP` | varchar | 20 | Application that created the record |
| `BARKOD_TIPI` | smallint |  | Barcode type |
| `ACIKLAMA4` | blob |  | Description 4 |
| `OFFLINE_GUID` | varchar | 40 | Offline synchronisation ID |
| `GTIP_NO` | varchar | 12 | Customs tariff code |
| `YERLI_URETIM` | smallint |  | Is it domestic production? |
| `URETIM_YERI` | varchar | 35 | Production place |
| `TEVKIFAT_KODU` | varchar | 4 | VAT withholding code |
| `TEVKIFAT_KODU_ALIS` | varchar | 4 | Purchase VAT withholding code |
| `TEVKIFAT_ORANI_ALIS_1` | double precision |  | VAT withholding rate purchase 1 |
| `TEVKIFAT_ORANI_ALIS_2` | double precision |  | VAT withholding rate purchase 2 |
| `MUH_GIDER_YANSIMA` | varchar | 30 | Expense reflection ledger account |
| `MUH_MAMUL_YANSIMA` | varchar | 30 | Finished goods reflection ledger account |
| `OZEL_MATRAH_KODU` | varchar | 6 | Special tax base code |
| `VARYANT_GRUPKODU` | varchar | 50 | Variant group code |
| `IADE_EDILEMEZ_URUN` | smallint |  | Is non-returnable? |
| `GTIN_NO` | varchar | 30 | GTIN number |
| `ENTRYKDVDEPARTMAN` | integer |  | Cash register VAT department |
| `BASIT_URETIM_BLKODU` | double precision |  | Number of the linked record (`BASIT_URETIM.BLKODU`) |
| `MRP_MAKINE_MINBSL_MIKTARI` | double precision |  | Minimum quantity to start on a machine |
| `PAZARLAMACI_PRIM_TUTARI` | double precision |  | Salesperson bonus amount |
| `OFFLINEBLSTKODU` | bigint |  | Record number in offline work |
| `SERILOT_MALIYET_ESLESTIR` | smallint |  | Option to match cost by serial or lot |
| `PDA_ENTEGRASYON` | varchar | 50 | Handheld terminal integration data |
| `BONUS_BRFYT` | double precision |  | Bonus amount per unit |
| `MUH_SATIS_IND` | varchar | 30 | Ledger code for sales discounts |
| `BLEKOZELLIK_KODU` | bigint |  | Number of the extra attribute record |
| `VARS_ISLEM_MIKTARI` | double precision |  | Default transaction quantity |
| `KDV_ISTISNA_KODU` | varchar | 6 | VAT exemption code |
| `DEPOZITO_BLSTKODU` | bigint |  | Record number of the deposit item |
| `MUH_ILKMADDE_GIDER` | varchar | 30 | Ledger code for raw material expense |
| `TIBBI_CIHAZ_TURU` | varchar | 10 | Medical device type |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BASIT_URETIM_BLKODU` | [`BASIT_URETIM`](12-uretim.md#basit_uretim) | matches BLKODU * |

## STOK_BARKOD

Additional barcodes of an item

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `BLSTKODU` | bigint |  | Number of the linked record (`STOK.BLKODU`) |
| `BARKODU` | varchar | 100 | Barcode |
| `BIRIMI` | varchar | 15 | Unit |
| `MIKTAR_FATURA` | double precision |  | Invoice quantity |
| `OFFLINE_GUID` | varchar | 40 | Offline synchronisation ID |
| `VARYANT_KODU` | varchar | 50 | Variant code |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLSTKODU` | [`STOK`](#stok) | matches BLKODU |

## STOK_BIRIMLERI

Additional units of an item and their conversion factors

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `BIRIMI` | varchar | 15 | Unit |
| `HASSASIYET` | smallint |  | Number of decimal places |
| `INT_BIRIM_KODU` | varchar | 15 | International unit code |

## STOK_TEDARIKCI

Suppliers of an item

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `BLMASKODU` | bigint |  | Number of the parent record |
| `BLCRKODU` | bigint |  | Number of the linked record (`CARI.BLKODU`) |
| `AKTIF` | smallint |  | Is active? (1 active, 0 inactive) |
| `STOKKODU` | varchar | 30 | Item code |
| `TEDARIK_SURESI` | double precision |  | Lead time |
| `SON_TEDARIK_TARIHI` | timestamp |  | Last supply date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLMASKODU` | [`STOK`](#stok) | matches BLKODU * |
| `BLCRKODU` | [`CARI`](04-cari.md#cari) | matches BLKODU |

## STOK_ALTERNATIF

Alternative items

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `BLSTKODU` | bigint |  | Number of the linked record (`STOK.BLKODU`) |
| `ONCELIK` | smallint |  | Priority |
| `GRUP_ID` | bigint |  | Group number |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLSTKODU` | [`STOK`](#stok) | matches BLKODU |

## STOK_ALT_URUNLER

Sub-products of an item

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `BLSTKODU` | bigint |  | Number of the linked record (`STOK.BLKODU`) |
| `MIKTARI` | double precision |  | Quantity |
| `BARKODU` | varchar | 100 | Barcode |
| `STOK_ADI` | varchar | 250 | Item name |
| `ACIKLAMA` | varchar | 200 | Description |
| `STOKKODU` | varchar | 30 | Item code |
| `BLSTKODU2` | bigint |  | Number of the linked record (`STOK.BLKODU`) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLSTKODU` | [`STOK`](#stok) | matches BLKODU |
| `BLSTKODU2` | [`STOK`](#stok) | matches BLKODU * |

## STOK_UYUMLU_MARKALAR

Brands and models an item is compatible with

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `BLSTKODU` | bigint |  | Number of the linked record (`STOK.BLKODU`) |
| `MARKASI` | varchar | 50 | Brand |
| `MODELI` | varchar | 50 | Model |
| `YIL_1` | smallint |  | Year 1 |
| `YIL_2` | smallint |  | Year 2 |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLSTKODU` | [`STOK`](#stok) | matches BLKODU |

## STOK_KATEGORI

Item categories

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `BLSTKODU` | bigint |  | Number of the linked record (`STOK.BLKODU`) |
| `KATEGORI` | varchar | 35 | Category |
| `ARA_KATEGORI` | varchar | 35 | Sub category |
| `ALT_KATEGORI` | varchar | 35 | Lower category |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLSTKODU` | [`STOK`](#stok) | matches BLKODU |

## STOK_EK_DETAY

Extra details of an item card

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `SEVIYE` | smallint |  | Level |
| `TANIMI` | varchar | 50 | Definition |
| `ACIKLAMA` | varchar | 200 | Description |
| `STOK_TIPI` | smallint |  | Item type |
| `VARSAYILAN` | smallint |  | Is the default? |
| `FARK_TUTARI` | double precision |  | Difference amount |
| `HESAP` | varchar | 4 | Account |
| `STOK_FIYAT_NO` | varchar | 4 | Item price number |
| `BLPARENTKODU` | bigint |  | Number of the parent record |
| `VARS_BLSTKODU` | bigint |  | Number of the linked record (`STOK.BLKODU`) |
| `STOK_FILTRE` | blob |  | Stock filter |
| `BLFIRST_PARENTKODU` | bigint |  | Number of the topmost record |
| `VARS_STOKKODU` | varchar | 30 | Default stock code |
| `ZORUNLU_TANIM` | smallint |  | Mandatory definition option |
| `MRP_MIKTAR_GUNCELLENSIN` | smallint |  | Option to update the quantity in production |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `VARS_BLSTKODU` | [`STOK`](#stok) | matches BLKODU * |

## STOK_OZELLIK_TANIM

Item feature definitions

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `TANIMI` | varchar | 30 | Definition |
| `ACIKLAMA` | varchar | 100 | Description |

## STOK_OZELLIK_TANIM_DT

Values of an item feature definition

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `BLMASKODU` | bigint |  | Number of the parent record |
| `OZELLIK` | varchar | 50 | Feature |
| `SIRA_NO` | smallint |  | Line number |
| `ACIKLAMA` | varchar | 100 | Description |
| `OZELLIK_DEGERLERI` | blob |  | Values of the attribute |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLMASKODU` | [`STOK_OZELLIK_TANIM`](#stok_ozellik_tanim) | matches BLKODU * |

## STOK_KAREKOD_TANIM

QR code reading definitions

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `KODU` | varchar | 2 | Code |
| `ALAN_ADI` | varchar | 40 | Field name |
| `GRUPKODU` | integer |  | Group code |
| `KOD_FORMATI` | varchar | 40 | Code format |
| `KARAKTER_SAYISI` | integer |  | Number of characters |

## STOK_ETICVARYANT

E-commerce variants of an item

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `BLSTKODU` | bigint |  | Number of the linked record (`STOK.BLKODU`) |
| `ETICARET_ACIKLAMA` | blob |  | E-commerce description |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLSTKODU` | [`STOK`](#stok) | matches BLKODU |

## STOK_PAKET

Package (set) item definitions

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `PAKET_KODU` | varchar | 20 | Package code |
| `PAKET_ADI` | varchar | 250 | Package name |
| `KAYDEDEN` | varchar | 20 | User who created the record |
| `DEGISTIREN` | varchar | 20 | User who last changed the record |
| `DEGISTIRME_TARIHI` | timestamp |  | Last change time |
| `BARKODU` | varchar | 100 | Barcode |
| `MODUL_KODU` | varchar | 4 | Module code |
| `OZEL_KODU` | varchar | 20 | Special code |
| `KAYIT_TARIHI` | timestamp |  | Creation time |
| `BLSTKODU` | bigint |  | Number of the linked record (`STOK.BLKODU`) |
| `FIYAT_TIPI` | smallint |  | Price type |
| `PARA_BIRIMI` | varchar | 4 | Currency |
| `FIYATI` | double precision |  | Price |
| `BARKOD_TIPI` | smallint |  | Barcode type |
| `OZEL_KODU_2` | varchar | 20 | Special code 2 |
| `OZEL_KODU_3` | varchar | 20 | Special code 3 |
| `WEBDE_GORUNSUN` | smallint |  | Show on the web site? |
| `AKTIF` | smallint |  | Is active? (1 active, 0 inactive) |
| `GRUBU` | varchar | 35 | Main group |
| `ARA_GRUBU` | varchar | 35 | Middle group |
| `ALT_GRUBU` | varchar | 35 | Sub group |
| `ASORTI` | smallint |  | Assortment option |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLSTKODU` | [`STOK`](#stok) | matches BLKODU |

## STOK_PAKET_DT

Items inside a package

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `BLMASKODU` | bigint |  | Number of the parent record |
| `STOKKODU` | varchar | 30 | Item code |
| `STOK_ADI` | varchar | 250 | Item name |
| `MIKTARI` | double precision |  | Quantity |
| `FIYATI` | double precision |  | Price |
| `BLSTKODU` | bigint |  | Number of the linked record (`STOK.BLKODU`) |
| `DOVIZ_FIYATI` | double precision |  | Price in foreign currency |
| `DOVIZ_BIRIMI` | varchar | 4 | Currency |
| `SIRA_NO` | smallint |  | Line number |
| `FIYAT_SECIMI` | smallint |  | Price selection |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLMASKODU` | [`STOK_PAKET`](#stok_paket) | matches BLKODU * |
| `BLSTKODU` | [`STOK`](#stok) | matches BLKODU |

## STOK_PAKET_DT_SRV

Service lines of a package

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `BLMASKODU` | bigint |  | Number of the parent record |
| `ISLEM_KODU` | varchar | 30 | Transaction code |
| `ISLEM_ADI` | varchar | 150 | Transaction name |
| `UCRETI` | double precision |  | Fee |
| `SIRA_NO` | smallint |  | Line number |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLMASKODU` | [`STOK_PAKET_DT`](#stok_paket_dt) | matches BLKODU * |

## STOK_GMUHASEBE

General ledger account links of an item

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `BLSTKODU` | bigint |  | Number of the linked record (`STOK.BLKODU`) |
| `SUBE_KODU` | varchar | 30 | Branch code |
| `DEPO_ADI` | varchar | 30 | Warehouse name |
| `ALIS_KODU` | varchar | 30 | Purchase code |
| `MALIYET_HESABI` | varchar | 30 | Cost account |
| `YI_SATIS_KODU` | varchar | 30 | Domestic sales account code |
| `YD_SATIS_KODU` | varchar | 30 | Export sales account code |
| `YI_IADE_KODU` | varchar | 30 | Domestic returns account code |
| `YD_IADE_KODU` | varchar | 30 | Export returns account code |
| `SATIS_IND_KODU` | varchar | 30 | Sales discount account code |
| `MM_ILKMADDE_GIDER` | varchar | 30 | Cost accounting raw material expense account |
| `MM_GIDER_YANSIMA` | varchar | 30 | Cost accounting expense reflection account |
| `MM_MAMUL_YANSIMA` | varchar | 30 | Cost accounting finished goods reflection account |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLSTKODU` | [`STOK`](#stok) | matches BLKODU |

## VARYANT

Variant definitions (colour, size and so on)

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `BLMASKODU` | bigint |  | Number of the parent record |
| `KOD` | varchar | 10 | Code |
| `ACIKLAMA` | varchar | 200 | Description |
| `AKTIF` | smallint |  | Is active? (1 active, 0 inactive) |
| `WEB_AKTIF` | smallint |  | Is active on the web site? |
| `OFFLINE_DURUM` | smallint |  | Offline synchronisation status |
| `OFFLINE_GUID` | varchar | 40 | Offline synchronisation ID |
| `BAGLANTI` | blob |  | Link data |

## VARYANT_GRP

Variant groups

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `BLMASKODU` | bigint |  | Number of the parent record |
| `KOD` | varchar | 10 | Code |
| `ACIKLAMA` | varchar | 200 | Description |
| `AKTIF` | smallint |  | Is active? (1 active, 0 inactive) |
| `WEB_AKTIF` | smallint |  | Is active on the web site? |
| `OFFLINE_DURUM` | smallint |  | Offline synchronisation status |
| `OFFLINE_GUID` | varchar | 40 | Offline synchronisation ID |
| `SIRA_NO` | integer |  | Line number |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLMASKODU` | [`VARYANT`](#varyant) | matches BLKODU * |

## GRUP

Main groups (items, accounts and other modules)

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `GRUP_ADI` | varchar | 35 | Group name |
| `ACIKLAMA` | varchar | 50 | Description |
| `MODUL` | varchar | 10 | Module |
| `WEBDE_GORUNSUN` | smallint |  | Show on the web site? |
| `SUBE_KODU` | varchar | 30 | Branch code |
| `OFFLINE_ID` | varchar | 32 | Offline synchronisation ID |
| `SIRA_NO` | smallint |  | Line number |
| `GRUP_KODU` | bigint |  | Group code |
| `OFFLINE_DURUM` | smallint |  | Offline synchronisation status |
| `OFFLINE_GUID` | varchar | 200 | Offline synchronisation ID |
| `KATALOGDA_GORUNSUN` | smallint |  | Show in the catalogue? |

## GRUP_ARA

Middle groups

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `GRUP_ADI` | varchar | 35 | Group name |
| `ACIKLAMA` | varchar | 50 | Description |
| `MODUL` | varchar | 10 | Module |
| `UST_GRUP_ADI` | varchar | 35 | Upper group name |
| `WEBDE_GORUNSUN` | smallint |  | Show on the web site? |
| `SIRA_NO` | smallint |  | Line number |
| `SUBE_KODU` | varchar | 30 | Branch code |
| `OFFLINE_DURUM` | smallint |  | Offline synchronisation status |
| `OFFLINE_GUID` | varchar | 200 | Offline synchronisation ID |

## GRUP_ALT

Sub groups

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `GRUP_ADI` | varchar | 35 | Group name |
| `ACIKLAMA` | varchar | 50 | Description |
| `MODUL` | varchar | 10 | Module |
| `UST_GRUP_ADI` | varchar | 35 | Upper group name |
| `UST_GRUP_ADI2` | varchar | 35 | Upper group name 2 |
| `WEBDE_GORUNSUN` | smallint |  | Show on the web site? |
| `SIRA_NO` | smallint |  | Line number |
| `SUBE_KODU` | varchar | 30 | Branch code |
| `OFFLINE_DURUM` | smallint |  | Offline synchronisation status |
| `OFFLINE_GUID` | varchar | 200 | Offline synchronisation ID |

## MARKA

Brands

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `MARKASI` | varchar | 50 | Brand |

## MODEL

Models

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `MODELI` | varchar | 50 | Model |
| `MARKASI` | varchar | 50 | Brand |

## RENK_TANIM

Colours

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `SIRA_NO` | integer |  | Line number |
| `RENK` | varchar | 50 | Colour |

## BEDEN_TANIM

Sizes

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `GRUBU` | varchar | 20 | Main group |
| `BEDEN` | varchar | 20 | Size |
| `SIRA_NO` | integer |  | Line number |

## BARKOD_TIPI

Barcode types

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `TIPI` | varchar | 2 | Type |
| `HASSASIYET` | smallint |  | Number of decimal places |
| `SERILOT_BSL` | smallint |  | Serial or lot prefix |
| `SERILOT_UZUNLUK` | smallint |  | Length of the serial or lot number |
| `STKODU_UZNLUGU` | integer |  | Length of the stock code |
| `GRAMAJ_UZNLUGU` | integer |  | Length of the weight part |

## HIZMET

Service cards

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `OZEL_KODU` | varchar | 20 | Special code |
| `KPB_FIYATI` | double precision |  | Price (local currency) |
| `DOVIZ_FIYATI` | double precision |  | Price in foreign currency |
| `DOVIZ_BIRIMI` | varchar | 6 | Currency |
| `ACIKLAMA` | varchar | 100 | Description |
| `MUH_KODU` | varchar | 30 | Ledger account code |
| `KDV_ORANI` | double precision |  | VAT rate |
| `BIRIMI` | varchar | 15 | Unit |
| `GRUBU` | varchar | 35 | Main group |
| `ARA_GRUBU` | varchar | 35 | Middle group |
| `ALT_GRUBU` | varchar | 35 | Sub group |
| `OIV_ORANI` | double precision |  | Communication tax rate |
| `BONUS_ORANI` | double precision |  | Bonus rate |
| `AKTIF` | smallint |  | Is active? (1 active, 0 inactive) |
| `ITHALAT_DAGITIM_SEKLI` | smallint |  | Import allocation method |
| `ADI` | varchar | 250 | Name |
| `MUH_KODU2` | varchar | 30 | Ledger account code 2 |
| `MUH_KODU2_ORANI` | double precision |  | Ledger account code 2 rate |
| `KDV_DEPARTMANI` | smallint |  | Cash register VAT department |
| `BONUS_BRFYT` | double precision |  | Bonus amount per unit |
| `ADI_YD` | varchar | 250 | Name in a foreign language |
| `ITHALAT_TUMUNE_DAGIT` | smallint |  | Option to spread over all products in an import |
| `ITHALAT_BLFORMULKODU` | bigint |  | Number of the linked record (`ENBOY_FORMUL_TANIM.BLKODU`) |
| `MUH_KODU2_KDVUYGULA` | smallint |  | Option to apply VAT to the second ledger code |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ITHALAT_BLFORMULKODU` | [`ENBOY_FORMUL_TANIM`](#enboy_formul_tanim) | matches BLKODU * |

## ENBOY_FORMUL_TANIM

Width and length formulas

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `ADI` | varchar | 30 | Name |
| `ACIKLAMA` | varchar | 100 | Description |
| `DURUMU` | smallint |  | Status |
| `FORMUL` | varchar | 500 | Formula |

## ENBOY_FORMUL_DETAY

Details of a width and length formula

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `BLMASKODU` | bigint |  | Number of the parent record |
| `TANIMI` | varchar | 30 | Definition |
| `SABIT_DEGER` | double precision |  | Fixed value |
| `DEGISKEN_ADI` | varchar | 30 | Variable name |
