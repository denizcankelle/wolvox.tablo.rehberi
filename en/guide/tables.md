# Most Used Tables and Codes

[← Home](../README.md)

## Where to start

| Looking for | Table |
|---|---|
| Customers, vendors | [`CARI`](../modules/04-cari.md#cari), [`CARI_ADRES`](../modules/04-cari.md#cari_adres), [`CARI_YETKILI`](../modules/04-cari.md#cari_yetkili) |
| Account movements, balance | [`CARIHR`](../modules/04-cari.md#carihr) |
| Item card | [`STOK`](../modules/01-stok-kart.md#stok), [`STOK_BARKOD`](../modules/01-stok-kart.md#stok_barkod), [`STOK_BIRIMLERI`](../modules/01-stok-kart.md#stok_birimleri) |
| Stock quantity and movements | [`STOKHR`](../modules/02-stok-hareket.md#stokhr) |
| Warehouse | [`DEPO`](../modules/02-stok-hareket.md#depo), [`STOK_DEPO`](../modules/02-stok-hareket.md#stok_depo) |
| Prices | [`STOK_FIYAT`](../modules/03-fiyat.md#stok_fiyat), [`STOK_FIYAT_TANIM`](../modules/03-fiyat.md#stok_fiyat_tanim), [`STOK_FIYAT_LISTE`](../modules/03-fiyat.md#stok_fiyat_liste) |
| Invoice | [`FATURA`](../modules/06-fatura.md#fatura), [`FATURAHR`](../modules/06-fatura.md#faturahr) |
| Delivery note | [`IRSALIYE`](../modules/08-irsaliye.md#irsaliye), [`IRSALIYEHR`](../modules/08-irsaliye.md#irsaliyehr) |
| Order | [`SIPARIS`](../modules/09-siparis.md#siparis), [`SIPARISHR`](../modules/09-siparis.md#siparishr), [`SIPARIS_TESLIM_DETAY`](../modules/09-siparis.md#siparis_teslim_detay) |
| Quotation | [`TEKLIF`](../modules/09-siparis.md#teklif), [`TEKLIFHR`](../modules/09-siparis.md#teklifhr) |
| Cash | [`KASA`](../modules/10-kasa-banka.md#kasa), [`KASAHR`](../modules/10-kasa-banka.md#kasahr) |
| Bank | [`BANKA_HESAP`](../modules/10-kasa-banka.md#banka_hesap), [`BANKAHR`](../modules/10-kasa-banka.md#bankahr) |
| Cheques and notes | [`CEK_SENET`](../modules/11-cek-doviz.md#cek_senet), [`CEK_SENET_DT`](../modules/11-cek-doviz.md#cek_senet_dt) |
| Exchange rates | [`DOVIZ`](../modules/11-cek-doviz.md#doviz) |
| Groups, brands, models | [`GRUP`](../modules/01-stok-kart.md#grup), [`GRUP_ARA`](../modules/01-stok-kart.md#grup_ara), [`GRUP_ALT`](../modules/01-stok-kart.md#grup_alt), [`MARKA`](../modules/01-stok-kart.md#marka), [`MODEL`](../modules/01-stok-kart.md#model) |
| Production | [`MRP_EMIRLERI`](../modules/12-uretim.md#mrp_emirleri), [`BASIT_URETIM`](../modules/12-uretim.md#basit_uretim) |
| Technical service | [`SERVIS`](../modules/15-servis.md#servis), [`SERVISHR`](../modules/15-servis.md#servishr) |
| Restaurant | [`ADISYONFIS`](../modules/17-restoran.md#adisyonfis), [`ADISYONHAREKET`](../modules/17-restoran.md#adisyonhareket) |
| Hotel | [`OTEL_REZERVASYON`](../modules/18-otel.md#otel_rezervasyon), [`OTEL_FOLIOHR`](../modules/18-otel.md#otel_foliohr) |
| Who changed what? | [`DEGISIM_LOG`](../modules/19-sistem.md#degisim_log), [`STOK_FIYAT_DEGISIM_LOG`](../modules/03-fiyat.md#stok_fiyat_degisim_log) |

## Basic concepts

### Database name

Each company, working year and module has its own database: `WOLVOX<version>_<company>_<year>_<module>`. Items, accounts and invoices are in the `WOLVOX` module. The general ledger (`HESAP_PLANI`, `YEVMIYE`, `YEVMIYEHR`) is in the `GMUHASEBE` database; its fields were not found in public sources, so it is not in this guide.

### Firebird or SQL Server?

The program works with both and the table and field names are the same. The reports here use syntax common to both.

### Naming rules

| Pattern | Meaning |
|---|---|
| `BLKODU` | Record number (primary key) |
| `BLCRKODU`, `BLSTKODU`, `BLFTKODU` | `BLKODU` of the linked account, item, invoice |
| `BLMASKODU` | Parent record of a line |
| `...HR` | Movement or line table |
| `KPB_`, `_KPB` | Amount in local currency |
| `DVZ_`, `_DVZ` | Amount in foreign currency |
| `GM_`, `MUH_` | General ledger link |
| `SILINDI`, `IPTAL` | Deleted or cancelled record |

### Deleted records

Deleted movements stay in the table. Filter with `SILINDI = 0` in `CARI`, `CARIHR`, `STOKHR`, `FATURA`, `IRSALIYE`, `SIPARIS`, `KASAHR` and `CEK_SENET`. [`STOK`](../modules/01-stok-kart.md#stok), [`STOK_FIYAT`](../modules/03-fiyat.md#stok_fiyat), [`FATURAHR`](../modules/06-fatura.md#faturahr) and [`DOVIZ`](../modules/11-cek-doviz.md#doviz) do not have this field.

## Code lists

The codes come from public sources, not from an official list. Before writing a report, open a record in the program and compare it with the value in the database.

### `STOK_FIYAT.ALIS_SATIS`: price direction

| Code | Meaning |
|---|---|
| 1 | Purchase |
| 2 | Sales |

### `STOK_FIYAT.KPB_MI`: price currency

| Code | Meaning |
|---|---|
| 1 | Local currency |
| 2 | Foreign currency |

### `STOKHR.TUTAR_TURU`: direction of a stock movement

| Code | Meaning |
|---|---|
| 0 | Out |
| 1 | In |

### `FATURA.EFATURA_DURUM`: e-invoice sending

| Code | Meaning |
|---|---|
| 1 | Waiting |
| 2 | Sent |

### `FATURA.EFATURA_SENARYO`: e-invoice scenario

| Code | Meaning |
|---|---|
| 1 | Basic |
| 2 | Commercial |

### `SIPARIS.SIPARIS_TURU`: order direction

| Code | Meaning |
|---|---|
| 1 | Sales |
| 2 | Purchase |

### `TEKLIF.TEKLIF_DURUMU`: quotation status

| Code | Meaning |
|---|---|
| 1 | Open |
| 3 | Approved |
| 6 | Rejected or cancelled |

### `IRSALIYE.IRSALIYE_DURUMU`: delivery note status

| Code | Meaning |
|---|---|
| 1 | Not invoiced |
| 3 | Invoiced |

### `CARIHR.ISLEM_TURU`: source of an account movement

| Code | Meaning |
|---|---|
| 1 | Manual or opening |
| 3 | Bank |
| 7, 8 | Cheques and notes |
| 9 | Invoice |
| 12 | Transfer, offset |
| 13 | Expense |

### `CEK_SENET.EVRAK_TURU`: document type

| Code | Meaning |
|---|---|
| 1 | Customer cheque |
| 2 | Customer note |
| 3 | Own cheque |
| 4 | Own note |

### Note: `FATURA_DURUMU` and `FATURA_TIPI`

Published sales reports filter sales invoices with `FATURA_DURUMU = 1`. Another source describes `FATURA_TIPI` for the same purpose and says it has the same value everywhere in some installations. Look at how both are spread in your own data:

```sql
SELECT FATURA_DURUMU, FATURA_TIPI, COUNT(*)
FROM FATURA
GROUP BY FATURA_DURUMU, FATURA_TIPI;
```
