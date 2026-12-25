# E-documents

[← Home](../README.md) · [Türkçe](../../moduller/07-ebelge.md) · 7 tables

| Table | Description |
|---|---|
| [`EFATURA_AYAR`](#efatura_ayar) | E-document settings (e-invoice, e-archive, e-delivery note) |
| [`EFATURA_FIRMA`](#efatura_firma) | List of registered e-invoice users |
| [`EIRSALIYE_FIRMA`](#eirsaliye_firma) | List of registered e-delivery note users |
| [`EFATURA_ESLESTIRME`](#efatura_eslestirme) | Matching definitions for incoming e-invoices |
| [`EFATURA_ESL_DETAY1`](#efatura_esl_detay1) | First-level details of an e-invoice matching |
| [`EFATURA_ESL_DETAY2`](#efatura_esl_detay2) | Second-level details of an e-invoice matching |
| [`EFATURA_OPSALAN`](#efatura_opsalan) | Optional fields added to e-invoices |

## EFATURA_AYAR

E-document settings (e-invoice, e-archive, e-delivery note)

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `FIRMA_KODU` | varchar | 25 | Company code |
| `MAIL_KONU` | varchar | 100 | Subject e-mail |
| `MAIL_CARI_MAIL` | smallint |  | E-mail address of the account |
| `CARI_SENARYO` | smallint |  | Scenario of the account |
| `CARI_HESAP` | smallint |  | Customer or vendor account |
| `ENTEGRATOR` | smallint |  | E-document service provider |
| `VERGIKODU_OTV` | varchar | 5 | Special consumption tax code |
| `GUNCELLEME_TARIHI` | timestamp |  | Update date |
| `PORTAL_USER` | varchar | 50 | Portal user name |
| `PORTAL_PWD` | varchar | 25 | Portal password |
| `WS_USER` | varchar | 50 | Web service user name |
| `WS_PWD` | varchar | 25 | Web service password |
| `EKLE_ACIKLAMA_2` | smallint |  | Option to add the second description |
| `EKLE_SAHISFRM_UNVAN` | smallint |  | Option to add the sole trader name |
| `EKLE_ACIK_ADRES` | smallint |  | Option to add the full address |
| `FATURA_NO_GUNCELLE` | smallint |  | Option to update the invoice number |
| `MAIL_SABLON` | blob |  | Email template |
| `MAIL_CARI_YETKDEP` | varchar | 30 | Department of the contact who gets the email |
| `CARI_GOND_TIPI` | smallint |  | How it is sent to the account |
| `DOSYA_OLARAK_EKLE` | smallint |  | Option to attach as a file |
| `OTMGONDER_EFATURA` | smallint |  | Option to send the e-Invoice automatically |
| `OTMGONDER_EARSIV` | smallint |  | Option to send the e-Archive invoice automatically |
| `CARIKYT_MAILKNT` | smallint |  | Option to check the email on the account record |
| `CARIKYT_VERGINOKNT` | smallint |  | Option to check the tax number on the account record |
| `OPS_YAZI_ILE` | smallint |  | Option to add the amount in words |
| `HRK_SERINO` | smallint |  | Serial number on the line option |
| `HRK_ACIKLAMA` | smallint |  | Description on the line option |
| `DISMODUL_BILG_GONDER` | smallint |  | Option to send external module data |
| `EKLE_CARI_BAKIYE` | smallint |  | Option to add the account balance |
| `VADE_EKLE` | smallint |  | Option to add the due date |
| `IMPORT_ORJ_STOK_ADI` | smallint |  | Option to use the original stock name on import |
| `TASLAK_DURUMU` | smallint |  | Draft status |
| `GUNCELLEME_TARIHI_IRS` | timestamp |  | Dispatch note update date |
| `TEDARIKCI_STKKODU_EKLE` | smallint |  | Option to add the supplier stock code |
| `FATURADAN_BILGI_AL` | smallint |  | Option to take data from the invoice |
| `KAPALI_FATURA_BILGILERI` | smallint |  | Closed invoice data option |
| `GONDERICI_POSTA_KUTUSU` | varchar | 250 | Sender mailbox |
| `EMAIL_GONDERILSIN` | smallint |  | Option to send an email |
| `DOVIZ_KUR_AKTAR` | smallint |  | Option to transfer the exchange rate |
| `IRS_EKLE_ACIKLAMA_2` | smallint |  | Option to add the second description on dispatch notes |
| `IRS_DISMODUL_BILG_GONDER` | smallint |  | Option to send external module data on dispatch notes |
| `IRS_VADE_EKLE` | smallint |  | Option to add the due date on dispatch notes |
| `IRS_OPS_YAZI_ILE` | smallint |  | Option to add the amount in words on dispatch notes |
| `IRS_EKLE_CARI_BAKIYE` | smallint |  | Option to add the account balance on dispatch notes |
| `IRS_TEDARIKCI_STKKODU_EKLE` | smallint |  | Option to add the supplier stock code on dispatch notes |
| `IRS_HRK_ACIKLAMA` | smallint |  | Description on the dispatch note line option |
| `IRS_HRK_SERINO` | smallint |  | Serial number on the dispatch note line option |
| `IRS_DOSYA_OLARAK_EKLE` | smallint |  | Option to attach the dispatch note as a file |
| `IRS_FATURA_NO_GUNCELLE` | smallint |  | Option to update the document number on dispatch notes |
| `IRS_TASLAK_DURUMU` | smallint |  | Draft status of the dispatch note |
| `IRS_OPS_SEVK_TARIHI` | smallint |  | Shipping date option on dispatch notes |
| `FATURA_HAREKET_FIYAT_YUVARLA` | smallint |  | Option to round the invoice line price |
| `HRK_SERINO_GTARIHI` | smallint |  | Warranty date of the serial number on the line option |
| `AUTO_GIB_MUKELLEF_SORGULAMA` | smallint |  | Option to query taxpayer status automatically |
| `FATURAHRSORT` | varchar | 40 | Sort field of the invoice lines |
| `FATURAHRSORT_DESC` | smallint |  | Descending sort option for invoice lines |
| `IRSALIYEHRSORT` | varchar | 40 | Sort field of the dispatch note lines |
| `IRSALIYEHRSORT_DESC` | smallint |  | Descending sort option for dispatch note lines |
| `IRSALIYEDEN_BILGI_AL` | smallint |  | Option to take data from the dispatch note |
| `DISMODUL_IRS_DESPATCH` | smallint |  | Option to write the external module dispatch note on the e-document |
| `IRSALIYE_FIYAT_SIFIR` | smallint |  | Option to send the dispatch note price as zero |
| `ADIS_DOSYA_OLARAK_EKLE` | smallint |  | Option to attach the check as a file |
| `ADIS_OPS_YAZI_ILE` | smallint |  | Option to add the amount in words on the check |
| `ADIS_HRK_ACIKLAMA` | smallint |  | Description on the check line option |
| `ADISYON_NO_GUNCELLE` | smallint |  | Option to update the check number |
| `EMUH_GVSTOPAJ_BOS` | smallint |  | Option to leave income tax withholding blank on e-Producer receipts |
| `ADIS_ODEME_ACIKLAMA` | smallint |  | Payment description on the check option |
| `EARS_TEKNOLOJIK_SERI` | smallint |  | Technological device serial option for e-Archive |
| `EFAT_TIBBICIHAZ_SERI` | smallint |  | Medical device serial option for e-Invoice |
| `IRS_MAIL_BOS` | smallint |  | Option to leave the email blank on dispatch notes |
| `EKLE_MUSTAHSIL_ADVEUNVAN` | smallint |  | Option to add name and title on producer receipts |

## EFATURA_FIRMA

List of registered e-invoice users

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `VERGI_NO` | varchar | 11 | Tax number |
| `TICARI_UNVANI` | varchar | 250 | Company name |
| `POSTA_KUTUSU` | varchar | 100 | E-document mailbox alias |
| `SURUM` | bigint |  | Version |

## EIRSALIYE_FIRMA

List of registered e-delivery note users

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `VERGI_NO` | varchar | 11 | Tax number |
| `TICARI_UNVANI` | varchar | 250 | Company name |
| `POSTA_KUTUSU` | varchar | 100 | E-document mailbox alias |
| `SURUM` | bigint |  | Version |

## EFATURA_ESLESTIRME

Matching definitions for incoming e-invoices

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `BLCRKODU` | bigint |  | Number of the linked record (`CARI.BLKODU`) |
| `FATURA_TIPI` | smallint |  | Invoice type |
| `KDV_ORANI` | double precision |  | VAT rate |
| `OIV_ORANI` | double precision |  | Communication tax rate |
| `VERGI_NO` | varchar | 11 | Tax number |
| `EARSIV` | smallint |  | E-archive invoice |
| `BLSTKODU` | bigint |  | Number of the linked record (`STOK.BLKODU`) |
| `BLHZMKODU` | bigint |  | Number of the linked record (`HIZMET.BLKODU`) |
| `TICARI_UNVANI` | varchar | 250 | Company name |
| `HAREKET_ESLESTIRME` | smallint |  | Line matching option |
| `TEK_SATIRA_BIRLESTIR` | smallint |  | Option to merge into one line |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLCRKODU` | [`CARI`](04-cari.md#cari) | matches BLKODU |
| `BLSTKODU` | [`STOK`](01-stok-kart.md#stok) | matches BLKODU |
| `BLHZMKODU` | [`HIZMET`](01-stok-kart.md#hizmet) | matches BLKODU |

## EFATURA_ESL_DETAY1

First-level details of an e-invoice matching

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `BLMASKODU` | bigint |  | Number of the parent record |
| `ADRES_KARSILASTIRMA` | varchar | 200 | Address comparison data |
| `XML_NODE` | varchar | 200 | XML node |
| `XML_KARSILASTIRMA` | varchar | 200 | XML comparison value |

## EFATURA_ESL_DETAY2

Second-level details of an e-invoice matching

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `BLMASKODU` | bigint |  | Number of the parent record |
| `KDV_ORANI` | double precision |  | VAT rate |
| `BLHZMKODU` | bigint |  | Number of the linked record (`HIZMET.BLKODU`) |
| `MODUL_KODU` | smallint |  | Module code |
| `VERGI_KODU` | varchar | 10 | Tax code |
| `HIZMET_ADI` | varchar | 250 | Service name |
| `BLESLKODU` | bigint |  | Number of the linked record (`EFATURA_ESLESTIRME.BLKODU`) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLHZMKODU` | [`HIZMET`](01-stok-kart.md#hizmet) | matches BLKODU |
| `BLESLKODU` | [`EFATURA_ESLESTIRME`](#efatura_eslestirme) | matches BLKODU * |

## EFATURA_OPSALAN

Optional fields added to e-invoices

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `ALAN_ADI` | varchar | 64 | Field name |
| `ALAN_ADI_XML` | varchar | 64 | XML field name |
| `MODUL_KODU` | varchar | 10 | Module code |
| `HASSASIYET` | smallint |  | Number of decimal places |
