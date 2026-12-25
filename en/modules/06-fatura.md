# Invoices

[← Home](../README.md) · [Türkçe](../../moduller/06-fatura.md) · 17 tables

| Table | Description |
|---|---|
| [`FATURA`](#fatura) | Invoice headers |
| [`FATURAHR`](#faturahr) | Invoice lines |
| [`FATURA_KDV`](#fatura_kdv) | Invoice totals by VAT rate |
| [`FATURA_KUR`](#fatura_kur) | Exchange rates used on an invoice |
| [`FATURA_SERINO`](#fatura_serino) | Serial numbers of an invoice line |
| [`FATURA_ASORTI`](#fatura_asorti) | Assortment breakdown of an invoice line |
| [`FATURA_IMEI`](#fatura_imei) | IMEI numbers of an invoice line |
| [`FATURA_DISMODUL`](#fatura_dismodul) | External module links of an invoice |
| [`FATURA_KESINTI_TANIM`](#fatura_kesinti_tanim) | Invoice deduction definitions |
| [`FATURA_TEVKIFAT_IADE`](#fatura_tevkifat_iade) | Return records of invoices with VAT withholding |
| [`FATURA_TIBBICIHAZ`](#fatura_tibbicihaz) | Medical device details of an invoice line |
| [`FATURAFISSAYAC`](#faturafissayac) | Invoice and slip number counters |
| [`BEKLEME_LISTESI`](#bekleme_listesi) | Documents put on hold |
| [`BELGE_ONAY_TANIM`](#belge_onay_tanim) | Document approval definitions |
| [`BELGE_ONAY_TANIM_DETAY`](#belge_onay_tanim_detay) | Steps of a document approval definition |
| [`BELGE_ONAY_HRK`](#belge_onay_hrk) | Document approval movements |
| [`SATINALMA_ENTEGRASYON`](#satinalma_entegrasyon) | Purchasing integration records |

## FATURA

Invoice headers

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `FATURA_DURUMU` | smallint |  | Direction and status of the invoice; sales reports filter 1 for sales invoices, check the other codes in your installation |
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
| `FATURA_NO` | varchar | 30 | Invoice number |
| `TARIHI` | timestamp |  | Date |
| `VADESI` | timestamp |  | Due date |
| `GRUBU` | varchar | 35 | Main group |
| `ACIKLAMA` | varchar | 100 | Description |
| `KDV_DURUMU` | smallint |  | VAT status (included or excluded) |
| `KDV_ORANI` | double precision |  | VAT rate |
| `EKBILGI_1` | varchar | 50 | Extra information 1 |
| `EKBILGI_2` | varchar | 50 | Extra information 2 |
| `OTV_KULLAN` | smallint |  | Uses excise duty? |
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
| `TOPLAM_ALT_KPB` | double precision |  | Lower total (local currency) |
| `TOPLAM_ISK_KPB` | double precision |  | Total discount (local currency) |
| `TOPLAM_ARA_KPB` | double precision |  | Subtotal (local currency) |
| `YUVARLAMA_KPB` | double precision |  | Rounding (local currency) |
| `TOPLAM_KDV_KPB` | double precision |  | Total VAT (local currency) |
| `TOPLAM_OTV_KPB` | double precision |  | Total excise duty (local currency) |
| `TOPLAM_GENEL_KPB` | double precision |  | Grand total (local currency) |
| `MIKTAR1_TOPLAM` | double precision |  | Quantity 1 total |
| `MIKTAR2_TOPLAM` | double precision |  | Quantity in the second unit total |
| `TOPLAM_ALT_DVZ` | double precision |  | Lower total (foreign currency) |
| `TOPLAM_ISK_DVZ` | double precision |  | Total discount (foreign currency) |
| `TOPLAM_ARA_DVZ` | double precision |  | Subtotal (foreign currency) |
| `YUVARLAMA_DVZ` | double precision |  | Rounding (foreign currency) |
| `TOPLAM_KDV_DVZ` | double precision |  | Total VAT (foreign currency) |
| `TOPLAM_OTV_DVZ` | double precision |  | Total excise duty (foreign currency) |
| `TOPLAM_GENEL_DVZ` | double precision |  | Grand total (foreign currency) |
| `FATURA_KESILDI` | smallint |  | Has the invoice been issued? |
| `TOPLAM_ISK_STOK` | double precision |  | Total item discounts |
| `TOPLAM_ISK_FAT` | double precision |  | Total bottom discount of the invoice |
| `TOPLAM_ISK_YUZDESI` | double precision |  | Total discount percentage |
| `DEGISTIRME_TARIHI` | timestamp |  | Last change time |
| `KAYDEDEN` | varchar | 20 | User who created the record |
| `DEGISTIREN` | varchar | 20 | User who last changed the record |
| `VADE_DURUMU` | smallint |  | Term status |
| `ORTALAMA_VADE` | smallint |  | Average term |
| `IPTAL` | smallint |  | Is cancelled? |
| `SILINDI` | smallint |  | Is deleted? Filter with `SILINDI = 0` in reports |
| `HESAPLANAN_KDV_DVZ` | double precision |  | Calculated VAT (foreign currency) |
| `HESAPLANAN_KDV_KPB` | double precision |  | Calculated VAT (local currency) |
| `TEVKIFAT_ORANI_1` | smallint |  | VAT withholding rate numerator |
| `TEVKIFAT_ORANI_2` | smallint |  | VAT withholding rate denominator |
| `TEVKIFAT_TUTARI_DVZ` | double precision |  | VAT withholding amount (foreign currency) |
| `TEVKIFAT_TUTARI_KPB` | double precision |  | VAT withholding amount (local currency) |
| `FATURA_TIPI` | smallint |  | Invoice type; the same value everywhere in some installations |
| `GM_ENTEGRASYON` | smallint |  | General ledger transfer information |
| `TOPLAM_OIV_KPB` | double precision |  | Total communication tax (local currency) |
| `TOPLAM_OIV_DVZ` | double precision |  | Total communication tax (foreign currency) |
| `OIV_KULLAN` | smallint |  | Uses communication tax? |
| `ACIKLAMA_2` | blob |  | Description 2 |
| `BLFIRSATKODU` | bigint |  | Number of the linked record (`FIRSAT.BLKODU`) |
| `SUBE_KODU` | varchar | 30 | Branch code |
| `IHRAC_KAYDI` | smallint |  | Is it registered for export? |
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
| `EFATURA_KULLAN` | smallint |  | Uses e-invoice? |
| `EFATURA_DURUM` | smallint |  | E-invoice sending status (1 waiting, 2 sent) |
| `EFATURA_GUID` | varchar | 60 | Unique ID of the e-invoice (ETTN) |
| `EFATURA_FATURANO` | varchar | 16 | E-invoice number |
| `TOPLAM_KDV_85_KPB` | double precision |  | Total VAT under the old 8/5 rule (local currency) |
| `TOPLAM_KDV_85_DVZ` | double precision |  | Total VAT under the old 8/5 rule (foreign currency) |
| `KDV85_MATRAHI_KPB` | double precision |  | VAT 85 tax base (local currency) |
| `EK_MALIYET_KPB` | double precision |  | Additional cost (local currency) |
| `KPB_EKKESINTILER` | double precision |  | Additional deductions (local currency) |
| `DVZ_EKKESINTILER` | double precision |  | Additional deductions (foreign currency) |
| `OFFLINE_DURUM` | smallint |  | Offline synchronisation status |
| `BLKAMPANYAKODU` | bigint |  | Number of the linked record (`KAMPANYA.BLKODU`) |
| `SOURCE_APP` | varchar | 20 | Application that created the record |
| `FATURA_SERI` | varchar | 10 | Invoice series |
| `YUVARLAMA_KULLAN` | smallint |  | Uses rounding? |
| `CEP_TEL` | varchar | 20 | Mobile phone |
| `KAYIT_TARIHI` | timestamp |  | Creation time |
| `EFATURA_ACIKLAMA` | varchar | 100 | E-invoice description |
| `EFATURA_GOND_TARIHI` | timestamp |  | E-invoice sending date |
| `EFATURA_GIB_DURUM` | smallint |  | Response code of the tax authority (GIB) |
| `EFATURA_SENARYO` | smallint |  | E-invoice scenario (1 basic, 2 commercial) |
| `KARGO_NO` | varchar | 20 | Cargo number |
| `EDF_BELGE_TURU` | varchar | 30 | E-ledger document type |
| `EDF_BELGE_TURU_DIG` | varchar | 30 | E-ledger other document type note |
| `KARGO_FIRMASI` | varchar | 20 | Cargo company |
| `SEVK_TANIMI` | varchar | 30 | Shipping definition |
| `SEVK_YETKILISI` | varchar | 101 | Shipping contact person |
| `SEVK_TEL` | varchar | 20 | Shipping phone |
| `ISK_TUTAR_PRM` | double precision |  | Promotion discount amount |
| `ISK_TUTAR_PRM_DVZ` | double precision |  | Promotion discount amount (foreign currency) |
| `EFATURA_HESAP` | smallint |  | E-invoice account |
| `EFATURA_GONDTIPI` | smallint |  | E-invoice sending type |
| `EFATURA_TURU` | smallint |  | E-invoice type |
| `EFATURA_TIPI` | varchar | 15 | E-invoice type |
| `BONUS_ODEME_TUTARI` | double precision |  | Bonus payment amount |
| `EFATURA_ETICARET` | smallint |  | Is an online sale? |
| `EFATURA_ODEME_TURU` | varchar | 4 | Payment type of the online sale |
| `EFATURA_ODEME_TURU_DIGER` | varchar | 50 | Other payment type note |
| `EFATURA_SITE_ADI` | varchar | 100 | Web site of the sale |
| `EFATURA_TFIRMA_VKN` | varchar | 11 | Tax number of the carrier |
| `EFATURA_TFIRMA_ADI` | varchar | 75 | Name of the carrier |
| `OFFLINE_GUID` | varchar | 40 | Offline synchronisation ID |
| `EFATURA_ARACI_FIRMA` | varchar | 75 | Payment intermediary |
| `BLITHALATKODU` | bigint |  | Number of the linked record (`ITHALAT.BLKODU`) |
| `EFATURA_POSTA_KUTUSU` | varchar | 100 | E-invoice mailbox alias |
| `KARGO_TARIHI` | timestamp |  | Cargo date |
| `TEVKIFAT_LIMIT_KULLAN` | smallint |  | Apply the VAT withholding threshold? |
| `EK_MALIYET_DVZ` | double precision |  | Additional cost (foreign currency) |
| `EFATURA_BEDELSIZ` | smallint |  | Is free of charge? |
| `E_MAIL` | varchar | 60 | E-mail |
| `OTO_GONDERIM_HATA` | varchar | 500 | Automatic sending error |
| `ENTEGRATOR` | smallint |  | E-document service provider |
| `EFATURA_SARJ_PLAKA` | varchar | 10 | Plate of the charged vehicle |
| `OTEL_ENTEGRASYON` | varchar | 30 | Hotel integration data |
| `YDF_BLBNHSKODU` | bigint |  | Number of the linked record (`BANKA_HESAP.BLKODU`) |
| `YDF_KPB_EKUC_SIGORTA` | double precision |  | Insurance fee on a foreign invoice, main currency |
| `YDF_KPB_EKUC_NAVLUN` | double precision |  | Freight fee on a foreign invoice, main currency |
| `YDF_KPB_EKUC_GUMRUK` | double precision |  | Customs fee on a foreign invoice, main currency |
| `YDF_DVZ_EKUC_SIGORTA` | double precision |  | Insurance fee on a foreign invoice, foreign currency |
| `YDF_DVZ_EKUC_NAVLUN` | double precision |  | Freight fee on a foreign invoice, foreign currency |
| `YDF_DVZ_EKUC_GUMRUK` | double precision |  | Customs fee on a foreign invoice, foreign currency |
| `YDF_TUTAR_TIPI` | smallint |  | Amount type on a foreign invoice |
| `YDF_TUTAR_TIPI_ACIKLAMA` | varchar | 25 | Description of the amount type on a foreign invoice |
| `CARIHRKISLE_DISABLED` | smallint |  | Option to turn off posting to account transactions |
| `STOKHRKISLE_DISABLED` | smallint |  | Option to turn off posting to stock transactions |
| `BONUS_ISLE` | smallint |  | Option to post the bonus |
| `OFFLINE_BLKODU` | bigint |  | Record number in offline work |
| `GM_GGB_TESCIL_NO` | varchar | 20 | Import customs declaration registration number |
| `GM_FAT_IND_DONEMI` | varchar | 6 | Deduction period of the invoice |
| `GM_ARACI_VRTC` | varchar | 11 | Tax or national ID number of the intermediary |
| `YEVMIYE_BELGETURU` | varchar | 10 | Journal document type |
| `SEVK_BLKODU` | bigint |  | Number of the record the shipping data comes from |
| `EFATURA_SABLONKODU` | varchar | 20 | e-Invoice template code |
| `EFATURA_MAILGOND` | smallint |  | Status of sending the e-Invoice by email |
| `EFATURA_MAPCODE` | varchar | 30 | e-Invoice mapping code |
| `EFATURA_PASAPORT_NO` | varchar | 20 | Passport number on the e-Invoice |
| `EFATURA_PASAPORT_TARIHI` | timestamp |  | Passport date on the e-Invoice |
| `EFATURA_UYRUK` | varchar | 5 | Nationality on the e-Invoice |
| `EFATURA_ARCKRM_VERGINO` | varchar | 15 | Tax number of the intermediary on the e-Invoice |
| `EFATURA_ARCKRM_UNVANI` | varchar | 250 | Name of the intermediary on the e-Invoice |
| `FATURA_NO_ERP` | varchar | 30 | Invoice number in the program |
| `EFATURA_SGK_FATURA_TIPI` | varchar | 20 | Social security invoice type |
| `EFATURA_SGK_MKL_KODU` | varchar | 40 | Social security payer code |
| `EFATURA_SGK_MKL_ADI` | varchar | 100 | Social security payer name |
| `EFATURA_SGK_DOSYA_NO` | varchar | 40 | Social security file number |
| `EFATURA_SGK_DONEM_BSL` | timestamp |  | Start of the social security period |
| `EFATURA_SGK_DONEM_BTS` | timestamp |  | End of the social security period |
| `VIRMAN_BLCRKODU` | bigint |  | Number of the linked record (`CARI.BLKODU`) |
| `TOPLAM_OTEL_KNKVR_KPB` | double precision |  | Total accommodation tax, main currency |
| `TOPLAM_OTEL_KNKVR_DVZ` | double precision |  | Total accommodation tax, foreign currency |
| `BLSAYACKODU` | bigint |  | Number of the linked record (`FATURAFISSAYAC.BLKODU`) |
| `OTO_EFATURA_GONDERIMI` | smallint |  | Option to send the e-Invoice automatically |
| `EFATURA_HBIRIMI_VERGINO` | varchar | 20 | Tax number of the spending unit on the e-Invoice |
| `EBELGE` | smallint |  | e-Document option |
| `SCR_KNVR_KULLAN` | smallint |  | Meaning not known * |
| `SOURCE_APP_OTHER` | varchar | 100 | Other data of the source application |
| `EFATURA_PDF_URL` | varchar | 300 | e-Invoice PDF address |
| `EFATURA_SARJ_BASTARIHI` | timestamp |  | Start time of the vehicle charging |
| `EFATURA_SARJ_BITTARIHI` | timestamp |  | End time of the vehicle charging |
| `EFATURA_SARJ_ESURAPORID` | varchar | 50 | Charging unit report number |
| `EFATURA_SARJ_ESUTARIHI` | timestamp |  | Charging unit report date |
| `EFATURA_SARJ_ARACKIMLIKNO` | varchar | 15 | Identification number of the charged vehicle |
| `OKCANDROID_BELGE_BILGILERI` | blob |  | Android cash register document data |
| `PAVO_ORDERNO` | varchar | 100 | Pavo order number |
| `EFATURA_YTB_BELGENO` | varchar | 30 | Investment incentive certificate number |
| `EFATURA_YTB_BELGE_TARIHI` | timestamp |  | Investment incentive certificate date |
| `EFATURA_IDIS_SEVKIYATNO` | varchar | 10 | IDIS shipment number |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLCRKODU` | [`CARI`](04-cari.md#cari) | matches BLKODU |
| `BLFIRSATKODU` | [`FIRSAT`](05-crm.md#firsat) | matches BLKODU |
| `BLKAMPANYAKODU` | [`KAMPANYA`](03-fiyat.md#kampanya) | matches BLKODU |
| `BLITHALATKODU` | [`ITHALAT`](14-ithalat.md#ithalat) | matches BLKODU |
| `YDF_BLBNHSKODU` | [`BANKA_HESAP`](10-kasa-banka.md#banka_hesap) | matches BLKODU * |
| `VIRMAN_BLCRKODU` | [`CARI`](04-cari.md#cari) | matches BLKODU * |
| `BLSAYACKODU` | [`FATURAFISSAYAC`](#faturafissayac) | matches BLKODU * |

## FATURAHR

Invoice lines

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `BLFTKODU` | bigint |  | Number of the linked record (`FATURA.BLKODU`) |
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
| `OTV_ORANI` | double precision |  | Excise duty rate |
| `OTV_TUTARI` | double precision |  | Excise duty amount |
| `OTVLI_TOPLAM` | double precision |  | Total including excise duty |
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
| `OTV_BIRIMI` | double precision |  | Excise duty per unit |
| `OIV_ORANI` | double precision |  | Communication tax rate |
| `OIV_TUTARI` | double precision |  | Communication tax amount |
| `BLHZMKODU` | bigint |  | Number of the linked record (`HIZMET.BLKODU`) |
| `BIRIMLER` | blob |  | Unit details |
| `KPBDVZ` | smallint |  | Whether the document is in local or foreign currency |
| `ANA_STOKKODU` | varchar | 30 | Main item code |
| `KPB_FIYATI_2` | double precision |  | Price 2 (local currency) |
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
| `SIPTESLIM2` | smallint |  | Order delivery link |
| `ASORTI_HRK` | smallint |  | Is an assortment movement? |
| `ASORTI_MIKTARI` | double precision |  | Assortment quantity |
| `KDV_DURUMU` | smallint |  | VAT status (included or excluded) |
| `SIRA_NO` | smallint |  | Line number |
| `OTV_TUTARI_DVZ` | double precision |  | Excise duty amount (foreign currency) |
| `OTVLI_TOPLAM_DVZ` | double precision |  | Total including excise duty (foreign currency) |
| `PAZ_ISC_TUTARI_DVZ` | double precision |  | Labour commission amount (foreign currency) |
| `OTV_BIRIMI_DVZ` | double precision |  | Excise duty per unit (foreign currency) |
| `OIV_TUTARI_DVZ` | double precision |  | Communication tax amount (foreign currency) |
| `PAZ_URUN_TUTARI_DVZ` | double precision |  | Commission amount by product (foreign currency) |
| `TEVKIFAT_ORANI_1` | smallint |  | VAT withholding rate numerator |
| `TEVKIFAT_ORANI_2` | smallint |  | VAT withholding rate denominator |
| `EVRAK_NO` | varchar | 30 | Document number |
| `DOVIZ_ALIS` | double precision |  | Buying rate at document time |
| `DOVIZ_SATIS` | double precision |  | Selling rate at document time |
| `KDV_85_KULLAN` | smallint |  | Uses the old 8/5 VAT rule? |
| `EK_MALIYET_KPB` | double precision |  | Additional cost (local currency) |
| `SERINO_KULLAN` | smallint |  | Uses serial numbers? |
| `BONUS_ORANI` | double precision |  | Bonus rate |
| `BONUS_TUTARI` | double precision |  | Bonus amount |
| `STOK_ADI_YD` | varchar | 250 | Item name in a foreign language |
| `MASRAF_MERKEZI` | varchar | 30 | Cost centre |
| `DVZ_FIYATI_2` | double precision |  | Price 2 (foreign currency) |
| `ISK_TUTAR_PRM` | double precision |  | Promotion discount amount |
| `ISK_SNTUTAR_PRM` | double precision |  | Amount after promotion discount |
| `ISK_TUTAR_PRM_DVZ` | double precision |  | Promotion discount amount (foreign currency) |
| `ISK_SNTUTAR_PRM_DVZ` | double precision |  | Amount after promotion discount (foreign currency) |
| `TEVKIFAT_KODU` | varchar | 4 | VAT withholding code |
| `ISTISNA_KODU` | varchar | 4 | VAT exemption code |
| `ISK_TUTAR_BONUS` | double precision |  | Bonus discount amount |
| `ISK_SNTUTAR_BONUS` | double precision |  | Amount after bonus discount |
| `ISK_TUTAR_BONUS_DVZ` | double precision |  | Bonus discount amount (foreign currency) |
| `ISK_SNTUTAR_BONUS_DVZ` | double precision |  | Amount after bonus discount (foreign currency) |
| `OFFLINE_GUID` | varchar | 40 | Offline synchronisation ID |
| `EFATURA_TESLIM_SARTI` | varchar | 5 | Export delivery terms |
| `EFATURA_TESLIM_ULKE` | varchar | 30 | Delivery country |
| `EFATURA_TESLIM_IL` | varchar | 30 | Delivery province |
| `EFATURA_TESLIM_ILCE` | varchar | 30 | Delivery district |
| `EFATURA_TASIMA_KAP_CINSI` | varchar | 5 | Package type |
| `EFATURA_TASIMA_KAP_NOSU` | varchar | 20 | Package number |
| `EFATURA_TASIMA_KAP_ADEDI` | double precision |  | Number of packages |
| `EFATURA_TASIMA_SEKLI` | varchar | 5 | Transport method |
| `BLITHALATKODU` | bigint |  | Number of the linked record (`ITHALAT.BLKODU`) |
| `GENEL_BLOB` | blob |  | Extra data (binary) |
| `EK_MALIYET_DVZ` | double precision |  | Additional cost (foreign currency) |
| `EFATURA_OZEL_MATRAH_KODU` | smallint |  | Special tax base code |
| `VARYANT_KODU` | varchar | 50 | Variant code |
| `VARYANT_ACIKLAMA` | varchar | 200 | Variant description |
| `EFATURA_SATIR_KODU` | varchar | 11 | E-invoice line code |
| `PAZ_URUN_BF` | double precision |  | Salesperson unit price of the product |
| `BONUS_BRFYT` | double precision |  | Bonus amount per unit |
| `DEPOZITO_BLSTKODU` | bigint |  | Number of the linked record (`STOK.BLKODU`) |
| `DEPOZITO_BLMASTERKODU` | bigint |  | Number of the main line the deposit belongs to |
| `KAYNAKFH_BLKODU` | varchar | 25 | Number of the source invoice line |
| `BLPAKETKODU` | bigint |  | Number of the linked record (`STOK_PAKET.BLKODU`) |
| `BLDMHRKODU` | bigint |  | Number of the line in the external module |
| `SCR_KNVR_ORANI` | double precision |  | Meaning not known * |
| `SCR_KNVR_TUTARI` | double precision |  | Meaning not known * |
| `SCR_KNVR_DURUMU` | smallint |  | Meaning not known * |
| `TIADE_FATURA_MIKTARI` | double precision |  | Invoice quantity in a withholding return |
| `EFATURA_TEKNOLOJIK_CIHAZTURU` | varchar | 20 | Technological device type |
| `EFATURA_SARJ_UNITESERIAL` | varchar | 15 | Serial number of the charging unit |
| `EFATURA_SATIR_KODU_SATICI` | varchar | 11 | Seller code on the line |
| `EFATURA_YTB_HARCAMA_TIPI` | varchar | 5 | Expense type for the investment incentive |
| `EFATURA_YTB_MAKINE_ID` | varchar | 20 | Machine number for the investment incentive |
| `EFATURA_YTB_MAKINE_TECSNO` | varchar | 20 | Equipment number of the machine for the investment incentive |
| `EFATURA_YTB_MAKINEADI` | varchar | 250 | Machine name for the investment incentive |
| `EFATURA_IDIS_ETIKETNO` | varchar | 9 | IDIS label number |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLFTKODU` | [`FATURA`](#fatura) | matches BLKODU |
| `BLSTKODU` | [`STOK`](01-stok-kart.md#stok) | matches BLKODU |
| `BLHZMKODU` | [`HIZMET`](01-stok-kart.md#hizmet) | matches BLKODU |
| `BLITHALATKODU` | [`ITHALAT`](14-ithalat.md#ithalat) | matches BLKODU |
| `DEPOZITO_BLSTKODU` | [`STOK`](01-stok-kart.md#stok) | matches BLKODU * |
| `BLPAKETKODU` | [`STOK_PAKET`](01-stok-kart.md#stok_paket) | matches BLKODU * |

## FATURA_KDV

Invoice totals by VAT rate

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `BLFTKODU` | bigint |  | Number of the linked record (`FATURA.BLKODU`) |
| `KDV_ORANI` | double precision |  | VAT rate |
| `KDV_MATRAHI` | double precision |  | VAT tax base |
| `KDV_TUTARI` | double precision |  | VAT amount |
| `TEVKIFAT_TUTARI` | double precision |  | VAT withholding amount |
| `SON_KDV` | double precision |  | Last VAT |
| `TEVKIFAT_ORANI_1` | smallint |  | VAT withholding rate numerator |
| `TEVKIFAT_ORANI_2` | smallint |  | VAT withholding rate denominator |
| `KDV85` | smallint |  | 8.5 percent VAT option |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLFTKODU` | [`FATURA`](#fatura) | matches BLKODU |

## FATURA_KUR

Exchange rates used on an invoice

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `BLFTKODU` | bigint |  | Number of the linked record (`FATURA.BLKODU`) |
| `DOVIZ_BIRIMI` | varchar | 4 | Currency |
| `DOVIZ_ALIS` | double precision |  | Buying rate at document time |
| `DOVIZ_SATIS` | double precision |  | Selling rate at document time |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLFTKODU` | [`FATURA`](#fatura) | matches BLKODU |

## FATURA_SERINO

Serial numbers of an invoice line

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `BLFHKODU` | bigint |  | Number of the linked record (`FATURAHR.BLKODU`) |
| `BLFTKODU` | bigint |  | Number of the linked record (`FATURA.BLKODU`) |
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
| `URETIM_TARIHI` | timestamp |  | Production date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLFHKODU` | [`FATURAHR`](#faturahr) | matches BLKODU |
| `BLFTKODU` | [`FATURA`](#fatura) | matches BLKODU |
| `BLSTKODU` | [`STOK`](01-stok-kart.md#stok) | matches BLKODU |

## FATURA_ASORTI

Assortment breakdown of an invoice line

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `MODUL` | varchar | 10 | Module |
| `BLMASKODU` | bigint |  | Number of the parent record |
| `BLSTKODU` | bigint |  | Number of the linked record (`STOK.BLKODU`) |
| `MIKTARI` | double precision |  | Quantity |
| `RENK` | varchar | 50 | Colour |
| `BEDEN` | varchar | 20 | Size |
| `MIKTARI_TESLIM` | double precision |  | Quantity delivered |
| `MIKTARI_IPTAL` | double precision |  | Quantity cancelled |
| `MIKTARI_KALAN` | double precision |  | Quantity remaining |
| `BLHRKODU` | bigint |  | Number of the linked transaction line |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLMASKODU` | [`FATURA`](#fatura) | matches BLKODU * |
| `BLSTKODU` | [`STOK`](01-stok-kart.md#stok) | matches BLKODU |

## FATURA_IMEI

IMEI numbers of an invoice line

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `BLFTKODU` | bigint |  | Number of the linked record (`FATURA.BLKODU`) |
| `BLFHKODU` | bigint |  | Number of the linked record (`FATURAHR.BLKODU`) |
| `IMEI` | varchar | 20 | IMEI number |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLFTKODU` | [`FATURA`](#fatura) | matches BLKODU |
| `BLFHKODU` | [`FATURAHR`](#faturahr) | matches BLKODU |

## FATURA_DISMODUL

External module links of an invoice

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `MODUL` | varchar | 10 | Module |
| `TARIHI` | timestamp |  | Date |
| `EVRAK_NO` | varchar | 30 | Document number |
| `BLFTKODU` | bigint |  | Number of the linked record (`FATURA.BLKODU`) |
| `MODUL_ADI` | varchar | 20 | Module name |
| `BLDMKODU` | bigint |  | Number of the document in the external module; the module is in the `MODUL` field |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLFTKODU` | [`FATURA`](#fatura) | matches BLKODU |

## FATURA_KESINTI_TANIM

Invoice deduction definitions

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `TANIMI` | varchar | 30 | Definition |
| `KESINTI_ORANI` | double precision |  | Deduction rate |
| `KESINTI_SABIT_TUTAR` | double precision |  | Fixed deduction amount |
| `MUHKODU_ALIS` | varchar | 30 | Purchase ledger account code |
| `MUHKODU_SATIS` | varchar | 30 | Sales ledger account code |
| `BLFORMULKODU` | bigint |  | Number of the linked record (`ENBOY_FORMUL_TANIM.BLKODU`) |
| `KAYNAK_FIYAT_FIELD` | varchar | 30 | Source price field |
| `KAYNAK_FIYAT_FIELD_DISP` | varchar | 30 | Display name of the source price field |
| `KAYNAK_FIYAT_FIELD_1` | varchar | 30 | Source price field 1 |
| `KAYNAK_FIYAT_FIELD_2` | varchar | 30 | Source price field 2 |
| `KAYNAK_FIYAT_FIELD_3` | varchar | 30 | Source price field 3 |
| `INT_KESINTI_KODU` | varchar | 15 | Internal deduction code |
| `UST_SINIR` | double precision |  | Upper limit |
| `BYN_TURU` | varchar | 15 | Tax return type |
| `BYN_ALANI` | smallint |  | Tax return field |
| `BYN_ISLEM_TURU` | varchar | 10 | Tax return transaction type |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLFORMULKODU` | [`ENBOY_FORMUL_TANIM`](01-stok-kart.md#enboy_formul_tanim) | matches BLKODU |

## FATURA_TEVKIFAT_IADE

Return records of invoices with VAT withholding

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `BLFTKODU` | bigint |  | Number of the linked record (`FATURA.BLKODU`) |
| `TARIHI` | timestamp |  | Date |
| `EVRAK_NO` | varchar | 30 | Document number |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLFTKODU` | [`FATURA`](#fatura) | matches BLKODU |

## FATURA_TIBBICIHAZ

Medical device details of an invoice line

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `BLFTKODU` | bigint |  | Number of the linked record (`FATURA.BLKODU`) |
| `BLFHKODU` | bigint |  | Number of the linked record (`FATURAHR.BLKODU`) |
| `PARTI_NO` | varchar | 20 | Batch number |
| `SERI_NO` | varchar | 20 | Serial number |
| `MIKTARI` | double precision |  | Quantity |
| `SKTARIHI` | timestamp |  | Expiry date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLFTKODU` | [`FATURA`](#fatura) | matches BLKODU |
| `BLFHKODU` | [`FATURAHR`](#faturahr) | matches BLKODU |

## FATURAFISSAYAC

Invoice and slip number counters

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `ACIKLAMA` | varchar | 50 | Description |
| `TERMINALLER` | blob |  | Terminals allowed to use it |
| `KULLANICILAR` | blob |  | Users allowed to use it |
| `SUBE_KODU` | varchar | 30 | Branch code |
| `FATURA_SERI` | varchar | 10 | Invoice series |
| `BARKOD_TIPI` | smallint |  | Barcode type |
| `BARKOD_ULKE_KODU` | varchar | 10 | Barcode country code |
| `SAYACTIPI` | varchar | 20 | Counter type |
| `BASAMAK_SAYISI` | smallint |  | Number of digits |
| `BASINA_EKLE` | varchar | 10 | Text added at the start |
| `SONUNA_EKLE` | varchar | 10 | Text added at the end |
| `SAYACKODU` | varchar | 20 | Counter code |
| `BARKOD_CHECKSUM` | smallint |  | Barcode check digit option |
| `EFATURA_MAPCODE` | varchar | 30 | e-Invoice mapping code |
| `EIRSALIYE_MAPCODE` | varchar | 30 | e-Dispatch mapping code |
| `EFATURA_SABLON` | blob |  | e-Invoice template |
| `EFATURA_XSLT_NAME` | varchar | 30 | e-Invoice XSLT file name |
| `EADISYON_MAPCODE` | varchar | 30 | e-Adisyon mapping code |

## BEKLEME_LISTESI

Documents put on hold

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `KAYDEDEN` | varchar | 20 | User who created the record |
| `CARIKODU` | varchar | 40 | Account code |
| `FATURA_NO` | varchar | 30 | Invoice number |
| `UNVANI` | varchar | 250 | Company name |
| `CARI_YETKILI` | varchar | 101 | Account contact person |
| `KDV_DURUMU` | smallint |  | VAT status (included or excluded) |
| `TOPLAM` | double precision |  | Total |
| `OZEL_KODU` | varchar | 20 | Special code |
| `VADESI` | timestamp |  | Due date |
| `GENEL_BLOB` | blob |  | Extra data (binary) |
| `SUBE_KODU` | varchar | 30 | Branch code |
| `OFFLINE_GUID` | varchar | 40 | Offline synchronisation ID |
| `OFFLINE_DURUM` | smallint |  | Offline synchronisation status |
| `ISLEM_TURU` | smallint |  | Transaction type |
| `DOVIZ_BIRIMI` | varchar | 4 | Currency |
| `BEKLEME_ADI` | varchar | 100 | Name of the record on hold |
| `FIS_NOTU` | varchar | 500 | Slip note |
| `DATASET` | blob |  | Data of the document on hold |
| `FAT_TARIHI` | timestamp |  | Invoice date |
| `DEGISIM_DURUMU` | smallint |  | Exchange status |
| `ODEME_BLOB` | blob |  | Payment data |

## BELGE_ONAY_TANIM

Document approval definitions

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `KULLANICILAR` | varchar | 500 | Users allowed to use it |
| `AKTIF` | smallint |  | Is active? (1 active, 0 inactive) |
| `ACIKLAMA` | varchar | 500 | Description |
| `KAYDEDEN` | varchar | 20 | User who created the record |
| `KAYIT_TARIHI` | timestamp |  | Creation time |
| `DEGISTIREN` | varchar | 20 | User who last changed the record |
| `DEGISTIRME_TARIHI` | timestamp |  | Last change time |
| `MODULLER` | varchar | 30 | Modules it applies to |

## BELGE_ONAY_TANIM_DETAY

Steps of a document approval definition

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `BLMASKODU` | bigint |  | Number of the parent record |
| `TUTAR_BSL` | double precision |  | Start amount |
| `TUTAR_BTS` | double precision |  | End amount |
| `HESAP` | varchar | 6 | Account |
| `ONAY_KULLANICI_1_2` | varchar | 500 | Approval user 1 2 |
| `ONAY_KULLANICI_2_1` | varchar | 500 | Approval user 2 1 |
| `ONAY_KULLANICI_3_1` | varchar | 500 | Approval user 3 1 |
| `ONAY_KULLANICI_3_2` | varchar | 500 | Approval user 3 2 |
| `ONAY_SAYI_1` | integer |  | Approval count 1 |
| `ONAY_SAYI_2` | integer |  | Approval count 2 |
| `ONAY_SAYI_3` | integer |  | Approval count 3 |
| `ONAY_KULLANICI_1_1` | varchar | 500 | First users of approval step 1 |
| `ONAY_KULLANICI_2_2` | varchar | 500 | Second users of approval step 2 |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLMASKODU` | [`BELGE_ONAY_TANIM`](#belge_onay_tanim) | matches BLKODU * |

## BELGE_ONAY_HRK

Document approval movements

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `MODUL` | varchar | 30 | Module |
| `BLMASKODU` | bigint |  | Number of the parent record |
| `KAYIT_TARIHI` | timestamp |  | Creation time |
| `KULLANICILAR` | varchar | 43 | Users allowed to use it |
| `DURUMU` | smallint |  | Status |
| `DURUM_ACIKLAMA` | varchar | 200 | Status description |
| `SEVIYE` | integer |  | Level |
| `ISLEMI_YAPAN` | varchar | 20 | Person who did it |
| `DURUM_DEG_TARIHI` | timestamp |  | Date the status changed |
| `YETER_SAYISI` | integer |  | Number of approvals needed |
| `MAIL_GONDERILDI` | smallint |  | Whether the email was sent |
| `ARSIV` | smallint |  | Archive option |

## SATINALMA_ENTEGRASYON

Purchasing integration records

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `BLMASKODU` | bigint |  | Number of the parent record |
| `MODUL_KODU` | varchar | 10 | Module code |
| `KAYDEDEN` | varchar | 20 | User who created the record |
| `SILINDI` | smallint |  | Is deleted? Filter with `SILINDI = 0` in reports |
| `BLSAKODU` | bigint |  | Number of the linked record (`STOK_SIPARIS_LISTESI.BLKODU`) |
| `BLHRKODU` | bigint |  | Number of the linked transaction line |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLSAKODU` | [`STOK_SIPARIS_LISTESI`](02-stok-hareket.md#stok_siparis_listesi) | matches BLKODU |
