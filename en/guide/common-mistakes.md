# Common Mistakes

[← Home](../README.md)

## The balance is higher than in the program

Deleted movements stay in the table. Add `SILINDI = 0` to every movement query and also `IPTAL = 0` for document headers.

```sql
SELECT SUM(COALESCE(KPB_BTUT, 0) - COALESCE(KPB_ATUT, 0))
FROM CARIHR
WHERE COALESCE(SILINDI, 0) = 0;
```

## The "SILINDI" column is not found

Use `AKTIF` in [`STOK`](../modules/01-stok-kart.md#stok). Filter [`FATURAHR`](../modules/06-fatura.md#faturahr) lines by `SILINDI` and `IPTAL` on the [`FATURA`](../modules/06-fatura.md#fatura) header.

## Last year's records are missing

Each working year is a separate database. On SQL Server combine the two databases by their full names; Firebird does not join two files in one query, so run the query twice.

## The ledger tables are missing

The chart of accounts and journals are in the database of the `GMUHASEBE` module, not in the `WOLVOX` database.

## Local and foreign currency are mixed up

`KPB_` amounts are in local currency and `DVZ_` amounts in foreign currency. Do not add `DVZ_` amounts of different currencies; group them by `DOVIZ_BIRIMI`.

## The current rate is wrong

The rate in [`DOVIZ`](../modules/11-cek-doviz.md#doviz) may be old if it is updated by hand. Use the rate on the document (`DOVIZ_ALIS`, `DOVIZ_SATIS`); if `PARA_ORANI` is 100, divide the rate by 100.

## The invoice total does not match the lines

Bottom discounts, rounding and VAT withholding are on the header. Use `FATURA.TOPLAM_GENEL_KPB` for the document total.

## Updating the live database

The queries here only read data. Running `UPDATE` or `DELETE` directly can break linked movements; make corrections in the program.
