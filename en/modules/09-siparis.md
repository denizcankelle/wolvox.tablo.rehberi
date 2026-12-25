# Orders and Quotations

[← Home](../README.md) · [Türkçe](../../moduller/09-siparis.md) · 15 tables

| Table | Description |
|---|---|
| [`SIPARIS`](#siparis) | Order headers |
| [`SIPARISHR`](#siparishr) | Order lines |
| [`SIPARIS_TESLIM_DETAY`](#siparis_teslim_detay) | Delivery links between orders and invoices or delivery notes |
| [`SIPARIS_DURUM_TANIM`](#siparis_durum_tanim) | Order status definitions |
| [`SIPARIS_KDV`](#siparis_kdv) | Order totals by VAT rate |
| [`SIPARIS_KUR`](#siparis_kur) | Exchange rates used on an order |
| [`SIPARIS_SERINO`](#siparis_serino) | Serial numbers of an order line |
| [`SIPARISHR_URETIM_DETAY`](#siparishr_uretim_detay) | Production details of an order line |
| [`TEKLIF`](#teklif) | Quotation headers |
| [`TEKLIFHR`](#teklifhr) | Quotation lines |
| [`TEKLIF_BILGI`](#teklif_bilgi) | Extra details of a quotation |
| [`TEKLIF_DURUM_TANIM`](#teklif_durum_tanim) | Quotation status definitions |
| [`TEKLIF_KDV`](#teklif_kdv) | Quotation totals by VAT rate |
| [`TEKLIF_KUR`](#teklif_kur) | Exchange rates used on a quotation |
| [`TEKLIF_ODEME`](#teklif_odeme) | Payment plan of a quotation |

## SIPARIS

Order headers

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `SIPARIS_TURU` | smallint |  | Order type (1 sales, 2 purchase) |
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
| `SIPARIS_NO` | varchar | 30 | Order number |
| `TARIHI` | timestamp |  | Date |
| `VADESI` | timestamp |  | Due date |
| `MUH_EVRAK_NO` | varchar | 30 | Ledger document number |
| `GRUBU` | varchar | 35 | Main group |
| `ACIKLAMA` | varchar | 100 | Description |
| `KDV_DURUMU` | smallint |  | VAT status (included or excluded) |
| `KDV_ORANI` | double precision |  | VAT rate |
| `EKBILGI_1` | varchar | 50 | Extra information 1 |
| `EKBILGI_2` | varchar | 50 | Extra information 2 |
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
| `DOVIZ_KULLAN` | smallint |  | Uses foreign currency? |
| `DOVIZ_BIRIMI` | varchar | 4 | Currency |
| `KPBDVZ` | smallint |  | Whether the document is in local or foreign currency |
| `PAZ_DURUMU` | smallint |  | Sales commission status |
| `PAZ_PERSONEL` | varchar | 40 | Salesperson |
| `PAZ_PERS_BLKODU` | bigint |  | Record number of the salesperson |
| `PAZ_URUN_TUTARI` | double precision |  | Commission amount by product |
| `PAZ_URUN_ORANI` | double precision |  | Commission rate by product |
| `PAZ_ISC_ORANI` | double precision |  | Labour commission rate |
| `PAZ_ISC_TUTARI` | double precision |  | Labour commission amount |
| `SEVK_ADRESI` | varchar | 250 | Shipping address |
| `SEVK_ILI` | varchar | 25 | Shipping province |
| `SEVK_ILCESI` | varchar | 25 | Shipping district |
| `SEVK_TARIHI` | timestamp |  | Shipping date |
| `TOPLAM_ALT_KPB` | double precision |  | Lower total (local currency) |
| `TOPLAM_ISK_KPB` | double precision |  | Total discount (local currency) |
| `TOPLAM_ARA_KPB` | double precision |  | Subtotal (local currency) |
| `YUVARLAMA_KPB` | double precision |  | Rounding (local currency) |
| `TOPLAM_KDV_KPB` | double precision |  | Total VAT (local currency) |
| `TOPLAM_GENEL_KPB` | double precision |  | Grand total (local currency) |
| `MIKTAR1_TOPLAM` | double precision |  | Quantity 1 total |
| `MIKTAR2_TOPLAM` | double precision |  | Quantity in the second unit total |
| `TOPLAM_ALT_DVZ` | double precision |  | Lower total (foreign currency) |
| `TOPLAM_ISK_DVZ` | double precision |  | Total discount (foreign currency) |
| `TOPLAM_ARA_DVZ` | double precision |  | Subtotal (foreign currency) |
| `YUVARLAMA_DVZ` | double precision |  | Rounding (foreign currency) |
| `TOPLAM_KDV_DVZ` | double precision |  | Total VAT (foreign currency) |
| `TOPLAM_GENEL_DVZ` | double precision |  | Grand total (foreign currency) |
| `TOPLAM_ISK_STOK` | double precision |  | Total item discounts |
| `TOPLAM_ISK_FAT` | double precision |  | Total bottom discount of the invoice |
| `TOPLAM_ISK_YUZDESI` | double precision |  | Total discount percentage |
| `DEGISTIRME_TARIHI` | timestamp |  | Last change time |
| `KAYDEDEN` | varchar | 20 | User who created the record |
| `DEGISTIREN` | varchar | 20 | User who last changed the record |
| `VADE_DURUMU` | smallint |  | Term status |
| `ORTALAMA_VADE` | smallint |  | Average term |
| `SILINDI` | smallint |  | Is deleted? Filter with `SILINDI = 0` in reports |
| `SIPARIS_DURUMU` | smallint |  | Order status |
| `TESLIM_TARIHI` | timestamp |  | Delivery date |
| `TEKLIF_NO` | varchar | 30 | Quotation number |
| `STOK_BLOKE` | smallint |  | Block the stock? |
| `BLFIRSATKODU` | double precision |  | Number of the linked record (`FIRSAT.BLKODU`) |
| `ACIKLAMA_2` | blob |  | Description 2 |
| `SUBE_KODU` | varchar | 30 | Branch code |
| `ULKESI` | varchar | 25 | Country |
| `SEVK_ULKESI` | varchar | 25 | Shipping country |
| `ADRESI_FATURA` | varchar | 250 | Invoice address |
| `ILI_FATURA` | varchar | 25 | Invoice province |
| `ILCESI_FATURA` | varchar | 25 | Invoice district |
| `ULKESI_FATURA` | varchar | 25 | Invoice country |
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
| `PAZ_URUN_TUTARI_DVZ` | double precision |  | Commission amount by product (foreign currency) |
| `PAZ_ISC_TUTARI_DVZ` | double precision |  | Labour commission amount (foreign currency) |
| `YAZDIRILDI` | smallint |  | Has it been printed? |
| `OFFLINE_DURUM` | smallint |  | Offline synchronisation status |
| `BLSERVISARACKODU` | bigint |  | Number of the linked record (`SERVIS_ARAC.BLKODU`) |
| `SOURCE_APP` | varchar | 20 | Application that created the record |
| `YUVARLAMA_KULLAN` | smallint |  | Uses rounding? |
| `CEP_TEL` | varchar | 20 | Mobile phone |
| `KAYIT_TARIHI` | timestamp |  | Creation time |
| `BLKAMPANYAKODU` | bigint |  | Number of the linked record (`KAMPANYA.BLKODU`) |
| `KARGO_FIRMASI` | varchar | 20 | Cargo company |
| `KARGO_NO` | varchar | 20 | Cargo number |
| `SEVK_TANIMI` | varchar | 30 | Shipping definition |
| `SEVK_YETKILISI` | varchar | 101 | Shipping contact person |
| `SEVK_TEL` | varchar | 20 | Shipping phone |
| `EFATURA_ETICARET` | smallint |  | Is an online sale? |
| `EFATURA_SITE_ADI` | varchar | 100 | Web site of the sale |
| `EFATURA_TFIRMA_VKN` | varchar | 11 | Tax number of the carrier |
| `EFATURA_TFIRMA_ADI` | varchar | 250 | Name of the carrier |
| `OFFLINE_GUID` | varchar | 40 | Offline synchronisation ID |
| `EFATURA_ODEME_TURU` | varchar | 4 | Payment type of the online sale |
| `EFATURA_ODEME_TURU_DIGER` | varchar | 50 | Other payment type note |
| `EFATURA_ARACI_FIRMA` | varchar | 75 | Payment intermediary |
| `BLITHALATKODU` | bigint |  | Number of the linked record (`ITHALAT.BLKODU`) |
| `KARGO_TARIHI` | timestamp |  | Cargo date |
| `BELGE_ONAY_DURUMU` | smallint |  | Document approval status |
| `BELGE_ONAY_KULLANICI` | varchar | 200 | User who approved the document |
| `E_MAIL` | varchar | 60 | E-mail |
| `TEVKIFAT_TUTARI_DVZ` | double precision |  | VAT withholding amount (foreign currency) |
| `TEVKIFAT_TUTARI_KPB` | double precision |  | VAT withholding amount (local currency) |
| `TEVKIFAT_LIMIT_KULLAN` | smallint |  | Apply the VAT withholding threshold? |
| `HESAPLANAN_KDV_KPB` | double precision |  | Calculated VAT (local currency) |
| `HESAPLANAN_KDV_DVZ` | double precision |  | Calculated VAT (foreign currency) |
| `MUH_EVRAK_TARIHI` | timestamp |  | Ledger document date |
| `ONODEMELI_SATIS` | smallint |  | Prepaid sale option |
| `SEVK_BLKODU` | bigint |  | Number of the record the shipping data comes from |
| `VIRMAN_BLCRKODU` | bigint |  | Number of the linked record (`CARI.BLKODU`) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLCRKODU` | [`CARI`](04-cari.md#cari) | matches BLKODU |
| `BLFIRSATKODU` | [`FIRSAT`](05-crm.md#firsat) | matches BLKODU |
| `BLSERVISARACKODU` | [`SERVIS_ARAC`](15-servis.md#servis_arac) | matches BLKODU |
| `BLKAMPANYAKODU` | [`KAMPANYA`](03-fiyat.md#kampanya) | matches BLKODU |
| `BLITHALATKODU` | [`ITHALAT`](14-ithalat.md#ithalat) | matches BLKODU |
| `VIRMAN_BLCRKODU` | [`CARI`](04-cari.md#cari) | matches BLKODU * |

## SIPARISHR

Order lines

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
| `KPB_IND_FIYAT` | double precision |  | Discounted price (local currency) |
| `KPB_ARA_TUTAR` | double precision |  | Subtotal (local currency) |
| `KPB_IND_TUTAR` | double precision |  | Discounted amount (local currency) |
| `DVZ_FIYATI` | double precision |  | Price (foreign currency) |
| `DVZ_KDV_HARICFY` | double precision |  | Price excluding VAT (foreign currency) |
| `DVZ_IND_FIYAT` | double precision |  | Discounted price (foreign currency) |
| `DVZ_ARA_TUTAR` | double precision |  | Subtotal (foreign currency) |
| `DVZ_IND_TUTAR` | double precision |  | Discounted amount (foreign currency) |
| `DOVIZ_BIRIMI` | varchar | 4 | Currency |
| `BIRIM_CARPANI` | double precision |  | Unit conversion factor |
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
| `ISK_OZEL` | double precision |  | Special discount |
| `ISK_SNTUTAR_OZEL` | double precision |  | Amount after special discount |
| `ISK_ARATUTAR` | double precision |  | Subtotal after discounts |
| `KDV_ORANI` | double precision |  | VAT rate |
| `KDV_TUTARI` | double precision |  | VAT amount |
| `KPB_TOPLAM_TUTAR` | double precision |  | Total amount (local currency) |
| `KPB_KDVLI_TUTAR` | double precision |  | Amount including VAT (local currency) |
| `DVZ_TOPLAM_TUTAR` | double precision |  | Total amount (foreign currency) |
| `DVZ_KDVLI_TUTAR` | double precision |  | Amount including VAT (foreign currency) |
| `MUH_KODU_GENEL` | varchar | 30 | Ledger account code |
| `OZEL_KODU` | varchar | 20 | Special code |
| `EKBILGI_1` | varchar | 30 | Extra information 1 |
| `EKBILGI_2` | varchar | 30 | Extra information 2 |
| `EKBILGI_3` | varchar | 30 | Extra information 3 |
| `EKBILGI_4` | varchar | 30 | Extra information 4 |
| `ISK_SNTUTAR_STOK` | double precision |  | Amount after item discount |
| `PAZ_PERSONEL` | varchar | 40 | Salesperson |
| `PAZ_PERS_BLKODU` | bigint |  | Record number of the salesperson |
| `PAZ_URUN_TUTARI` | double precision |  | Commission amount by product |
| `PAZ_URUN_ORANI` | double precision |  | Commission rate by product |
| `PAZ_ISC_ORANI` | double precision |  | Labour commission rate |
| `PAZ_ISC_TUTARI` | double precision |  | Labour commission amount |
| `BARKODU` | varchar | 100 | Barcode |
| `VADE_GUNU` | smallint |  | Payment term in days |
| `BLHZMKODU` | bigint |  | Number of the linked record (`HIZMET.BLKODU`) |
| `BIRIMLER` | blob |  | Unit details |
| `KPBDVZ` | smallint |  | Whether the document is in local or foreign currency |
| `ANA_STOKKODU` | varchar | 30 | Main item code |
| `ISK_TUTAR_CARI_DVZ` | double precision |  | Account discount amount (foreign currency) |
| `ISK_SNTUTAR_CARI_DVZ` | double precision |  | Amount after account discount (foreign currency) |
| `ISK_TUTAR_1_DVZ` | double precision |  | Discount amount 1 (foreign currency) |
| `ISK_SNTUTAR_1_DVZ` | double precision |  | Amount after discount 1 (foreign currency) |
| `ISK_TUTAR_2_DVZ` | double precision |  | Discount amount 2 (foreign currency) |
| `ISK_SNTUTAR_2_DVZ` | double precision |  | Amount after discount 2 (foreign currency) |
| `ISK_TUTAR_3_DVZ` | double precision |  | Discount amount 3 (foreign currency) |
| `ISK_SNTUTAR_3_DVZ` | double precision |  | Amount after discount 3 (foreign currency) |
| `ISK_TUTAR_STOK_DVZ` | double precision |  | Item discount amount (foreign currency) |
| `ISK_OZEL_DVZ` | double precision |  | Special discount (foreign currency) |
| `ISK_SNTUTAR_OZEL_DVZ` | double precision |  | Amount after special discount (foreign currency) |
| `ISK_SNTUTAR_STOK_DVZ` | double precision |  | Amount after item discount (foreign currency) |
| `DEPO_ADI` | varchar | 30 | Warehouse name |
| `MIKTARI_TESLIM` | double precision |  | Quantity delivered |
| `MIKTARI_IPTAL` | double precision |  | Quantity cancelled |
| `MIKTARI_KALAN` | double precision |  | Quantity remaining |
| `ASORTI_HRK` | smallint |  | Is an assortment movement? |
| `ASORTI_MIKTARI` | double precision |  | Assortment quantity |
| `KDV_DURUMU` | smallint |  | VAT status (included or excluded) |
| `SIRA_NO` | smallint |  | Line number |
| `BLMRPEMIRKODU` | bigint |  | Number of the linked record (`MRP_EMIRLERI.BLKODU`) |
| `PAZ_ISC_TUTARI_DVZ` | double precision |  | Labour commission amount (foreign currency) |
| `PAZ_URUN_TUTARI_DVZ` | double precision |  | Commission amount by product (foreign currency) |
| `DOVIZ_ALIS` | double precision |  | Buying rate at document time |
| `DOVIZ_SATIS` | double precision |  | Selling rate at document time |
| `KPB_FIYATI_2` | double precision |  | Price 2 (local currency) |
| `SERINO_KULLAN` | smallint |  | Uses serial numbers? |
| `STOK_ADI_YD` | varchar | 250 | Item name in a foreign language |
| `EK_DETAY_TUTARI` | double precision |  | Additional detail amount |
| `EK_DETAY_HESABI` | varchar | 4 | Additional detail account |
| `DVZ_FIYATI_2` | double precision |  | Price 2 (foreign currency) |
| `OFFLINE_GUID` | varchar | 40 | Offline synchronisation ID |
| `STOK_BLOKE` | smallint |  | Block the stock? |
| `BLITHALATKODU` | bigint |  | Number of the linked record (`ITHALAT.BLKODU`) |
| `GENEL_BLOB` | blob |  | Extra data (binary) |
| `TEVKIFAT_ORANI_1` | smallint |  | VAT withholding rate numerator |
| `TEVKIFAT_ORANI_2` | smallint |  | VAT withholding rate denominator |
| `TEVKIFAT_KODU` | varchar | 4 | VAT withholding code |
| `VARYANT_KODU` | varchar | 50 | Variant code |
| `VARYANT_ACIKLAMA` | varchar | 200 | Variant description |
| `PAZ_URUN_BF` | double precision |  | Salesperson unit price of the product |
| `BLEKOZELLIK_KODU` | bigint |  | Number of the extra attribute record |
| `BLBURTKODU` | bigint |  | Number of the linked record (`BASIT_URETIM.BLKODU`) |
| `DEPOZITO_BLSTKODU` | bigint |  | Number of the linked record (`STOK.BLKODU`) |
| `DEPOZITO_BLMASTERKODU` | bigint |  | Number of the main line the deposit belongs to |
| `BLPAKETKODU` | bigint |  | Number of the linked record (`STOK_PAKET.BLKODU`) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLMASKODU` | [`SIPARIS`](#siparis) | matches BLKODU |
| `BLSTKODU` | [`STOK`](01-stok-kart.md#stok) | matches BLKODU |
| `BLHZMKODU` | [`HIZMET`](01-stok-kart.md#hizmet) | matches BLKODU |
| `BLMRPEMIRKODU` | [`MRP_EMIRLERI`](12-uretim.md#mrp_emirleri) | matches BLKODU |
| `BLITHALATKODU` | [`ITHALAT`](14-ithalat.md#ithalat) | matches BLKODU |
| `DEPOZITO_BLSTKODU` | [`STOK`](01-stok-kart.md#stok) | matches BLKODU * |
| `BLPAKETKODU` | [`STOK_PAKET`](01-stok-kart.md#stok_paket) | matches BLKODU * |
| `BLBURTKODU` | [`BASIT_URETIM`](12-uretim.md#basit_uretim) | matches BLKODU * |

## SIPARIS_TESLIM_DETAY

Delivery links between orders and invoices or delivery notes

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `MODUL` | varchar | 10 | Module |
| `BLMASKODU` | bigint |  | Number of the parent record |
| `SIPHRBLKODU` | bigint |  | Number of the order line |
| `BLSPKODU` | bigint |  | Number of the linked record (`SIPARIS.BLKODU`) |
| `MIKTARI` | double precision |  | Quantity |
| `AKTIF` | smallint |  | Is active? (1 active, 0 inactive) |
| `BLSTKODU` | bigint |  | Number of the linked record (`STOK.BLKODU`) |
| `EK_MODUL` | varchar | 10 | Additional module |
| `OFFLINE_GUID` | varchar | 40 | Offline synchronisation ID |
| `BLHRKODU` | bigint |  | Number of the linked transaction line |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLMASKODU` | [`SIPARIS`](#siparis) | matches BLKODU * |
| `BLSPKODU` | [`SIPARIS`](#siparis) | matches BLKODU |
| `BLSTKODU` | [`STOK`](01-stok-kart.md#stok) | matches BLKODU |

## SIPARIS_DURUM_TANIM

Order status definitions

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `KODU` | smallint |  | Code |
| `TANIMI` | varchar | 30 | Definition |
| `VARSAYILAN` | smallint |  | Is the default? |
| `RENK_KODU` | integer |  | Colour code |
| `ACIKLAMA` | varchar | 100 | Description |
| `SIRALAMA` | smallint |  | Sort order |
| `BLOKE` | smallint |  | Is blocked? |
| `TERMIN` | smallint |  | Due date |
| `ONAY_TARIHI_KONTROL` | smallint |  | Approval date check |
| `YETKI_KULLANIM_ALINAN` | blob |  | Permission to use on incoming documents |
| `YETKI_KULLANIM_VERILEN` | blob |  | Permission to use on outgoing documents |
| `NOTIFY_ALINAN` | smallint |  | Notification option for incoming documents |
| `NOTIFY_VERILEN` | smallint |  | Notification option for outgoing documents |
| `YETKI_NOTIFY_ALINAN` | blob |  | Who is notified for incoming documents |
| `YETKI_NOTIFY_VERILEN` | blob |  | Who is notified for outgoing documents |
| `TESLIM_RAPORU_ALINAN` | smallint |  | Delivery report option for incoming orders |
| `TESLIM_RAPORU_VERILEN` | smallint |  | Delivery report option for outgoing orders |
| `MUHASEBE_ALINAN` | smallint |  | Ledger option for incoming documents |
| `MUHASEBE_VERILEN` | smallint |  | Ledger option for outgoing documents |

## SIPARIS_KDV

Order totals by VAT rate

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `BLMASKODU` | bigint |  | Number of the parent record |
| `KDV_ORANI` | double precision |  | VAT rate |
| `KDV_MATRAHI` | double precision |  | VAT tax base |
| `KDV_TUTARI` | double precision |  | VAT amount |
| `SON_KDV` | double precision |  | Last VAT |
| `TEVKIFAT_TUTARI` | double precision |  | VAT withholding amount |
| `TEVKIFAT_ORANI_1` | smallint |  | VAT withholding rate numerator |
| `TEVKIFAT_ORANI_2` | smallint |  | VAT withholding rate denominator |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLMASKODU` | [`SIPARIS`](#siparis) | matches BLKODU * |

## SIPARIS_KUR

Exchange rates used on an order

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
| `BLMASKODU` | [`SIPARIS`](#siparis) | matches BLKODU * |

## SIPARIS_SERINO

Serial numbers of an order line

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
| `BLSPKODU` | bigint |  | Number of the linked record (`SIPARIS.BLKODU`) |
| `MIKTARI` | double precision |  | Quantity |
| `SON_KULLANMA_TARIHI` | timestamp |  | Expiry date |
| `URETIM_TARIHI` | timestamp |  | Production date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLMASKODU` | [`SIPARIS`](#siparis) | matches BLKODU * |
| `BLSTKODU` | [`STOK`](01-stok-kart.md#stok) | matches BLKODU |
| `BLSPKODU` | [`SIPARIS`](#siparis) | matches BLKODU |

## SIPARISHR_URETIM_DETAY

Production details of an order line

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `BLSPKODU` | bigint |  | Number of the linked record (`SIPARIS.BLKODU`) |
| `BLSHKODU` | bigint |  | Number of the linked record (`STOKHR.BLKODU`) |
| `URETIM_MODUL` | varchar | 30 | Production module |
| `MIKTARI` | double precision |  | Quantity |
| `BLURTKODU` | bigint |  | Number of the production record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLSPKODU` | [`SIPARIS`](#siparis) | matches BLKODU |
| `BLSHKODU` | [`STOKHR`](02-stok-hareket.md#stokhr) | matches BLKODU |

## TEKLIF

Quotation headers

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `TEKLIF_TURU` | smallint |  | Quotation type |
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
| `TEKLIF_NO` | varchar | 30 | Quotation number |
| `TARIHI` | timestamp |  | Date |
| `GRUBU` | varchar | 35 | Main group |
| `ACIKLAMA` | varchar | 100 | Description |
| `KDV_DURUMU` | smallint |  | VAT status (included or excluded) |
| `KDV_ORANI` | double precision |  | VAT rate |
| `EKBILGI_1` | varchar | 50 | Extra information 1 |
| `EKBILGI_2` | varchar | 50 | Extra information 2 |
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
| `DOVIZ_KULLAN` | smallint |  | Uses foreign currency? |
| `DOVIZ_BIRIMI` | varchar | 4 | Currency |
| `PAZ_DURUMU` | smallint |  | Sales commission status |
| `PAZ_PERSONEL` | varchar | 40 | Salesperson |
| `PAZ_PERS_BLKODU` | double precision |  | Record number of the salesperson |
| `PAZ_URUN_TUTARI` | double precision |  | Commission amount by product |
| `PAZ_URUN_ORANI` | double precision |  | Commission rate by product |
| `PAZ_ISC_ORANI` | double precision |  | Labour commission rate |
| `PAZ_ISC_TUTARI` | double precision |  | Labour commission amount |
| `TOPLAM_ALT_KPB` | double precision |  | Lower total (local currency) |
| `TOPLAM_ISK_KPB` | double precision |  | Total discount (local currency) |
| `TOPLAM_ARA_KPB` | double precision |  | Subtotal (local currency) |
| `YUVARLAMA_KPB` | double precision |  | Rounding (local currency) |
| `TOPLAM_KDV_KPB` | double precision |  | Total VAT (local currency) |
| `TOPLAM_GENEL_KPB` | double precision |  | Grand total (local currency) |
| `MIKTAR1_TOPLAM` | double precision |  | Quantity 1 total |
| `MIKTAR2_TOPLAM` | double precision |  | Quantity in the second unit total |
| `TOPLAM_ALT_DVZ` | double precision |  | Lower total (foreign currency) |
| `TOPLAM_ISK_DVZ` | double precision |  | Total discount (foreign currency) |
| `TOPLAM_ARA_DVZ` | double precision |  | Subtotal (foreign currency) |
| `YUVARLAMA_DVZ` | double precision |  | Rounding (foreign currency) |
| `TOPLAM_KDV_DVZ` | double precision |  | Total VAT (foreign currency) |
| `TOPLAM_GENEL_DVZ` | double precision |  | Grand total (foreign currency) |
| `TOPLAM_ISK_STOK` | double precision |  | Total item discounts |
| `TOPLAM_ISK_FAT` | double precision |  | Total bottom discount of the invoice |
| `TOPLAM_ISK_YUZDESI` | double precision |  | Total discount percentage |
| `DEGISTIRME_TARIHI` | timestamp |  | Last change time |
| `KAYDEDEN` | varchar | 20 | User who created the record |
| `DEGISTIREN` | varchar | 20 | User who last changed the record |
| `SILINDI` | smallint |  | Is deleted? Filter with `SILINDI = 0` in reports |
| `TEKLIF_DURUMU` | smallint |  | Quotation status |
| `TEKLIF_SURESI` | smallint |  | Quotation duration |
| `GECERLILIK_TARIHI` | timestamp |  | Valid until |
| `ONAY_TARIHI` | timestamp |  | Approval date |
| `KPBDVZ` | smallint |  | Whether the document is in local or foreign currency |
| `MUH_EVRAK_NO` | varchar | 30 | Ledger document number |
| `SEVK_ADRESI` | varchar | 250 | Shipping address |
| `SEVK_ILI` | varchar | 25 | Shipping province |
| `SEVK_ILCESI` | varchar | 25 | Shipping district |
| `STOK_BLOKE` | smallint |  | Block the stock? |
| `BLFIRSATKODU` | double precision |  | Number of the linked record (`FIRSAT.BLKODU`) |
| `ACIKLAMA_2` | blob |  | Description 2 |
| `SUBE_KODU` | varchar | 30 | Branch code |
| `ULKESI` | varchar | 25 | Country |
| `SEVK_ULKESI` | varchar | 25 | Shipping country |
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
| `PAZ_URUN_TUTARI_DVZ` | double precision |  | Commission amount by product (foreign currency) |
| `PAZ_ISC_TUTARI_DVZ` | double precision |  | Labour commission amount (foreign currency) |
| `OFFLINE_DURUM` | smallint |  | Offline synchronisation status |
| `YUVARLAMA_KULLAN` | smallint |  | Uses rounding? |
| `CEP_TEL` | varchar | 20 | Mobile phone |
| `KAYIT_TARIHI` | timestamp |  | Creation time |
| `VADE_GUNU` | integer |  | Payment term in days |
| `OFFLINE_GUID` | varchar | 40 | Offline synchronisation ID |
| `SEVK_TANIMI` | varchar | 30 | Shipping definition |
| `SEVK_YETKILISI` | varchar | 101 | Shipping contact person |
| `SEVK_TEL` | varchar | 20 | Shipping phone |
| `BELGE_ONAY_DURUMU` | smallint |  | Document approval status |
| `BELGE_ONAY_KULLANICI` | varchar | 200 | User who approved the document |
| `TEVKIFAT_TUTARI_DVZ` | double precision |  | VAT withholding amount (foreign currency) |
| `TEVKIFAT_TUTARI_KPB` | double precision |  | VAT withholding amount (local currency) |
| `TEVKIFAT_LIMIT_KULLAN` | smallint |  | Apply the VAT withholding threshold? |
| `HESAPLANAN_KDV_KPB` | double precision |  | Calculated VAT (local currency) |
| `HESAPLANAN_KDV_DVZ` | double precision |  | Calculated VAT (foreign currency) |
| `MUH_EVRAK_TARIHI` | timestamp |  | Ledger document date |
| `TEKLIF_BILGISI` | blob |  | Quotation data |
| `E_ID` | varchar | 32 | Electronic quotation identifier |
| `E_CEVAP_TARIHI` | timestamp |  | Date of the electronic reply |
| `E_CEVAP_HAZIRLAYAN` | varchar | 40 | Person who prepared the electronic reply |
| `SEVK_BLKODU` | bigint |  | Number of the record the shipping data comes from |
| `OZELALANTANIM_4` | varchar | 40 | Custom field 4 * |
| `OZELALANTANIM_6` | varchar | 40 | Custom field 6 * |
| `OZELALANTANIM_8` | varchar | 40 | Custom field 8 * |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLCRKODU` | [`CARI`](04-cari.md#cari) | matches BLKODU |
| `BLFIRSATKODU` | [`FIRSAT`](05-crm.md#firsat) | matches BLKODU |

## TEKLIFHR

Quotation lines

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `BLTKKODU` | bigint |  | Number of the linked record (`TEKLIF.BLKODU`) |
| `BLSTKODU` | bigint |  | Number of the linked record (`STOK.BLKODU`) |
| `STOKKODU` | varchar | 30 | Item code |
| `STOK_ADI` | varchar | 250 | Item name |
| `BIRIMI` | varchar | 15 | Unit |
| `BIRIMI_2` | varchar | 15 | Second unit |
| `MIKTARI` | double precision |  | Quantity |
| `MIKTARI_2` | double precision |  | Quantity in the second unit |
| `KPB_FIYATI` | double precision |  | Price (local currency) |
| `KPB_KDV_HARICFY` | double precision |  | Price excluding VAT (local currency) |
| `KPB_IND_FIYAT` | double precision |  | Discounted price (local currency) |
| `KPB_ARA_TUTAR` | double precision |  | Subtotal (local currency) |
| `KPB_IND_TUTAR` | double precision |  | Discounted amount (local currency) |
| `DVZ_FIYATI` | double precision |  | Price (foreign currency) |
| `DVZ_KDV_HARICFY` | double precision |  | Price excluding VAT (foreign currency) |
| `DVZ_IND_FIYAT` | double precision |  | Discounted price (foreign currency) |
| `DVZ_ARA_TUTAR` | double precision |  | Subtotal (foreign currency) |
| `DVZ_IND_TUTAR` | double precision |  | Discounted amount (foreign currency) |
| `DOVIZ_BIRIMI` | varchar | 4 | Currency |
| `BIRIM_CARPANI` | double precision |  | Unit conversion factor |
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
| `ISK_OZEL` | double precision |  | Special discount |
| `ISK_SNTUTAR_OZEL` | double precision |  | Amount after special discount |
| `ISK_ARATUTAR` | double precision |  | Subtotal after discounts |
| `KDV_ORANI` | double precision |  | VAT rate |
| `KDV_TUTARI` | double precision |  | VAT amount |
| `KPB_TOPLAM_TUTAR` | double precision |  | Total amount (local currency) |
| `KPB_KDVLI_TUTAR` | double precision |  | Amount including VAT (local currency) |
| `DVZ_TOPLAM_TUTAR` | double precision |  | Total amount (foreign currency) |
| `DVZ_KDVLI_TUTAR` | double precision |  | Amount including VAT (foreign currency) |
| `OZEL_KODU` | varchar | 20 | Special code |
| `EKBILGI_1` | varchar | 30 | Extra information 1 |
| `EKBILGI_2` | varchar | 30 | Extra information 2 |
| `EKBILGI_3` | varchar | 30 | Extra information 3 |
| `EKBILGI_4` | varchar | 30 | Extra information 4 |
| `ISK_SNTUTAR_STOK` | double precision |  | Amount after item discount |
| `PAZ_PERSONEL` | varchar | 40 | Salesperson |
| `PAZ_PERS_BLKODU` | bigint |  | Record number of the salesperson |
| `PAZ_URUN_TUTARI` | double precision |  | Commission amount by product |
| `PAZ_URUN_ORANI` | double precision |  | Commission rate by product |
| `PAZ_ISC_ORANI` | double precision |  | Labour commission rate |
| `PAZ_ISC_TUTARI` | double precision |  | Labour commission amount |
| `BARKODU` | varchar | 100 | Barcode |
| `BLHZMKODU` | bigint |  | Number of the linked record (`HIZMET.BLKODU`) |
| `MUH_KODU_GENEL` | varchar | 30 | Ledger account code |
| `BIRIMLER` | blob |  | Unit details |
| `KPBDVZ` | smallint |  | Whether the document is in local or foreign currency |
| `ANA_STOKKODU` | varchar | 30 | Main item code |
| `ISK_TUTAR_CARI_DVZ` | double precision |  | Account discount amount (foreign currency) |
| `ISK_SNTUTAR_CARI_DVZ` | double precision |  | Amount after account discount (foreign currency) |
| `ISK_TUTAR_1_DVZ` | double precision |  | Discount amount 1 (foreign currency) |
| `ISK_SNTUTAR_1_DVZ` | double precision |  | Amount after discount 1 (foreign currency) |
| `ISK_TUTAR_2_DVZ` | double precision |  | Discount amount 2 (foreign currency) |
| `ISK_SNTUTAR_2_DVZ` | double precision |  | Amount after discount 2 (foreign currency) |
| `ISK_TUTAR_3_DVZ` | double precision |  | Discount amount 3 (foreign currency) |
| `ISK_SNTUTAR_3_DVZ` | double precision |  | Amount after discount 3 (foreign currency) |
| `ISK_TUTAR_STOK_DVZ` | double precision |  | Item discount amount (foreign currency) |
| `ISK_OZEL_DVZ` | double precision |  | Special discount (foreign currency) |
| `ISK_SNTUTAR_OZEL_DVZ` | double precision |  | Amount after special discount (foreign currency) |
| `ISK_SNTUTAR_STOK_DVZ` | double precision |  | Amount after item discount (foreign currency) |
| `DEPO_ADI` | varchar | 30 | Warehouse name |
| `ASORTI_HRK` | smallint |  | Is an assortment movement? |
| `ASORTI_MIKTARI` | double precision |  | Assortment quantity |
| `KDV_DURUMU` | smallint |  | VAT status (included or excluded) |
| `SIRA_NO` | smallint |  | Line number |
| `PAZ_ISC_TUTARI_DVZ` | double precision |  | Labour commission amount (foreign currency) |
| `PAZ_URUN_TUTARI_DVZ` | double precision |  | Commission amount by product (foreign currency) |
| `DOVIZ_ALIS` | double precision |  | Buying rate at document time |
| `DOVIZ_SATIS` | double precision |  | Selling rate at document time |
| `KPB_FIYATI_2` | double precision |  | Price 2 (local currency) |
| `STOK_ADI_YD` | varchar | 250 | Item name in a foreign language |
| `EK_DETAY_TUTARI` | double precision |  | Additional detail amount |
| `EK_DETAY_HESABI` | varchar | 4 | Additional detail account |
| `DVZ_FIYATI_2` | double precision |  | Price 2 (foreign currency) |
| `GENEL_BLOB` | blob |  | Extra data (binary) |
| `TEVKIFAT_ORANI_1` | smallint |  | VAT withholding rate numerator |
| `TEVKIFAT_ORANI_2` | smallint |  | VAT withholding rate denominator |
| `TEVKIFAT_KODU` | varchar | 4 | VAT withholding code |
| `VARYANT_KODU` | varchar | 50 | Variant code |
| `VARYANT_ACIKLAMA` | varchar | 200 | Variant description |
| `PAZ_URUN_BF` | double precision |  | Salesperson unit price of the product |
| `BLEKOZELLIK_KODU` | bigint |  | Number of the extra attribute record |
| `ETK_TESLIM_SURESI` | integer |  | Delivery time |
| `ETK_VADE_GUNU` | integer |  | Payment term in days |
| `ETK_BLSPKODU` | bigint |  | Number of the linked record (`SIPARIS.BLKODU`) |
| `DEPOZITO_BLSTKODU` | bigint |  | Number of the linked record (`STOK.BLKODU`) |
| `DEPOZITO_BLMASTERKODU` | bigint |  | Number of the main line the deposit belongs to |
| `BLPAKETKODU` | bigint |  | Number of the linked record (`STOK_PAKET.BLKODU`) |
| `OZELALANTANIM_13` | integer |  | Custom field 13 * |
| `OZELALANTANIM_14` | integer |  | Custom field 14 * |
| `OZELALANTANIM_15` | integer |  | Custom field 15 * |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLTKKODU` | [`TEKLIF`](#teklif) | matches BLKODU |
| `BLSTKODU` | [`STOK`](01-stok-kart.md#stok) | matches BLKODU |
| `BLHZMKODU` | [`HIZMET`](01-stok-kart.md#hizmet) | matches BLKODU |
| `ETK_BLSPKODU` | [`SIPARIS`](#siparis) | matches BLKODU * |
| `DEPOZITO_BLSTKODU` | [`STOK`](01-stok-kart.md#stok) | matches BLKODU * |
| `BLPAKETKODU` | [`STOK_PAKET`](01-stok-kart.md#stok_paket) | matches BLKODU * |

## TEKLIF_BILGI

Extra details of a quotation

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | double precision |  | Record number (primary key) |
| `BLTKKODU` | double precision |  | Number of the linked record (`TEKLIF.BLKODU`) |
| `BILGI` | varchar | 100 | Information |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLTKKODU` | [`TEKLIF`](#teklif) | matches BLKODU |

## TEKLIF_DURUM_TANIM

Quotation status definitions

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `KODU` | smallint |  | Code |
| `TANIMI` | varchar | 30 | Definition |
| `VARSAYILAN` | smallint |  | Is the default? |
| `RENK_KODU` | integer |  | Colour code |
| `ACIKLAMA` | varchar | 100 | Description |
| `SIRALAMA` | smallint |  | Sort order |
| `BLOKE` | smallint |  | Is blocked? |
| `ONAY_TARIHI_KONTROL` | smallint |  | Approval date check |
| `YETKI_KULLANIM_ALINAN` | blob |  | Permission to use on incoming documents |
| `YETKI_KULLANIM_VERILEN` | blob |  | Permission to use on outgoing documents |
| `NOTIFY_ALINAN` | smallint |  | Notification option for incoming documents |
| `NOTIFY_VERILEN` | smallint |  | Notification option for outgoing documents |
| `YETKI_NOTIFY_ALINAN` | blob |  | Who is notified for incoming documents |
| `YETKI_NOTIFY_VERILEN` | blob |  | Who is notified for outgoing documents |
| `MUHASEBE_ALINAN` | smallint |  | Ledger option for incoming documents |
| `MUHASEBE_VERILEN` | smallint |  | Ledger option for outgoing documents |

## TEKLIF_KDV

Quotation totals by VAT rate

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | double precision |  | Record number (primary key) |
| `BLTKKODU` | double precision |  | Number of the linked record (`TEKLIF.BLKODU`) |
| `KDV_ORANI` | double precision |  | VAT rate |
| `KDV_MATRAHI` | double precision |  | VAT tax base |
| `KDV_TUTARI` | double precision |  | VAT amount |
| `SON_KDV` | double precision |  | Last VAT |
| `TEVKIFAT_TUTARI` | double precision |  | VAT withholding amount |
| `TEVKIFAT_ORANI_1` | smallint |  | VAT withholding rate numerator |
| `TEVKIFAT_ORANI_2` | smallint |  | VAT withholding rate denominator |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLTKKODU` | [`TEKLIF`](#teklif) | matches BLKODU |

## TEKLIF_KUR

Exchange rates used on a quotation

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | double precision |  | Record number (primary key) |
| `BLTKKODU` | double precision |  | Number of the linked record (`TEKLIF.BLKODU`) |
| `DOVIZ_BIRIMI` | varchar | 4 | Currency |
| `DOVIZ_ALIS` | double precision |  | Buying rate at document time |
| `DOVIZ_SATIS` | double precision |  | Selling rate at document time |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLTKKODU` | [`TEKLIF`](#teklif) | matches BLKODU |

## TEKLIF_ODEME

Payment plan of a quotation

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | double precision |  | Record number (primary key) |
| `BLTKKODU` | double precision |  | Number of the linked record (`TEKLIF.BLKODU`) |
| `VADESI` | timestamp |  | Due date |
| `TURU` | varchar | 15 | Type |
| `KPB_FIYATI` | double precision |  | Price (local currency) |
| `DVZ_FIYATI` | double precision |  | Price (foreign currency) |
| `DOVIZ_BIRIMI` | varchar | 4 | Currency |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLTKKODU` | [`TEKLIF`](#teklif) | matches BLKODU |
