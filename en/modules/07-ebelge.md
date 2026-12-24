# E-documents

[← Home](../README.md) · [Türkçe](../../moduller/07-ebelge.md) · 7 tables

| Table | Description |
|---|---|
| [`EFATURA_AYAR`](#efatura_ayar) | E-document settings (e-invoice, e-archive, e-delivery note) |
| [`EFATURA_FIRMA`](#efatura_firma) | List of registered e-invoice users |
| [`EIRSALIYE_FIRMA`](#eirsaliye_firma) | List of registered e-delivery note users * |
| [`EFATURA_ESLESTIRME`](#efatura_eslestirme) | Matching definitions for incoming e-invoices |
| [`EFATURA_ESL_DETAY1`](#efatura_esl_detay1) | First-level details of an e-invoice matching |
| [`EFATURA_ESL_DETAY2`](#efatura_esl_detay2) | Second-level details of an e-invoice matching |
| [`EFATURA_OPSALAN`](#efatura_opsalan) | Optional fields added to e-invoices |

## EFATURA_AYAR

E-document settings (e-invoice, e-archive, e-delivery note)

> The field list is not complete; only fields with a clear meaning are listed.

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

List of registered e-delivery note users *

> This table was seen in only one source; check its name and fields in your installation.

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

> The field list is not complete; only fields with a clear meaning are listed.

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
| `TICARI_UNVANI` | varchar |  | Company name |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLCRKODU` | [`CARI`](04-cari.md#cari) | matches BLKODU |
| `BLSTKODU` | [`STOK`](01-stok-kart.md#stok) | matches BLKODU |
| `BLHZMKODU` | [`HIZMET`](01-stok-kart.md#hizmet) | matches BLKODU |

## EFATURA_ESL_DETAY1

First-level details of an e-invoice matching

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `BLMASKODU` | bigint |  | Number of the parent record |

## EFATURA_ESL_DETAY2

Second-level details of an e-invoice matching

> The field list is not complete; only fields with a clear meaning are listed.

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
| `HIZMET_ADI` | varchar |  | Service name |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLHZMKODU` | [`HIZMET`](01-stok-kart.md#hizmet) | matches BLKODU |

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
