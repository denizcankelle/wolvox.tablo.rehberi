# Delivery Notes and Shipping

[← Home](../README.md) · [Türkçe](../../moduller/08-irsaliye.md) · 10 tables

| Table | Description |
|---|---|
| [`IRSALIYE`](#irsaliye) | Delivery note headers |
| [`IRSALIYEHR`](#irsaliyehr) | Delivery note lines |
| [`IRSALIYE_KDV`](#irsaliye_kdv) | Delivery note totals by VAT rate |
| [`IRSALIYE_KUR`](#irsaliye_kur) | Exchange rates used on a delivery note |
| [`IRSALIYE_SERINO`](#irsaliye_serino) | Serial numbers of a delivery note line |
| [`IRSALIYE_DISMODUL`](#irsaliye_dismodul) | External module links of a delivery note |
| [`SEVKIYAT`](#sevkiyat) | Shipments |
| [`SEVKIYAT_DETAY`](#sevkiyat_detay) | Lines of a shipment |
| [`SEVKIYAT_SAYIM`](#sevkiyat_sayim) | Shipment count records |
| [`CEKI_LISTESI`](#ceki_listesi) | Packing list (parcels and weights) |

## IRSALIYE

Delivery note headers

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `IRSALIYE_DURUMU` | smallint |  | Delivery note status |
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
| `KUL_STOK_FIYATI` | smallint |  | Item price to use |
| `IRSALIYE_NO` | varchar | 30 | Delivery note number |
| `TARIHI` | timestamp |  | Date |
| `VADESI` | timestamp |  | Due date |
| `FATURA_TARIHI` | timestamp |  | Invoice date |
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
| `CARIHRK_ISLE` | smallint |  | Create an account movement? (1 yes, 0 no) |
| `STOKHRK_ISLE` | smallint |  | Create a stock movement? (1 yes, 0 no) |
| `DOVIZ_KULLAN` | smallint |  | Uses foreign currency? |
| `DOVIZ_BIRIMI` | varchar | 4 | Currency |
| `KPBDVZ_CARI` | smallint |  | Whether to post the account movement in local or foreign currency |
| `DVZ_HSISLE_STOK` | smallint |  | Amount to post to the item account (foreign currency) |
| `DVZ_HSISLE_CARI` | smallint |  | Amount to post to the customer or vendor account (foreign currency) |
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
| `IRSALIYE_KESILDI` | smallint |  | Has the delivery note been issued? |
| `TOPLAM_ISK_STOK` | double precision |  | Total item discounts |
| `TOPLAM_ISK_FAT` | double precision |  | Total bottom discount of the invoice |
| `TOPLAM_ISK_YUZDESI` | double precision |  | Total discount percentage |
| `DEGISTIRME_TARIHI` | timestamp |  | Last change time |
| `KAYDEDEN` | varchar | 20 | User who created the record |
| `DEGISTIREN` | varchar | 20 | User who last changed the record |
| `VADE_DURUMU` | smallint |  | Term status |
| `ORTALAMA_VADE` | smallint |  | Average term |
| `FATURALANDI` | smallint |  | Has it been invoiced? |
| `IPTAL` | smallint |  | Is cancelled? |
| `SILINDI` | smallint |  | Is deleted? Filter with `SILINDI = 0` in reports |
| `FATURA_NO` | varchar | 30 | Invoice number |
| `BLFIRSATKODU` | bigint |  | Number of the linked record (`FIRSAT.BLKODU`) |
| `ACIKLAMA_2` | blob |  | Description 2 |
| `SUBE_KODU` | varchar | 30 | Branch code |
| `ULKESI` | varchar | 25 | Country |
| `SEVK_ULKESI` | varchar | 25 | Shipping country |
| `TRS_KAYNAK_SUBE` | varchar | 30 | Source branch of the transfer |
| `TRS_KAYNAK_DEPO` | varchar | 30 | Source warehouse of the transfer |
| `TRS_HEDEF_SUBE` | varchar | 30 | Target branch of the transfer |
| `TRS_HEDEF_DEPO` | varchar | 30 | Target warehouse of the transfer |
| `TRS_HEDEF_DURUMU` | smallint |  | Status of the transfer at the target warehouse |
| `TRS_HEDEF_TARIHI` | timestamp |  | Date the transfer reached the target warehouse |
| `GM_ENTEGRASYON` | smallint |  | General ledger transfer information |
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
| `SOURCE_APP` | varchar | 20 | Application that created the record |
| `YUVARLAMA_KULLAN` | smallint |  | Uses rounding? |
| `CEP_TEL` | varchar | 20 | Mobile phone |
| `KAYIT_TARIHI` | timestamp |  | Creation time |
| `KARGO_FIRMASI` | varchar | 20 | Cargo company |
| `KARGO_NO` | varchar | 20 | Cargo number |
| `SEVK_TANIMI` | varchar | 30 | Shipping definition |
| `SEVK_YETKILISI` | varchar | 101 | Shipping contact person |
| `SEVK_TEL` | varchar | 20 | Shipping phone |
| `FATURALANACAK` | smallint |  | Will it be invoiced? |
| `EFATURA_ETICARET` | smallint |  | Is an online sale? |
| `EFATURA_SITE_ADI` | varchar | 100 | Web site of the sale |
| `EFATURA_TFIRMA_VKN` | varchar | 11 | Tax number of the carrier |
| `EFATURA_TFIRMA_ADI` | varchar | 250 | Name of the carrier |
| `OFFLINE_GUID` | varchar | 40 | Offline synchronisation ID |
| `IRSALIYE_SERI` | varchar | 10 | Delivery note series |
| `KARGO_TARIHI` | timestamp |  | Cargo date |
| `IRSALIYE_TIPI` | smallint |  | Delivery note type |
| `EK_MALIYET_KPB` | double precision |  | Additional cost (local currency) |
| `EK_MALIYET_DVZ` | double precision |  | Additional cost (foreign currency) |
| `EIRSALIYE_DURUM` | smallint |  | E-delivery note sending status |
| `EIRSALIYE_GIB_DURUM` | smallint |  | E-delivery note response code of the tax authority |
| `EIRSALIYE_IRSALIYENO` | varchar | 16 | E-delivery note number |
| `EIRSALIYE_GOND_TARIHI` | timestamp |  | E-delivery note sending date |
| `EIRSALIYE_GUID` | varchar | 60 | Unique ID of the e-delivery note |
| `EIRSALIYE_KULLAN` | smallint |  | Uses e-delivery note? |
| `EIRSALIYE_SENARYO` | smallint |  | E-delivery note scenario |
| `EIRSALIYE_TIPI` | varchar | 15 | E-delivery note type |
| `EIRSALIYE_POSTA_KUTUSU` | varchar | 100 | E-delivery note mailbox alias |
| `EIRSALIYE_ACIKLAMA` | varchar | 100 | E-delivery note description |
| `EFATURA_ODEME_TURU` | varchar | 4 | Payment type of the online sale |
| `EFATURA_ODEME_TURU_DIGER` | varchar | 50 | Other payment type note |
| `EFATURA_ARACI_FIRMA` | varchar | 75 | Payment intermediary |
| `E_MAIL` | varchar | 60 | E-mail |
| `KARGO_TICARI_UNVANI` | varchar | 250 | Cargo company name |
| `KARGO_VERGI_NO` | varchar | 20 | Cargo company tax number |
| `SOFOR_ADI_SOYADI` | varchar | 101 | Driver's full name |
| `SOFOR_TC_KIMLIK_NO` | varchar | 11 | Driver's national ID number |
| `SOFOR_ARAC_PLAKA` | varchar | 10 | Vehicle plate |
| `DORSE_PLAKA` | varchar | 10 | Trailer plate |
| `SEVK_POSTA_KODU` | varchar | 10 | Shipping postcode |
| `OTO_GONDERIM_HATA` | varchar | 500 | Automatic sending error |
| `TEVKIFAT_TUTARI_DVZ` | double precision |  | VAT withholding amount (foreign currency) |
| `TEVKIFAT_TUTARI_KPB` | double precision |  | VAT withholding amount (local currency) |
| `TEVKIFAT_LIMIT_KULLAN` | smallint |  | Apply the VAT withholding threshold? |
| `HESAPLANAN_KDV_KPB` | double precision |  | Calculated VAT (local currency) |
| `HESAPLANAN_KDV_DVZ` | double precision |  | Calculated VAT (foreign currency) |
| `ENTEGRATOR` | smallint |  | E-document service provider |
| `TRS_KAYNAK_PERSONEL` | varchar | 40 | Employee handing over the transfer |
| `TRS_HEDEF_PERSONEL` | varchar | 40 | Employee receiving the transfer |
| `SEVK_BLKODU` | bigint |  | Number of the linked record; the target table is not certain |
| `IRSALIYE_NO_ERP` | varchar | 30 | Dispatch note number in the program |
| `EIRSALIYE_MAPCODE` | varchar | 30 | e-Dispatch mapping code |
| `EIRSALIYE_SABLONKODU` | varchar | 20 | e-Dispatch template code |
| `EIRSALIYE_TFIRMA_VKN` | varchar | 11 | Tax number of the carrier |
| `EIRSALIYE_TFIRMA_TICARI_UNVANI` | varchar | 250 | Trade name of the carrier |
| `EIRSALIYE_MAILGOND` | smallint |  | Status of sending the e-Dispatch by email |
| `VIRMAN_BLCRKODU` | bigint |  | Number of the linked record (`CARI.BLKODU`) |
| `BLSAYACKODU` | bigint |  | Number of the linked record (`FATURAFISSAYAC.BLKODU`) |
| `OZELALANTANIM_10` | varchar | 200 | Custom field 10 * |
| `OTO_EIRSALIYE_GONDERIMI` | smallint |  | Option to send the e-Dispatch automatically |
| `EIRSALIYE_IDIS_SEVKIYATNO` | varchar | 10 | IDIS shipment number on the e-Dispatch |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLCRKODU` | [`CARI`](04-cari.md#cari) | matches BLKODU |
| `BLFIRSATKODU` | [`FIRSAT`](05-crm.md#firsat) | matches BLKODU |
| `VIRMAN_BLCRKODU` | [`CARI`](04-cari.md#cari) | matches BLKODU * |
| `BLSAYACKODU` | [`FATURAFISSAYAC`](06-fatura.md#faturafissayac) | matches BLKODU * |

## IRSALIYEHR

Delivery note lines

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `BLIRKODU` | bigint |  | Number of the linked record (`IRSALIYE.BLKODU`) |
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
| `DEPO_ADI` | varchar | 30 | Warehouse name |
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
| `SIPTESLIM2` | smallint |  | Order delivery link |
| `ASORTI_HRK` | smallint |  | Is an assortment movement? |
| `ASORTI_MIKTARI` | double precision |  | Assortment quantity |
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
| `PAZ_ISC_TUTARI_DVZ` | double precision |  | Labour commission amount (foreign currency) |
| `PAZ_URUN_TUTARI_DVZ` | double precision |  | Commission amount by product (foreign currency) |
| `EVRAK_NO` | varchar | 30 | Document number |
| `DOVIZ_ALIS` | double precision |  | Buying rate at document time |
| `DOVIZ_SATIS` | double precision |  | Selling rate at document time |
| `KPB_FIYATI_2` | double precision |  | Price 2 (local currency) |
| `SERINO_KULLAN` | smallint |  | Uses serial numbers? |
| `DVZ_FIYATI_2` | double precision |  | Price 2 (foreign currency) |
| `OFFLINE_GUID` | varchar | 40 | Offline synchronisation ID |
| `STOK_ADI_YD` | varchar | 250 | Item name in a foreign language |
| `GENEL_BLOB` | blob |  | Extra data (binary) |
| `EK_MALIYET_KPB` | double precision |  | Additional cost (local currency) |
| `EK_MALIYET_DVZ` | double precision |  | Additional cost (foreign currency) |
| `TEVKIFAT_ORANI_1` | smallint |  | VAT withholding rate numerator |
| `TEVKIFAT_ORANI_2` | smallint |  | VAT withholding rate denominator |
| `TEVKIFAT_KODU` | varchar | 4 | VAT withholding code |
| `VARYANT_KODU` | varchar | 50 | Variant code |
| `VARYANT_ACIKLAMA` | varchar | 200 | Variant description |
| `PAZ_URUN_BF` | double precision |  | Salesperson unit price of the product |
| `DEPOZITO_BLSTKODU` | bigint |  | Number of the linked record (`STOK.BLKODU`) |
| `DEPOZITO_BLMASTERKODU` | bigint |  | Number of the linked record; the target table is not certain |
| `BLPAKETKODU` | bigint |  | Number of the linked record (`STOK_PAKET.BLKODU`) |
| `BLTRSTLPKODU` | bigint |  | Number of the linked record; the target table is not certain |
| `EIRSALIYE_IDIS_ETIKETNO` | varchar | 9 | IDIS label number on the e-Dispatch |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLIRKODU` | [`IRSALIYE`](#irsaliye) | matches BLKODU |
| `BLSTKODU` | [`STOK`](01-stok-kart.md#stok) | matches BLKODU |
| `BLHZMKODU` | [`HIZMET`](01-stok-kart.md#hizmet) | matches BLKODU |
| `DEPOZITO_BLSTKODU` | [`STOK`](01-stok-kart.md#stok) | matches BLKODU * |
| `BLPAKETKODU` | [`STOK_PAKET`](01-stok-kart.md#stok_paket) | matches BLKODU * |

## IRSALIYE_KDV

Delivery note totals by VAT rate

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `BLIRKODU` | bigint |  | Number of the linked record (`IRSALIYE.BLKODU`) |
| `KDV_ORANI` | double precision |  | VAT rate |
| `KDV_MATRAHI` | double precision |  | VAT tax base |
| `KDV_TUTARI` | double precision |  | VAT amount |
| `SON_KDV` | double precision |  | Last VAT |
| `TEVKIFAT_TUTARI` | double precision |  | VAT withholding amount |
| `TEVKIFAT_ORANI_1` | smallint |  | VAT withholding rate numerator |
| `TEVKIFAT_ORANI_2` | smallint |  | VAT withholding rate denominator |
| `OFFLINE_GUID` | varchar | 40 | Offline synchronisation ID |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLIRKODU` | [`IRSALIYE`](#irsaliye) | matches BLKODU |

## IRSALIYE_KUR

Exchange rates used on a delivery note

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `BLIRKODU` | bigint |  | Number of the linked record (`IRSALIYE.BLKODU`) |
| `DOVIZ_BIRIMI` | varchar | 4 | Currency |
| `DOVIZ_ALIS` | double precision |  | Buying rate at document time |
| `DOVIZ_SATIS` | double precision |  | Selling rate at document time |
| `OFFLINE_GUID` | varchar | 40 | Offline synchronisation ID |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLIRKODU` | [`IRSALIYE`](#irsaliye) | matches BLKODU |

## IRSALIYE_SERINO

Serial numbers of a delivery note line

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `BLIRKODU` | bigint |  | Number of the linked record (`IRSALIYE.BLKODU`) |
| `BLSTKODU` | bigint |  | Number of the linked record (`STOK.BLKODU`) |
| `TUTAR_TURU` | smallint |  | Direction of the movement (1 in, 0 out) |
| `SERINO` | varchar | 100 | Serial number |
| `ANA_SERINO` | varchar | 100 | Main serial number |
| `TARIHI` | timestamp |  | Date |
| `OZEL_KODU` | varchar | 20 | Special code |
| `ACIKLAMA` | varchar | 60 | Description |
| `GARANTI_TARIHI` | timestamp |  | Warranty date |
| `SERVIS_NO` | varchar | 30 | Service slip number |
| `MIKTARI` | double precision |  | Quantity |
| `SON_KULLANMA_TARIHI` | timestamp |  | Expiry date |
| `OFFLINE_GUID` | varchar | 40 | Offline synchronisation ID |
| `URETIM_TARIHI` | timestamp |  | Production date |
| `BLIHKODU` | bigint |  | Number of the linked record (`IRSALIYEHR.BLKODU`) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLIRKODU` | [`IRSALIYE`](#irsaliye) | matches BLKODU |
| `BLSTKODU` | [`STOK`](01-stok-kart.md#stok) | matches BLKODU |
| `BLIHKODU` | [`IRSALIYEHR`](#irsaliyehr) | matches BLKODU * |

## IRSALIYE_DISMODUL

External module links of a delivery note

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `MODUL` | varchar | 10 | Module |
| `TARIHI` | timestamp |  | Date |
| `EVRAK_NO` | varchar | 30 | Document number |
| `BLIRKODU` | bigint |  | Number of the linked record (`IRSALIYE.BLKODU`) |
| `MODUL_ADI` | varchar | 20 | Module name |
| `BLDMKODU` | bigint |  | Number of the linked record; the target table is not certain |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLIRKODU` | [`IRSALIYE`](#irsaliye) | matches BLKODU |

## SEVKIYAT

Shipments

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `TARIHI` | timestamp |  | Date |
| `SORUMLU` | varchar | 40 | Person in charge |
| `ARAC_PLAKA` | varchar | 10 | Vehicle plate |
| `ARAC_SOFOR` | varchar | 40 | Driver of the vehicle |
| `ARAC_HACIM` | double precision |  | Vehicle volume |
| `ROTA_ULKE` | varchar | 150 | Route country |
| `ROTA_IL` | varchar | 500 | Route province |
| `DURUMU` | smallint |  | Status |
| `OZEL_KODU` | varchar | 20 | Special code |
| `ACIKLAMA` | varchar | 200 | Description |
| `KAYDEDEN` | varchar | 20 | User who created the record |
| `KAYIT_TARIHI` | timestamp |  | Creation time |
| `DEGISTIREN` | varchar | 20 | User who last changed the record |
| `DEGISTIRME_TARIHI` | timestamp |  | Last change time |
| `YUKLENEN_HACIM` | double precision |  | Loaded volume |
| `ARAC_SOFOR_TEL` | varchar | 20 | Driver's phone |
| `MODUL` | varchar | 30 | Module |
| `ARAC_TONAJ` | double precision |  | Vehicle tonnage |
| `YUKLENEN_TONAJ` | double precision |  | Loaded tonnage |

## SEVKIYAT_DETAY

Lines of a shipment

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `BLMASKODU` | bigint |  | Number of the parent record |
| `BLCRKODU` | bigint |  | Number of the linked record (`CARI.BLKODU`) |
| `TICARI_UNVANI` | varchar | 250 | Company name |
| `BLSTKODU` | bigint |  | Number of the linked record (`STOK.BLKODU`) |
| `STOK_ADI` | varchar | 250 | Item name |
| `MODUL` | varchar | 10 | Module |
| `EVRAK_NO` | varchar | 30 | Document number |
| `MIKTARI` | double precision |  | Quantity |
| `BLIRSKODU` | bigint |  | Number of the linked record (`IRSALIYE.BLKODU`) |
| `CARIKODU` | varchar | 30 | Account code |
| `STOKKODU` | varchar | 30 | Item code |
| `BIRIMI` | varchar | 15 | Unit |
| `VARYANT_KODU` | varchar | 50 | Variant code |
| `VARYANT_ACIKLAMA` | varchar | 200 | Variant description |
| `BLMODULKODU` | bigint |  | Number of the linked record; the target table is not certain |
| `BLMODULHRKODU` | bigint |  | Number of the linked record; the target table is not certain |
| `YM_MIKTARI` | double precision |  | Semi-finished quantity |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLMASKODU` | [`SEVKIYAT`](#sevkiyat) | matches BLKODU * |
| `BLCRKODU` | [`CARI`](04-cari.md#cari) | matches BLKODU |
| `BLSTKODU` | [`STOK`](01-stok-kart.md#stok) | matches BLKODU |
| `BLIRSKODU` | [`IRSALIYE`](#irsaliye) | matches BLKODU |

## SEVKIYAT_SAYIM

Shipment count records

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `BLMASKODU` | bigint |  | Number of the parent record |
| `BLSTKODU` | bigint |  | Number of the linked record (`STOK.BLKODU`) |
| `YUKLENEN_MIKTARI` | double precision |  | Loaded quantity |
| `YUKLENEN_AGIRLIK` | double precision |  | Loaded weight |
| `YUKLENEN_HACIM` | double precision |  | Loaded volume |
| `SERINO` | varchar | 100 | Serial number |
| `KAYNAK_MIKTAR` | double precision |  | Source quantity |
| `VARYANT_KODU` | varchar | 50 | Variant code |
| `BLDTKODU` | bigint |  | Number of the linked detail line |
| `ALTURUN_KAYNAK` | varchar | 10 | Source of the sub-product |
| `ALTURUN_BLKODU` | bigint |  | Number of the linked record; the target table is not certain |
| `ALTURUN_BLSTKODU` | bigint |  | Number of the linked record (`STOK.BLKODU`) |
| `YM_MIKTARI` | double precision |  | Semi-finished quantity |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLMASKODU` | [`SEVKIYAT`](#sevkiyat) | matches BLKODU * |
| `BLSTKODU` | [`STOK`](01-stok-kart.md#stok) | matches BLKODU |
| `ALTURUN_BLSTKODU` | [`STOK`](01-stok-kart.md#stok) | matches BLKODU * |

## CEKI_LISTESI

Packing list (parcels and weights)

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `BLMASKODU` | varchar | 30 | Number of the parent record |
| `BLFHKODU` | bigint |  | Number of the linked record (`FATURAHR.BLKODU`) |
| `BLSTKODU` | bigint |  | Number of the linked record (`STOK.BLKODU`) |
| `PALET_NO` | integer |  | Pallet number |
| `BIRIM_AGIRLIK` | double precision |  | Unit weight |
| `NET_AGIRLIK` | double precision |  | Net weight |
| `BRUT_AGIRLIK` | double precision |  | Gross weight |
| `STOKKODU` | varchar | 30 | Item code |
| `STOK_ADI` | varchar | 250 | Item name |
| `MIKTARI` | double precision |  | Quantity |
| `PALET_ICI_KOLI` | integer |  | Parcels per pallet |
| `KOLI_ICI_KUTU` | integer |  | Boxes per parcel |
| `KUTU_ICI_ADET` | double precision |  | Pieces per box |
| `BIRIM_AGIRLIK_BRUT` | double precision |  | Gross unit weight |
| `HACIM_TOPLAMI` | double precision |  | Volume total |
| `STOK_ADI_YD` | varchar | 250 | Item name in a foreign language |
| `KUTU_TOPLAMI` | integer |  | Total number of boxes |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLFHKODU` | [`FATURAHR`](06-fatura.md#faturahr) | matches BLKODU |
| `BLSTKODU` | [`STOK`](01-stok-kart.md#stok) | matches BLKODU |
