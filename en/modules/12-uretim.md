# Production (MRP)

[← Home](../README.md) · [Türkçe](../../moduller/12-uretim.md) · 41 tables

| Table | Description |
|---|---|
| [`BASIT_URETIM`](#basit_uretim) | Simple production slips |
| [`BASIT_URETIMHR`](#basit_uretimhr) | Lines of a simple production slip |
| [`BASIT_URETIM_PRC`](#basit_uretim_prc) | Splitting slips in simple production |
| [`BASIT_URETIM_PRC_KAYNAK`](#basit_uretim_prc_kaynak) | Source items that are split |
| [`BASIT_URETIM_PRC_HEDEF`](#basit_uretim_prc_hedef) | Items produced by splitting |
| [`MRP_EMIRLERI`](#mrp_emirleri) | Production orders |
| [`MRP_EMIRLERI_DETAY`](#mrp_emirleri_detay) | Lines of a production order |
| [`MRP_EMIRLERI_DETAY_ESLESTIRME`](#mrp_emirleri_detay_eslestirme) | Line matching of a production order |
| [`MRP_EMIRLERI_SIPARIS_DETAY`](#mrp_emirleri_siparis_detay) | Sales order links of a production order |
| [`MRP_EMIRLERI_OPERASYON`](#mrp_emirleri_operasyon) | Operations of a production order |
| [`MRP_EMIRLERI_MAKINE`](#mrp_emirleri_makine) | Machines used in a production order |
| [`MRP_EMIRLERI_IS_EMRI`](#mrp_emirleri_is_emri) | Work orders |
| [`MRP_EMIRLERI_IS_EMRI_DETAY`](#mrp_emirleri_is_emri_detay) | Lines of a work order |
| [`MRP_EMIRLERI_EKMALIYET`](#mrp_emirleri_ekmaliyet) | Additional costs of a production order |
| [`MRP_EMIRLERI_FASON`](#mrp_emirleri_fason) | Subcontracting records |
| [`MRP_EMIRLERI_FASON_GIDEN`](#mrp_emirleri_fason_giden) | Items sent to a subcontractor |
| [`MRP_EMIRLERI_FASON_GELEN`](#mrp_emirleri_fason_gelen) | Items received from a subcontractor |
| [`MRP_EMIRLERI_FASON_STOK`](#mrp_emirleri_fason_stok) | Items held by a subcontractor |
| [`MRP_EMIRLERI_GANTT`](#mrp_emirleri_gantt) | Production plan (Gantt) |
| [`MRP_EMIRLERI_GANTT_DETAY`](#mrp_emirleri_gantt_detay) | Lines of a production plan |
| [`MRP_EMIRLERI_GANTT_KZAMAN`](#mrp_emirleri_gantt_kzaman) | Lost time in a production plan |
| [`MRP_EMIRLERI_HURDA`](#mrp_emirleri_hurda) | Expected scrap of a production order |
| [`MRP_EMIRLERI_HURDA_SONUC`](#mrp_emirleri_hurda_sonuc) | Actual scrap of a production order |
| [`MRP_EMIRLERI_KALITE`](#mrp_emirleri_kalite) | Quality checks of a production order |
| [`MRP_EMIRLERI_KALITE_SONUCLAR`](#mrp_emirleri_kalite_sonuclar) | Quality check results |
| [`MRP_EMIRLERI_VERSIYON`](#mrp_emirleri_versiyon) | Production order versions |
| [`MRP_HAMMADDE_GIRIS`](#mrp_hammadde_giris) | Raw material input to production |
| [`MRP_IS_MERKEZI`](#mrp_is_merkezi) | Work centres |
| [`MRP_MAKINE`](#mrp_makine) | Machines |
| [`MRP_MAKINE_PERSONEL`](#mrp_makine_personel) | Staff working on a machine |
| [`MRP_MAKINE_STOK`](#mrp_makine_stok) | Items produced on a machine |
| [`MRP_MAKINE_BAKIM_TANIM`](#mrp_makine_bakim_tanim) | Machine maintenance definitions |
| [`MRP_MAKINE_BAKIM_HRK`](#mrp_makine_bakim_hrk) | Machine maintenance records |
| [`MRP_OPERASYON`](#mrp_operasyon) | Operations |
| [`MRP_DURUS_TANIMLARI`](#mrp_durus_tanimlari) | Downtime reason definitions |
| [`MRP_KAYIP_ZAMAN`](#mrp_kayip_zaman) | Lost time records |
| [`MRP_MESAI_TAKVIMI`](#mrp_mesai_takvimi) | Working calendar |
| [`MRP_MOLA`](#mrp_mola) | Breaks |
| [`STOK_MRP_KK`](#stok_mrp_kk) | Production quality check definitions of an item |
| [`URETIM_SERILOT`](#uretim_serilot) | Serial and lot numbers of production |
| [`MRP_EMIRLERI_MALIYET_TEMP`](#mrp_emirleri_maliyet_temp) | Temporary calculation lines for production order cost |

## BASIT_URETIM

Simple production slips

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `BLSTKODU` | bigint |  | Number of the linked record (`STOK.BLKODU`) |
| `RECETE_TIPI` | smallint |  | Recipe type |
| `URETIM_KODU` | varchar | 30 | Production number |
| `URETIM_TANIMI` | varchar | 100 | Production definition |
| `MIKTARI` | double precision |  | Quantity |
| `HESAP` | varchar | 4 | Account |
| `KAYIT_TARIHI` | timestamp |  | Creation time |
| `ACIKLAMA` | varchar | 200 | Description |
| `OZEL_KODU` | varchar | 20 | Special code |
| `DEPO_ADI` | varchar | 30 | Warehouse name |
| `DIGER_MALIYETLER` | double precision |  | Other costs |
| `GM_ENTEGRASYON` | smallint |  | General ledger transfer information |
| `SUBE_KODU` | varchar | 30 | Branch code |
| `DOVIZ_KURU` | double precision |  | Exchange rate |
| `DURUMU` | smallint |  | Status |
| `STOK_BLOKE` | smallint |  | Block the stock? |
| `KAYDEDEN` | varchar | 20 | User who created the record |
| `DEGISTIREN` | varchar | 20 | User who last changed the record |
| `DEGISTIRME_TARIHI` | timestamp |  | Last change time |
| `SIPARIS_NO` | varchar | 30 | Order number |
| `DIGMLY_HESAP_KODU` | varchar | 30 | Account code for other costs |
| `S_URETIM_MIKTARI` | double precision |  | Production quantity in the result |
| `S_FIRE_MIKTARI` | double precision |  | Waste quantity in the result |
| `S_BRM_MAMUL_MALIYETI` | double precision |  | Unit product cost in the result |
| `S_BRM_MAMUL_FIRE_MLY` | double precision |  | Unit waste cost in the result |
| `S_BRM_DIGER_MALIYETLER` | double precision |  | Unit other costs in the result |
| `S_BRM_ARA_MALIYET` | double precision |  | Unit subtotal cost in the result |
| `S_BRM_TOPLAM_MALIYET` | double precision |  | Unit total cost in the result |
| `S_TPL_MAMUL_MALIYETI` | double precision |  | Total product cost in the result |
| `S_TPL_MAMUL_FIRE_MLY` | double precision |  | Total product waste cost in the result |
| `S_TPL_DIGER_MALIYETLER` | double precision |  | Total other costs in the result |
| `S_TPL_FIRE_MALIYETI` | double precision |  | Total waste cost in the result |
| `S_TPL_TOPLAM_MALIYET` | double precision |  | Grand total cost in the result |
| `S_FIRE_ORANI` | double precision |  | Waste rate in the result |
| `S_NET_URETILEN` | double precision |  | Net quantity produced in the result |
| `S_BRM_URETIM_FIREMLYT` | double precision |  | Unit production waste cost in the result |
| `S_URETIM_TARIHI` | timestamp |  | Production date in the result |
| `S_URETIM_ACIKLAMA` | varchar | 100 | Production note in the result |
| `SUBE_ORTAK` | smallint |  | Option to share between branches |
| `BLRECETEKODU` | bigint |  | Number of the recipe record |
| `ENTEGRASYON_YAPILDI` | smallint |  | Whether the integration was done |
| `BLSPHRKODU` | bigint |  | Number of the linked record (`SIPARISHR.BLKODU`) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLSTKODU` | [`STOK`](01-stok-kart.md#stok) | matches BLKODU |
| `BLSPHRKODU` | [`SIPARISHR`](09-siparis.md#siparishr) | matches BLKODU * |

## BASIT_URETIMHR

Lines of a simple production slip

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `BLMASKODU` | bigint |  | Number of the parent record |
| `BLSTKODU` | bigint |  | Number of the linked record (`STOK.BLKODU`) |
| `STOKKODU` | varchar | 30 | Item code |
| `STOK_ADI` | varchar | 250 | Item name |
| `MIKTARI` | double precision |  | Quantity |
| `FIRE_MIKTARI` | double precision |  | Waste quantity |
| `TOPLAM_MIKTAR` | double precision |  | Total quantity |
| `MALIYET_TIPI` | smallint |  | Cost type |
| `DEPO_ADI` | varchar | 30 | Warehouse name |
| `FIYATI` | double precision |  | Price |
| `MUH_KODU_GENEL` | varchar | 30 | Ledger account code |
| `BIRIMI` | varchar | 15 | Unit |
| `BIRIMI_2` | varchar | 15 | Second unit |
| `BIRIM_CARPANI` | double precision |  | Unit conversion factor |
| `BIRIMLER` | blob |  | Unit details |
| `SERINO_KULLAN` | smallint |  | Uses serial numbers? |
| `HESAP` | varchar | 6 | Account |
| `DOVIZ_KURU` | double precision |  | Exchange rate |
| `KPB_FIYATI` | double precision |  | Price (local currency) |
| `BLHZMKODU` | bigint |  | Number of the linked record (`HIZMET.BLKODU`) |
| `EK_MALIYET` | smallint |  | Additional cost |
| `SIRA_NO` | smallint |  | Line number |
| `SERILOT_MALIYET_ESLESTIR` | smallint |  | Option to match cost by serial or lot |
| `KPB_KARSILIGI` | double precision |  | Equivalent in the main currency |
| `SABIT_MIKTARMI` | smallint |  | Fixed quantity option |
| `SABIT_FIREMI` | smallint |  | Fixed waste option |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLMASKODU` | [`BASIT_URETIM`](#basit_uretim) | matches BLKODU * |
| `BLSTKODU` | [`STOK`](01-stok-kart.md#stok) | matches BLKODU |
| `BLHZMKODU` | [`HIZMET`](01-stok-kart.md#hizmet) | matches BLKODU |

## BASIT_URETIM_PRC

Splitting slips in simple production

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `RECETE_TIPI` | smallint |  | Recipe type |
| `URETIM_KODU` | varchar | 30 | Production number |
| `URETIM_ADI` | varchar | 100 | Production name |
| `HESAP` | varchar | 4 | Account |
| `KAYIT_TARIHI` | timestamp |  | Creation time |
| `ACIKLAMA` | varchar | 200 | Description |
| `OZEL_KODU` | varchar | 20 | Special code |
| `SUBE_KODU` | varchar | 30 | Branch code |
| `URETIM_TARIHI` | timestamp |  | Production date |
| `URETIM_MIKTARI` | double precision |  | Production quantity |
| `URETIM_ACIKLAMA` | varchar | 100 | Production description |
| `URETIM_TOPLAM_MALIYET` | double precision |  | Total production cost |
| `GM_ENTEGRASYON` | smallint |  | General ledger transfer information |
| `KAYDEDEN` | varchar | 20 | User who created the record |
| `DEGISTIREN` | varchar | 20 | User who last changed the record |
| `DEGISTIRME_TARIHI` | timestamp |  | Last change time |
| `DIGER_MALIYETLER` | double precision |  | Other costs |
| `BLRECETEKODU` | bigint |  | Number of the recipe record |

## BASIT_URETIM_PRC_KAYNAK

Source items that are split

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `BLMASKODU` | bigint |  | Number of the parent record |
| `BLSTKODU` | bigint |  | Number of the linked record (`STOK.BLKODU`) |
| `STOKKODU` | varchar | 30 | Item code |
| `STOK_ADI` | varchar | 250 | Item name |
| `BIRIMLER` | blob |  | Unit details |
| `BIRIMI` | varchar | 15 | Unit |
| `BIRIMI_2` | varchar | 15 | Second unit |
| `BIRIM_CARPANI` | double precision |  | Unit conversion factor |
| `MIKTARI` | double precision |  | Quantity |
| `MALIYET_TIPI` | smallint |  | Cost type |
| `FIYATI` | double precision |  | Price |
| `FIYATI_2` | double precision |  | Price 2 |
| `MALIYETI` | double precision |  | Cost |
| `DEPO_ADI` | varchar | 30 | Warehouse name |
| `SERINO_KULLAN` | smallint |  | Uses serial numbers? |
| `EK_MALIYET` | smallint |  | Additional cost |
| `GEREKLI_MIKTAR` | double precision |  | Required quantity |
| `SERILOT_MALIYET_ESLESTIR` | smallint |  | Option to match cost by serial or lot |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLMASKODU` | [`BASIT_URETIM_PRC`](#basit_uretim_prc) | matches BLKODU * |
| `BLSTKODU` | [`STOK`](01-stok-kart.md#stok) | matches BLKODU |

## BASIT_URETIM_PRC_HEDEF

Items produced by splitting

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `BLMASKODU` | bigint |  | Number of the parent record |
| `BLSTKODU` | bigint |  | Number of the linked record (`STOK.BLKODU`) |
| `STOKKODU` | varchar | 30 | Item code |
| `STOK_ADI` | varchar | 250 | Item name |
| `BIRIMLER` | blob |  | Unit details |
| `BIRIMI` | varchar | 15 | Unit |
| `BIRIMI_2` | varchar | 15 | Second unit |
| `BIRIM_CARPANI` | double precision |  | Unit conversion factor |
| `MIKTARI` | double precision |  | Quantity |
| `MALIYET_YUZDESI` | double precision |  | Cost percentage |
| `MALIYET_TUTARI` | double precision |  | Cost amount |
| `MALIYET_FIYATI` | double precision |  | Cost price |
| `DEPO_ADI` | varchar | 30 | Warehouse name |
| `URETILEN_MIKTAR` | double precision |  | Produced quantity |
| `SERINO_KULLAN` | smallint |  | Uses serial numbers? |
| `MALIYET_FIYATI_TEMEL` | double precision |  | Base cost price |
| `SERILOT_MALIYET_ESLESTIR` | smallint |  | Option to match cost by serial or lot |
| `PLANLAMA_MIKTARI` | double precision |  | Planned quantity |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLMASKODU` | [`BASIT_URETIM_PRC`](#basit_uretim_prc) | matches BLKODU * |
| `BLSTKODU` | [`STOK`](01-stok-kart.md#stok) | matches BLKODU |

## MRP_EMIRLERI

Production orders

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `BLCRKODU` | bigint |  | Number of the linked record (`CARI.BLKODU`) |
| `BLSPKODU` | bigint |  | Number of the linked record (`SIPARIS.BLKODU`) |
| `URETIM_MIKTARI` | double precision |  | Production quantity |
| `BITIS_TARIHI` | timestamp |  | End date |
| `BASLAMA_TARIHI` | timestamp |  | Start date |
| `TESLIM_TARIHI` | timestamp |  | Delivery date |
| `RESMI_TATIL` | varchar | 30 | Public holiday definition |
| `ISEMRI_ZAMAN` | smallint |  | Time choice on work orders |
| `ISEMRI_TOLERANS` | smallint |  | Work order tolerance |
| `URETIM_ADI` | varchar | 50 | Production name |
| `OZEL_KODU` | varchar | 20 | Special code |
| `ACIKLAMA` | varchar | 250 | Description |
| `DURUMU` | smallint |  | Status |
| `URETIM_TIPI` | smallint |  | Production type |
| `BLSTKODU` | bigint |  | Number of the linked record (`STOK.BLKODU`) |
| `URETIM_KODU` | varchar | 30 | Production number |
| `KAYIT_TARIHI` | timestamp |  | Creation time |
| `KAYDEDEN` | varchar | 20 | User who created the record |
| `DEGISTIRME_TARIHI` | timestamp |  | Last change time |
| `DEGISTIREN` | varchar | 20 | User who last changed the record |
| `GANTT_ZAMAN_TIPI` | smallint |  | Time type on the Gantt chart |
| `GANTT_LEVEL_WIDTH` | smallint |  | Level width on the Gantt chart |
| `GANTT_LEVEL_STEP` | smallint |  | Level step on the Gantt chart |
| `GANTT_IS_EMRI` | smallint |  | Work order option on the Gantt chart |
| `ISEMRI_ARALIK` | smallint |  | Interval between work orders |
| `GANTT_YENILE` | smallint |  | Option to refresh the Gantt chart |
| `MALIYET_HESAPLANDI` | smallint |  | Whether the cost was calculated |
| `SONUC_MALIYETI_HESAPLANDI` | smallint |  | Whether the actual cost was calculated |
| `AGAC_OPERASYON` | smallint |  | Operation option in the product tree |
| `STOK_ENTEGRASYONU` | smallint |  | Stock integration status |
| `GANTT_TEDARIKCI` | smallint |  | Supplier option on the Gantt chart |
| `GANTT_MOLAYI_GOSTER` | smallint |  | Option to show breaks on the Gantt chart |
| `ISEMRI_OPERASYON_BAZINDA` | smallint |  | Option to open work orders per operation |
| `URETIM_ONCELIGI` | double precision |  | Production priority |
| `STOK_ENT_TARIHI` | timestamp |  | Stock integration date |
| `MLYHES_TARIHI_PLAN` | timestamp |  | Date the planned cost was calculated |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLCRKODU` | [`CARI`](04-cari.md#cari) | matches BLKODU |
| `BLSPKODU` | [`SIPARIS`](09-siparis.md#siparis) | matches BLKODU |
| `BLSTKODU` | [`STOK`](01-stok-kart.md#stok) | matches BLKODU |

## MRP_EMIRLERI_DETAY

Lines of a production order

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `BLMASKODU` | bigint |  | Number of the parent record |
| `MIKTARI_MAMUL` | double precision |  | Finished product quantity |
| `MIKTARI_TOPLAM` | double precision |  | Total quantity |
| `FIRE_ORANI` | double precision |  | Waste rate |
| `FIRE_MIKTARI` | double precision |  | Waste quantity |
| `MIKTARI_TOLERANS` | double precision |  | Tolerance quantity |
| `MIKTARI_STOK` | double precision |  | Item quantity |
| `MIKTARI_URETIM` | double precision |  | Production quantity |
| `FIRE_URETIM` | double precision |  | Production waste |
| `SIRALAMA` | smallint |  | Sort order |
| `BLSTKODU` | bigint |  | Number of the linked record (`STOK.BLKODU`) |
| `STOK_ADI` | varchar | 250 | Item name |
| `MALIYET_TIPI` | smallint |  | Cost type |
| `STOK_TIPI` | smallint |  | Item type |
| `YARIMAMUL_MALIYETI` | double precision |  | Semi-finished product cost |
| `ELEKTRIK_MALIYETI` | double precision |  | Electricity cost |
| `PERSONEL_MALIYETI` | double precision |  | Staff cost |
| `DIGER_MALIYETLER` | double precision |  | Other costs |
| `TOPLAM_MALIYET` | double precision |  | Total cost |
| `FIRE_MALIYETI` | double precision |  | Waste cost |
| `BIRIM_FIYATI` | double precision |  | Unit price |
| `ORTALAMA_MALIYET` | double precision |  | Average cost |
| `BIRIMI` | varchar | 15 | Unit |
| `BIRIM_KATSAYI` | double precision |  | Unit factor |
| `STOKKODU` | varchar | 30 | Item code |
| `DEPO_ADI` | varchar | 30 | Warehouse name |
| `SERINO_KULLAN` | smallint |  | Uses serial numbers? |
| `MALIYET_HESAP` | varchar | 6 | Cost account |
| `SEVIYE` | smallint |  | Level |
| `GENEL_BLOB` | blob |  | Extra data (binary) |
| `BLPARENTKODU` | bigint |  | Number of the parent record |
| `MIKTARI_YM` | double precision |  | Semi-finished quantity |
| `FIRE_ALTURUN` | double precision |  | Waste on the sub-product |
| `MIKTARI_URETILEBILIR` | double precision |  | Quantity that can be produced |
| `YARIMAMUL_MALIYETI_SNC` | double precision |  | Actual semi-finished cost |
| `ELEKTRIK_MALIYETI_SNC` | double precision |  | Actual electricity cost |
| `PERSONEL_MALIYETI_SNC` | double precision |  | Actual labour cost |
| `DIGER_MALIYETLER_SNC` | double precision |  | Actual other costs |
| `TOPLAM_MALIYET_SNC` | double precision |  | Actual total cost |
| `FIRE_MALIYETI_SNC` | double precision |  | Actual waste cost |
| `ORTALAMA_MALIYET_SNC` | double precision |  | Actual average cost |
| `BLFASONKODU` | bigint |  | Number of the linked record (`MRP_EMIRLERI_FASON.BLKODU`) |
| `MALIYET_GERIDONUSUM_SNC` | double precision |  | Actual recycling cost |
| `SIRALAMA_TEMP` | smallint |  | Temporary sort order |
| `MIKTARI_STOK_KULLAN` | double precision |  | Quantity to use from stock |
| `MALIYET_GERIDONUSUM_PLN` | double precision |  | Planned recycling cost |
| `SERILOT_MALIYET_ESLESTIR` | smallint |  | Option to match cost by serial or lot |
| `BLSTOKEKOZL_KODU` | bigint |  | Number of the extra attribute record |
| `RCTEDT_BLKODU` | bigint |  | Number of the recipe record |
| `AGAC_FONT_RENK` | integer |  | Font colour in the product tree |
| `AGAC_ZEMIN_RENK` | integer |  | Background colour in the product tree |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLMASKODU` | [`MRP_EMIRLERI`](#mrp_emirleri) | matches BLKODU * |
| `BLSTKODU` | [`STOK`](01-stok-kart.md#stok) | matches BLKODU |
| `BLFASONKODU` | [`MRP_EMIRLERI_FASON`](#mrp_emirleri_fason) | matches BLKODU * |

## MRP_EMIRLERI_DETAY_ESLESTIRME

Line matching of a production order

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `BLMASKODU` | bigint |  | Number of the parent record |
| `BLURKODU` | bigint |  | Number of the linked record (`MRP_EMIRLERI.BLKODU`) |
| `MASTER_BLSTKODU` | bigint |  | Number of the linked record (`STOK.BLKODU`) |
| `HAMMADDE_BLSTKODU` | bigint |  | Number of the linked record (`STOK.BLKODU`) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLMASKODU` | [`MRP_EMIRLERI_DETAY`](#mrp_emirleri_detay) | matches BLKODU * |
| `BLURKODU` | [`MRP_EMIRLERI`](#mrp_emirleri) | matches BLKODU * |
| `MASTER_BLSTKODU` | [`STOK`](01-stok-kart.md#stok) | matches BLKODU * |
| `HAMMADDE_BLSTKODU` | [`STOK`](01-stok-kart.md#stok) | matches BLKODU * |

## MRP_EMIRLERI_SIPARIS_DETAY

Sales order links of a production order

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `BLMASKODU` | bigint |  | Number of the parent record |
| `BLSPKODU` | bigint |  | Number of the linked record (`SIPARIS.BLKODU`) |
| `MIKTARI` | double precision |  | Quantity |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLMASKODU` | [`MRP_EMIRLERI`](#mrp_emirleri) | matches BLKODU * |
| `BLSPKODU` | [`SIPARIS`](09-siparis.md#siparis) | matches BLKODU |

## MRP_EMIRLERI_OPERASYON

Operations of a production order

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `KODU` | varchar | 30 | Code |
| `TANIMI` | varchar | 25 | Definition |
| `TEDARIKCI` | smallint |  | Supplier |
| `MIKTARI_URETIM` | double precision |  | Production quantity |
| `FIRE_URETIM` | double precision |  | Production waste |
| `ACIKLAMA_1` | varchar | 100 | Description 1 |
| `ACIKLAMA_2` | varchar | 100 | Description 2 |
| `SIRA_NO` | integer |  | Line number |
| `KALITE_KONTROL` | smallint |  | Quality check |
| `BLOPERASYONKODU` | bigint |  | Number of the linked record (`MRP_OPERASYON.BLKODU`) |
| `BLURKODU` | bigint |  | Number of the linked record (`MRP_EMIRLERI.BLKODU`) |
| `BLHRKODU` | bigint |  | Number of the linked transaction line |
| `FIRE_ALTURUN` | double precision |  | Waste on the sub-product |
| `MIKTARI_URETILEBILIR` | double precision |  | Quantity that can be produced |
| `HAMMADDE_BLKODU` | blob |  | Record numbers of the raw materials used |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLURKODU` | [`MRP_EMIRLERI`](#mrp_emirleri) | matches BLKODU * |
| `BLOPERASYONKODU` | [`MRP_OPERASYON`](#mrp_operasyon) | matches BLKODU * |

## MRP_EMIRLERI_MAKINE

Machines used in a production order

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `BLMASKODU` | bigint |  | Number of the parent record |
| `BLMAKINEKODU` | bigint |  | Number of the linked record (`MRP_MAKINE.BLKODU`) |
| `MAKINE_ADI` | varchar | 30 | Machine name |
| `MIKTARI_URETIM` | double precision |  | Production quantity |
| `BIRIM_SURE` | double precision |  | Unit duration |
| `BIRIM_SURE_SONUC` | double precision |  | Actual unit time |
| `TOPLAM_SURE` | double precision |  | Total duration |
| `MIKTARI_PARTI` | double precision |  | Batch quantity |
| `BLCRKODU` | bigint |  | Number of the linked record (`CARI.BLKODU`) |
| `CARIKODU` | varchar | 30 | Account code |
| `TICARI_UNVANI` | varchar | 250 | Company name |
| `PERSONEL` | varchar | 45 | Staff |
| `SABIT_SURE` | double precision |  | Fixed duration |
| `BLURKODU` | bigint |  | Number of the linked record (`MRP_EMIRLERI.BLKODU`) |
| `BLHRKODU` | bigint |  | Number of the linked transaction line |
| `BLPERSKODU` | bigint |  | Number of the employee record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLMASKODU` | [`MRP_EMIRLERI`](#mrp_emirleri) | matches BLKODU * |
| `BLMAKINEKODU` | [`MRP_MAKINE`](#mrp_makine) | matches BLKODU |
| `BLCRKODU` | [`CARI`](04-cari.md#cari) | matches BLKODU |
| `BLURKODU` | [`MRP_EMIRLERI`](#mrp_emirleri) | matches BLKODU * |

## MRP_EMIRLERI_IS_EMRI

Work orders

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `BASLAMA_ZAMANI` | timestamp |  | Start time |
| `BITIS_ZAMANI` | timestamp |  | End time |
| `TOPLAM_SURE` | double precision |  | Total duration |
| `SONUCLANDI` | smallint |  | Is it finished? |
| `NET_CALISMA` | double precision |  | Net working time |
| `MOLA_SURESI` | double precision |  | Break duration |
| `KAYIP_ZAMAN` | double precision |  | Lost time |
| `YAZDIRILDI` | smallint |  | Has it been printed? |
| `BLURKODU` | bigint |  | Number of the linked record (`MRP_EMIRLERI.BLKODU`) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLURKODU` | [`MRP_EMIRLERI`](#mrp_emirleri) | matches BLKODU * |

## MRP_EMIRLERI_IS_EMRI_DETAY

Lines of a work order

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `BLMASKODU` | bigint |  | Number of the parent record |
| `MAKINE_ADI` | varchar | 30 | Machine name |
| `STOK_ADI` | varchar | 250 | Item name |
| `BASLAMA_ZAMANI` | timestamp |  | Start time |
| `BITIS_ZAMANI` | timestamp |  | End time |
| `CALISMA_SURESI` | double precision |  | Working time |
| `URETIM_MIKTARI` | double precision |  | Production quantity |
| `BIRIM_SURE` | double precision |  | Unit duration |
| `URETILEN_MIKTAR` | double precision |  | Produced quantity |
| `KAYIP_ZAMAN` | double precision |  | Lost time |
| `NET_CALISMA` | double precision |  | Net working time |
| `BIRIM_SURE_YENI` | double precision |  | New unit duration |
| `BLSTKODU` | bigint |  | Number of the linked record (`STOK.BLKODU`) |
| `BLCRKODU` | bigint |  | Number of the linked record (`CARI.BLKODU`) |
| `CARIKODU` | varchar | 30 | Account code |
| `TICARI_UNVANI` | varchar | 250 | Company name |
| `PERSONEL` | varchar | 45 | Staff |
| `BLMAKINEKODU` | bigint |  | Number of the linked record (`MRP_MAKINE.BLKODU`) |
| `PARTI_NO` | integer |  | Batch number |
| `OPERASYON_TANIMI` | varchar | 50 | Operation definition |
| `BLSPKODU` | bigint |  | Number of the linked record (`SIPARIS.BLKODU`) |
| `TEDARIKCI` | smallint |  | Supplier |
| `MOLA_SURESI` | double precision |  | Break duration |
| `SONUCLANDI` | smallint |  | Is it finished? |
| `STOKKODU` | varchar | 30 | Item code |
| `BAG_KODU` | varchar | 40 | Link code |
| `BIRIMI` | varchar | 20 | Unit |
| `BLURKODU` | bigint |  | Number of the linked record (`MRP_EMIRLERI.BLKODU`) |
| `BIRIM_SURE_ORT` | double precision |  | Average unit time |
| `KK_ONAY_MIKTARI` | double precision |  | Quantity approved in quality control |
| `KK_IPTAL_MIKTARI` | double precision |  | Quantity cancelled in quality control |
| `BLPERSKODU` | bigint |  | Number of the employee record |
| `BLURHRKODU` | bigint |  | Number of the linked record (`MRP_EMIRLERI_DETAY.BLKODU`) |
| `BLOPRKODU` | bigint |  | Number of the linked record (`MRP_EMIRLERI_OPERASYON.BLKODU`) |
| `OTO_UYARI` | smallint |  | Automatic alert option |
| `BLMKZKODU` | bigint |  | Number of the lost time record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLMASKODU` | [`MRP_EMIRLERI_IS_EMRI`](#mrp_emirleri_is_emri) | matches BLKODU * |
| `BLSTKODU` | [`STOK`](01-stok-kart.md#stok) | matches BLKODU |
| `BLCRKODU` | [`CARI`](04-cari.md#cari) | matches BLKODU |
| `BLMAKINEKODU` | [`MRP_MAKINE`](#mrp_makine) | matches BLKODU |
| `BLSPKODU` | [`SIPARIS`](09-siparis.md#siparis) | matches BLKODU |
| `BLURKODU` | [`MRP_EMIRLERI`](#mrp_emirleri) | matches BLKODU * |
| `BLURHRKODU` | [`MRP_EMIRLERI_DETAY`](#mrp_emirleri_detay) | matches BLKODU * |
| `BLOPRKODU` | [`MRP_EMIRLERI_OPERASYON`](#mrp_emirleri_operasyon) | matches BLKODU * |

## MRP_EMIRLERI_EKMALIYET

Additional costs of a production order

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `BLMASKODU` | bigint |  | Number of the parent record |
| `TANIMI` | varchar | 100 | Definition |
| `TUTARI` | double precision |  | Amount |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLMASKODU` | [`MRP_EMIRLERI`](#mrp_emirleri) | matches BLKODU * |

## MRP_EMIRLERI_FASON

Subcontracting records

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `EVRAK_NO` | varchar | 30 | Document number |
| `BLSTKODU` | bigint |  | Number of the linked record (`STOK.BLKODU`) |
| `MIKTARI` | double precision |  | Quantity |
| `FASON_TIPI` | smallint |  | Subcontracting type |
| `FASON_MALIYETI` | double precision |  | Subcontracting cost |
| `ACIKLAMA` | varchar | 100 | Description |
| `BLCRKODU` | bigint |  | Number of the linked record (`CARI.BLKODU`) |
| `DURUMU` | smallint |  | Status |
| `NAKLIYE_MALIYETI` | double precision |  | Freight cost |
| `DIGER_MALIYETLER` | double precision |  | Other costs |
| `FASON_MALIYET_TIPI` | smallint |  | Subcontracting cost type |
| `NAKLIYE_MALIYET_TIPI` | smallint |  | Freight cost type |
| `OZEL_KODU` | varchar | 20 | Special code |
| `BLURKODU` | bigint |  | Number of the linked record (`MRP_EMIRLERI.BLKODU`) |
| `BLURHRKODU` | bigint |  | Number of the linked record (`MRP_EMIRLERI_DETAY.BLKODU`) |
| `DIGER_MALIYET_TIPI` | smallint |  | Type of the other cost |
| `PLN_MALIYET_YM` | double precision |  | Planned semi-finished cost |
| `PLN_MALIYET_FIRE` | double precision |  | Planned waste cost |
| `PLN_MALIYET_FASON` | double precision |  | Planned subcontracting cost |
| `PLN_MALIYET_NAKLIYE` | double precision |  | Planned transport cost |
| `PLN_MALIYET_DIGER` | double precision |  | Planned other cost |
| `PLN_MALIYET_TOPLAM` | double precision |  | Planned total cost |
| `SNC_MALIYET_YM` | double precision |  | Actual semi-finished cost |
| `SNC_MALIYET_FIRE` | double precision |  | Actual waste cost |
| `SNC_MALIYET_FASON` | double precision |  | Actual subcontracting cost |
| `SNC_MALIYET_NAKLIYE` | double precision |  | Actual transport cost |
| `SNC_MALIYET_DIGER` | double precision |  | Actual other cost |
| `SNC_MALIYET_TOPLAM` | double precision |  | Actual total cost |
| `PLN_MALIYET_BIRIM` | double precision |  | Planned unit cost |
| `SNC_MALIYET_BIRIM` | double precision |  | Actual unit cost |
| `PLN_MALIYET_HESAPLANDI` | smallint |  | Whether the planned cost was calculated |
| `SNC_MALIYET_HESAPLANDI` | smallint |  | Whether the actual cost was calculated |
| `STOK_ENTEGRASYONU` | smallint |  | Stock integration status |
| `URETIM_EMIR_KODU` | varchar | 20 | Production order code |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLSTKODU` | [`STOK`](01-stok-kart.md#stok) | matches BLKODU |
| `BLCRKODU` | [`CARI`](04-cari.md#cari) | matches BLKODU |
| `BLURKODU` | [`MRP_EMIRLERI`](#mrp_emirleri) | matches BLKODU * |
| `BLURHRKODU` | [`MRP_EMIRLERI_DETAY`](#mrp_emirleri_detay) | matches BLKODU * |

## MRP_EMIRLERI_FASON_GIDEN

Items sent to a subcontractor

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `BLMASKODU` | bigint |  | Number of the parent record |
| `BLSTKODU` | bigint |  | Number of the linked record (`STOK.BLKODU`) |
| `PARTI_NO` | smallint |  | Batch number |
| `GIDIS_TARIHI` | timestamp |  | Departure date |
| `MIKTARI` | double precision |  | Quantity |
| `STOK_ADI` | varchar | 250 | Item name |
| `BLIRSKODU` | bigint |  | Number of the linked record (`IRSALIYE.BLKODU`) |
| `IRSALIYE_NO` | varchar | 30 | Delivery note number |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLMASKODU` | [`MRP_EMIRLERI_FASON`](#mrp_emirleri_fason) | matches BLKODU * |
| `BLSTKODU` | [`STOK`](01-stok-kart.md#stok) | matches BLKODU |
| `BLIRSKODU` | [`IRSALIYE`](08-irsaliye.md#irsaliye) | matches BLKODU |

## MRP_EMIRLERI_FASON_GELEN

Items received from a subcontractor

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `BLMASKODU` | bigint |  | Number of the parent record |
| `BLSTKODU` | bigint |  | Number of the linked record (`STOK.BLKODU`) |
| `PARTI_NO` | smallint |  | Batch number |
| `GELIS_TARIHI` | timestamp |  | Arrival date |
| `MIKTARI` | double precision |  | Quantity |
| `FIRE_MIKTARI` | double precision |  | Waste quantity |
| `STOK_ADI` | varchar | 250 | Item name |
| `MIKTARI_TOPLAM` | double precision |  | Total quantity |
| `TAH_GELIS_TARIHI` | timestamp |  | Expected arrival date |
| `TAH_MIKTARI` | double precision |  | Expected quantity |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLMASKODU` | [`MRP_EMIRLERI_FASON`](#mrp_emirleri_fason) | matches BLKODU * |
| `BLSTKODU` | [`STOK`](01-stok-kart.md#stok) | matches BLKODU |

## MRP_EMIRLERI_FASON_STOK

Items held by a subcontractor

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `BLSTKODU` | bigint |  | Number of the linked record (`STOK.BLKODU`) |
| `MIKTARI` | double precision |  | Quantity |
| `MALIYET_YUZDESI` | double precision |  | Cost percentage |
| `BLMASKODU` | bigint |  | Number of the parent record |
| `MIKTARI_FIRE` | double precision |  | Waste quantity |
| `STOK_ADI` | varchar | 250 | Item name |
| `MALIYET_TIPI` | smallint |  | Cost type |
| `MIKTARI_TOPLAM` | double precision |  | Total quantity |
| `BIRIMI` | varchar | 15 | Unit |
| `BIRIM_KATSAYI` | double precision |  | Unit factor |
| `STOK_TIPI` | smallint |  | Item type |
| `BLURKODU` | bigint |  | Number of the linked record (`MRP_EMIRLERI.BLKODU`) |
| `BLURHRKODU` | bigint |  | Number of the linked record (`MRP_EMIRLERI_DETAY.BLKODU`) |
| `PLN_MALIYET_YM` | double precision |  | Planned semi-finished cost |
| `PLN_MALIYET_ARATOP` | double precision |  | Subtotal of the planned cost |
| `PLN_MALIYET_FIRE` | double precision |  | Planned waste cost |
| `PLN_MALIYET_GENTOP` | double precision |  | Grand total of the planned cost |
| `SNC_MALIYET_YM` | double precision |  | Actual semi-finished cost |
| `SNC_MALIYET_ARATOP` | double precision |  | Subtotal of the actual cost |
| `SNC_MALIYET_FIRE` | double precision |  | Actual waste cost |
| `SNC_MALIYET_GENTOP` | double precision |  | Grand total of the actual cost |
| `MIKTARI_YM` | double precision |  | Semi-finished quantity |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLSTKODU` | [`STOK`](01-stok-kart.md#stok) | matches BLKODU |
| `BLMASKODU` | [`MRP_EMIRLERI_FASON`](#mrp_emirleri_fason) | matches BLKODU * |
| `BLURKODU` | [`MRP_EMIRLERI`](#mrp_emirleri) | matches BLKODU * |
| `BLURHRKODU` | [`MRP_EMIRLERI_DETAY`](#mrp_emirleri_detay) | matches BLKODU * |

## MRP_EMIRLERI_GANTT

Production plan (Gantt)

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `BLMAKINEKODU` | bigint |  | Number of the linked record (`MRP_MAKINE.BLKODU`) |
| `BLSTKODU` | bigint |  | Number of the linked record (`STOK.BLKODU`) |
| `MAKINE_ADI` | varchar | 30 | Machine name |
| `OPERASYON_TANIMI` | varchar | 50 | Operation definition |
| `STOK_ADI` | varchar | 250 | Item name |
| `DURUMU` | smallint |  | Status |
| `URETIM_MIKTARI` | double precision |  | Production quantity |
| `BIRIM_SURE` | double precision |  | Unit duration |
| `BASLAMA` | double precision |  | Start |
| `BITIS` | double precision |  | End |
| `URETILEN_MIKTAR` | double precision |  | Produced quantity |
| `TEDARIKCI` | smallint |  | Supplier |
| `PARTI_NO` | integer |  | Batch number |
| `ONAYLANAN_MIKTAR` | double precision |  | Approved quantity |
| `FIRE_MIKTARI` | double precision |  | Waste quantity |
| `MIN_BASLAMA_ZAMANI` | timestamp |  | Earliest start time |
| `MIN_BITIS_ZAMANI` | timestamp |  | Earliest end time |
| `MOLA_KULLAN` | smallint |  | Uses breaks? |
| `STOKKODU` | varchar | 30 | Item code |
| `BLURKODU` | bigint |  | Number of the linked record (`MRP_EMIRLERI.BLKODU`) |
| `BLURHRKODU` | bigint |  | Number of the linked record (`MRP_EMIRLERI_DETAY.BLKODU`) |
| `BLPARENTKODU` | bigint |  | Number of the parent record |
| `BLOPRKODU` | bigint |  | Number of the linked record (`MRP_EMIRLERI_OPERASYON.BLKODU`) |
| `SIPARIS_VERILDI` | smallint |  | Whether the order was placed |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLMAKINEKODU` | [`MRP_MAKINE`](#mrp_makine) | matches BLKODU |
| `BLSTKODU` | [`STOK`](01-stok-kart.md#stok) | matches BLKODU |
| `BLURKODU` | [`MRP_EMIRLERI`](#mrp_emirleri) | matches BLKODU * |
| `BLURHRKODU` | [`MRP_EMIRLERI_DETAY`](#mrp_emirleri_detay) | matches BLKODU * |
| `BLOPRKODU` | [`MRP_EMIRLERI_OPERASYON`](#mrp_emirleri_operasyon) | matches BLKODU * |

## MRP_EMIRLERI_GANTT_DETAY

Lines of a production plan

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `BLMASKODU` | bigint |  | Number of the parent record |
| `BASLAMA_ZAMANI` | timestamp |  | Start time |
| `BITIS_ZAMANI` | timestamp |  | End time |
| `CALISMA_SURESI` | double precision |  | Working time |
| `KAYIP_ZAMAN` | double precision |  | Lost time |
| `NET_CALISMA` | double precision |  | Net working time |
| `BIRIM_SURE` | double precision |  | Unit duration |
| `URETIM_MIKTARI` | double precision |  | Production quantity |
| `URETILEN_MIKTAR` | double precision |  | Produced quantity |
| `BLISEMRIKODU` | bigint |  | Number of the linked record (`MRP_EMIRLERI_IS_EMRI.BLKODU`) |
| `BLMAKINEKODU` | bigint |  | Number of the linked record (`MRP_MAKINE.BLKODU`) |
| `ONAYLANAN_MIKTAR` | double precision |  | Approved quantity |
| `FIRE_MIKTARI` | double precision |  | Waste quantity |
| `DURUMU` | smallint |  | Status |
| `MOLA_SURESI` | double precision |  | Break duration |
| `BLURKODU` | bigint |  | Number of the linked record (`MRP_EMIRLERI.BLKODU`) |
| `BLURHRKODU` | bigint |  | Number of the linked record (`MRP_EMIRLERI_DETAY.BLKODU`) |
| `IEDURUMU` | smallint |  | Work order status |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLMASKODU` | [`MRP_EMIRLERI_GANTT`](#mrp_emirleri_gantt) | matches BLKODU * |
| `BLISEMRIKODU` | [`MRP_EMIRLERI_IS_EMRI`](#mrp_emirleri_is_emri) | matches BLKODU |
| `BLMAKINEKODU` | [`MRP_MAKINE`](#mrp_makine) | matches BLKODU |
| `BLURKODU` | [`MRP_EMIRLERI`](#mrp_emirleri) | matches BLKODU * |
| `BLURHRKODU` | [`MRP_EMIRLERI_DETAY`](#mrp_emirleri_detay) | matches BLKODU * |

## MRP_EMIRLERI_GANTT_KZAMAN

Lost time in a production plan

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `BLMASKODU` | bigint |  | Number of the parent record |
| `DURUMU` | smallint |  | Status |
| `BLMAKINEKODU` | bigint |  | Number of the linked record (`MRP_MAKINE.BLKODU`) |
| `BLURKODU` | bigint |  | Number of the linked record (`MRP_EMIRLERI.BLKODU`) |
| `BLKZKODU` | bigint |  | Number of the linked record (`MRP_KAYIP_ZAMAN.BLKODU`) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLMASKODU` | [`MRP_EMIRLERI_GANTT`](#mrp_emirleri_gantt) | matches BLKODU * |
| `BLMAKINEKODU` | [`MRP_MAKINE`](#mrp_makine) | matches BLKODU |
| `BLURKODU` | [`MRP_EMIRLERI`](#mrp_emirleri) | matches BLKODU * |
| `BLKZKODU` | [`MRP_KAYIP_ZAMAN`](#mrp_kayip_zaman) | matches BLKODU * |

## MRP_EMIRLERI_HURDA

Expected scrap of a production order

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `BLMASKODU` | bigint |  | Number of the parent record |
| `BLSTKODU` | bigint |  | Number of the linked record (`STOK.BLKODU`) |
| `STOK_ADI` | varchar | 250 | Item name |
| `MIKTARI` | double precision |  | Quantity |
| `BIRIMI` | varchar | 15 | Unit |
| `GERI_DONUSUM` | smallint |  | Recycling |
| `BLURHRKODU` | bigint |  | Number of the linked record (`MRP_EMIRLERI_DETAY.BLKODU`) |
| `BLOPRKODU` | bigint |  | Number of the linked record (`MRP_EMIRLERI_OPERASYON.BLKODU`) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLMASKODU` | [`MRP_EMIRLERI`](#mrp_emirleri) | matches BLKODU * |
| `BLSTKODU` | [`STOK`](01-stok-kart.md#stok) | matches BLKODU |
| `BLURHRKODU` | [`MRP_EMIRLERI_DETAY`](#mrp_emirleri_detay) | matches BLKODU * |
| `BLOPRKODU` | [`MRP_EMIRLERI_OPERASYON`](#mrp_emirleri_operasyon) | matches BLKODU * |

## MRP_EMIRLERI_HURDA_SONUC

Actual scrap of a production order

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `BLMASKODU` | bigint |  | Number of the parent record |
| `MALIYET_TIPI` | smallint |  | Cost type |
| `BLSTKODU` | bigint |  | Number of the linked record (`STOK.BLKODU`) |
| `STOK_ADI` | varchar | 250 | Item name |
| `MIKTARI` | double precision |  | Quantity |
| `ACIKLAMA` | varchar | 100 | Description |
| `BIRIM_FIYATI` | double precision |  | Unit price |
| `BIRIMI` | varchar | 15 | Unit |
| `MODUL` | varchar | 10 | Module |
| `GERI_DONUSUM` | smallint |  | Recycling |
| `BLURKODU` | bigint |  | Number of the linked record (`MRP_EMIRLERI.BLKODU`) |
| `HURDA_STOGU` | smallint |  | Scrap stock option |
| `MIKTARI_YM` | double precision |  | Semi-finished quantity |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLMASKODU` | [`MRP_EMIRLERI_HURDA`](#mrp_emirleri_hurda) | matches BLKODU * |
| `BLSTKODU` | [`STOK`](01-stok-kart.md#stok) | matches BLKODU |
| `BLURKODU` | [`MRP_EMIRLERI`](#mrp_emirleri) | matches BLKODU * |

## MRP_EMIRLERI_KALITE

Quality checks of a production order

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `BLISEMRIKODU` | bigint |  | Number of the linked record (`MRP_EMIRLERI_IS_EMRI.BLKODU`) |
| `GRUBU` | smallint |  | Main group |
| `TARIHI` | timestamp |  | Date |
| `URETILEN_MIKTAR` | double precision |  | Produced quantity |
| `ONAYLANAN_MIKTAR` | double precision |  | Approved quantity |
| `ONAYLANMAYAN_MIKTAR` | double precision |  | Rejected quantity |
| `ONAY_DURUMU` | smallint |  | Approval status |
| `BAG_KODU` | varchar | 40 | Link code |
| `BLISDTKODU` | bigint |  | Number of the linked record (`MRP_EMIRLERI_IS_EMRI_DETAY.BLKODU`) |
| `DUZENLEYEN` | varchar | 40 | Prepared by |
| `OLCULEN_MIKTAR` | double precision |  | Measured quantity |
| `BLURKODU` | bigint |  | Number of the linked record (`MRP_EMIRLERI.BLKODU`) |
| `MAX_RED_MIKTARI` | double precision |  | Maximum rejected quantity |
| `BLSTKKKODU` | bigint |  | Number of the linked record (`STOK_MRP_KK.BLKODU`) |
| `BLRESIMKODU` | bigint |  | Number of the picture record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLISEMRIKODU` | [`MRP_EMIRLERI_IS_EMRI`](#mrp_emirleri_is_emri) | matches BLKODU |
| `BLISDTKODU` | [`MRP_EMIRLERI_IS_EMRI_DETAY`](#mrp_emirleri_is_emri_detay) | matches BLKODU * |
| `BLURKODU` | [`MRP_EMIRLERI`](#mrp_emirleri) | matches BLKODU * |
| `BLSTKKKODU` | [`STOK_MRP_KK`](#stok_mrp_kk) | matches BLKODU * |

## MRP_EMIRLERI_KALITE_SONUCLAR

Quality check results

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `BLMASKODU` | bigint |  | Number of the parent record |
| `BLSTKODU` | bigint |  | Number of the linked record (`STOK.BLKODU`) |
| `ONAY` | smallint |  | Approval |
| `ACIKLAMA` | varchar | 50 | Description |
| `OLCUM_NO` | integer |  | Measurement number |
| `BLURKODU` | bigint |  | Number of the linked record (`MRP_EMIRLERI.BLKODU`) |
| `OLCUM_DEGERI` | double precision |  | Measured value |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLMASKODU` | [`MRP_EMIRLERI_KALITE`](#mrp_emirleri_kalite) | matches BLKODU * |
| `BLSTKODU` | [`STOK`](01-stok-kart.md#stok) | matches BLKODU |
| `BLURKODU` | [`MRP_EMIRLERI`](#mrp_emirleri) | matches BLKODU * |

## MRP_EMIRLERI_VERSIYON

Production order versions

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `BLMASKODU` | bigint |  | Number of the parent record |
| `VERSIYON` | varchar | 30 | Version |
| `DURUMU` | smallint |  | Status |
| `ACIKLAMA` | varchar | 150 | Description |
| `KAYIT_TARIHI` | timestamp |  | Creation time |
| `KAYDEDEN` | varchar | 20 | User who created the record |
| `ONAY_TARIHI` | timestamp |  | Approval date |
| `ONAYLAYAN` | varchar | 20 | Approver |
| `BLMASPARENTKODU` | bigint |  | Number of the main parent line |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLMASKODU` | [`MRP_EMIRLERI`](#mrp_emirleri) | matches BLKODU * |

## MRP_HAMMADDE_GIRIS

Raw material input to production

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `KONTROL_TARIHI` | timestamp |  | Check date |
| `KONTROL_NO` | varchar | 30 | Check number |
| `BLSTKODU` | bigint |  | Number of the linked record (`STOK.BLKODU`) |
| `GELIS_TARIHI` | timestamp |  | Arrival date |
| `GELIS_EVRAKNO` | varchar | 30 | Arrival document number |
| `MIKTAR_SIPARIS` | double precision |  | Order quantity |
| `ONAY_DURUMU` | smallint |  | Approval status |
| `ACIKLAMA` | varchar | 200 | Description |
| `KONTROL_EDEN_PERS` | varchar | 30 | Employee who checked |
| `TED_BLCRKODU` | bigint |  | Number of the linked record (`CARI.BLKODU`) |
| `MIKTAR_GELEN` | double precision |  | Quantity received |
| `MIKTAR_OLCUM` | double precision |  | Measured quantity |
| `MIKTAR_MAXRED` | double precision |  | Maximum rejected quantity |
| `MIKTAR_ONAYLANMAYAN` | double precision |  | Rejected quantity |
| `MIKTAR_ONAYLANAN` | double precision |  | Approved quantity |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLSTKODU` | [`STOK`](01-stok-kart.md#stok) | matches BLKODU |
| `TED_BLCRKODU` | [`CARI`](04-cari.md#cari) | matches BLKODU * |

## MRP_IS_MERKEZI

Work centres

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `IM_KODU` | varchar | 30 | Work centre code |
| `IM_TANIMI` | varchar | 100 | Work centre definition |
| `YETKILI_PERSONELLER` | blob |  | Authorised staff |

## MRP_MAKINE

Machines

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `MAKINE_ADI` | varchar | 30 | Machine name |
| `ALIS_TARIHI` | timestamp |  | Purchase date |
| `SERI_NO` | varchar | 100 | Serial number |
| `PERSONEL_MALIYETI` | double precision |  | Staff cost |
| `MOLA_KULLAN` | smallint |  | Uses breaks? |
| `YETKILI_PERSONELLER` | blob |  | Authorised staff |
| `ELEKTRIK_TUKETIMI` | double precision |  | Electricity consumption |
| `DOGALGAZ_TUKETIMI` | double precision |  | Natural gas consumption |
| `IM_BLKODU` | bigint |  | Number of the linked record (`MRP_IS_MERKEZI.BLKODU`) |
| `MESAI_GRUBU` | varchar | 300 | Shift group |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `IM_BLKODU` | [`MRP_IS_MERKEZI`](#mrp_is_merkezi) | matches BLKODU * |

## MRP_MAKINE_PERSONEL

Staff working on a machine

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `BLMASKODU` | bigint |  | Number of the parent record |
| `MAKINE_ADI` | varchar | 30 | Machine name |
| `PERSONEL` | varchar | 45 | Staff |
| `VARSAYILAN` | smallint |  | Is the default? |
| `BLPERSKODU` | bigint |  | Number of the employee record |
| `ORAN_ISYAPMA` | double precision |  | Work rate |
| `ORAN_OGRENME` | double precision |  | Learning rate |
| `ORAN_PERFORMANS` | double precision |  | Performance rate |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLMASKODU` | [`MRP_MAKINE`](#mrp_makine) | matches BLKODU * |

## MRP_MAKINE_STOK

Items produced on a machine

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `BLMASKODU` | bigint |  | Number of the parent record |
| `BLSTKODU` | bigint |  | Number of the linked record (`STOK.BLKODU`) |
| `STOK_ADI` | varchar | 250 | Item name |
| `BIRIM_SURE` | double precision |  | Unit duration |
| `PARTI_MIKTARI` | double precision |  | Batch quantity |
| `OPERASYON_TANIMI` | varchar | 50 | Operation definition |
| `BIRIMI` | varchar | 15 | Unit |
| `STOKKODU` | varchar | 30 | Item code |
| `BLOPERASYONKODU` | bigint |  | Number of the linked record (`MRP_OPERASYON.BLKODU`) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLMASKODU` | [`MRP_MAKINE`](#mrp_makine) | matches BLKODU * |
| `BLSTKODU` | [`STOK`](01-stok-kart.md#stok) | matches BLKODU |
| `BLOPERASYONKODU` | [`MRP_OPERASYON`](#mrp_operasyon) | matches BLKODU * |

## MRP_MAKINE_BAKIM_TANIM

Machine maintenance definitions

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `BLMASKODU` | bigint |  | Number of the parent record |
| `TANIMI` | varchar | 30 | Definition |
| `PERSONEL` | varchar | 30 | Staff |
| `ACIKLAMA` | varchar | 150 | Description |
| `RESMI_TATIL` | varchar | 30 | Public holiday definition |
| `BAKIM_ARALIGI_GUN` | smallint |  | Maintenance interval in days |
| `BAKIM_ARALIGI_AY` | smallint |  | Maintenance interval in months |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLMASKODU` | [`MRP_MAKINE`](#mrp_makine) | matches BLKODU * |

## MRP_MAKINE_BAKIM_HRK

Machine maintenance records

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `BLMASKODU` | bigint |  | Number of the parent record |
| `BAKIM_TARIHI` | timestamp |  | Maintenance date |
| `PERSONEL` | varchar | 30 | Staff |
| `DURUMU` | smallint |  | Status |
| `ACIKLAMA` | varchar | 100 | Description |
| `BLMAKINEKODU` | bigint |  | Number of the linked record (`MRP_MAKINE.BLKODU`) |
| `BAKIM_MALIYETI` | double precision |  | Maintenance cost |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLMASKODU` | [`MRP_MAKINE`](#mrp_makine) | matches BLKODU * |
| `BLMAKINEKODU` | [`MRP_MAKINE`](#mrp_makine) | matches BLKODU |

## MRP_OPERASYON

Operations

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `OPERASYON_KODU` | varchar | 20 | Operation code |
| `TANIMI` | varchar | 50 | Definition |
| `ACIKLAMA` | varchar | 100 | Description |
| `TEDARIKCI` | smallint |  | Supplier |

## MRP_DURUS_TANIMLARI

Downtime reason definitions

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `ACIKLAMA` | varchar | 100 | Description |

## MRP_KAYIP_ZAMAN

Lost time records

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `BASLAMA_ZAMANI` | timestamp |  | Start time |
| `BITIS_ZAMANI` | timestamp |  | End time |
| `ACIKLAMA` | varchar | 100 | Description |
| `ISLEM_TIPI` | smallint |  | Transaction type |
| `ETKILENEN_MAKINELER` | blob |  | Affected machines |

## MRP_MESAI_TAKVIMI

Working calendar

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `BASLAMA_TARIHI` | timestamp |  | Start date |
| `GRUBU` | varchar | 30 | Main group |
| `BITIS_TARIHI` | timestamp |  | End date |

## MRP_MOLA

Breaks

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `BASLAMA_SAATI` | timestamp |  | Start time |
| `BITIS_SAATI` | timestamp |  | End time |
| `MOLA_TURU` | smallint |  | Break type |

## STOK_MRP_KK

Production quality check definitions of an item

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `BLSTKODU` | bigint |  | Number of the linked record (`STOK.BLKODU`) |
| `TANIM_ADI` | varchar | 40 | Definition name |
| `TOLERANS_1` | double precision |  | Tolerance 1 |
| `TOLERANS_2` | double precision |  | Tolerance 2 |
| `OLCUM_YONTEMI` | varchar | 40 | Measurement method |
| `OLCUM_TIPI` | smallint |  | Measurement type |
| `STANDART_DEGER` | double precision |  | Standard value |
| `OPRS_BLKODU` | bigint |  | Number of the linked record (`MRP_OPERASYON.BLKODU`) |
| `OPRS_TANIMI` | varchar | 50 | Operation name |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLSTKODU` | [`STOK`](01-stok-kart.md#stok) | matches BLKODU |
| `OPRS_BLKODU` | [`MRP_OPERASYON`](#mrp_operasyon) | matches BLKODU * |

## URETIM_SERILOT

Serial and lot numbers of production

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `MODUL` | varchar | 20 | Module |
| `SERINO` | varchar | 100 | Serial number |
| `MIKTARI` | double precision |  | Quantity |
| `SON_KULLANMA_TARIHI` | timestamp |  | Expiry date |
| `URETIM_TARIHI` | timestamp |  | Production date |
| `BLSTKODU` | bigint |  | Number of the linked record (`STOK.BLKODU`) |
| `BLURKODU` | bigint |  | Number of the linked record (`MRP_EMIRLERI.BLKODU`) |
| `BLHRKODU` | bigint |  | Number of the linked transaction line |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLSTKODU` | [`STOK`](01-stok-kart.md#stok) | matches BLKODU |
| `BLURKODU` | [`MRP_EMIRLERI`](#mrp_emirleri) | matches BLKODU * |

## MRP_EMIRLERI_MALIYET_TEMP

Temporary calculation lines for production order cost

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `BLURKODU` | bigint |  | Number of the linked record (`MRP_EMIRLERI.BLKODU`) |
| `BLURHRKODU` | bigint |  | Number of the linked record (`MRP_EMIRLERI_DETAY.BLKODU`) |
| `USER_ID` | bigint |  | User number |
| `YARIMAMUL_MALIYETI` | double precision |  | Semi-finished product cost |
| `ELEKTRIK_MALIYETI` | double precision |  | Electricity cost |
| `PERSONEL_MALIYETI` | double precision |  | Staff cost |
| `DIGER_MALIYETLER` | double precision |  | Other costs |
| `BLPARENTKODU` | double precision |  | Number of the parent record |
| `FIRE_MALIYETI` | double precision |  | Waste cost |
| `TOPLAM_MALIYET` | double precision |  | Total cost |
| `ORTALAMA_MALIYET` | double precision |  | Average cost |
| `GERI_DONUSUM` | double precision |  | Recycling |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLURKODU` | [`MRP_EMIRLERI`](#mrp_emirleri) | matches BLKODU * |
| `BLURHRKODU` | [`MRP_EMIRLERI_DETAY`](#mrp_emirleri_detay) | matches BLKODU * |
