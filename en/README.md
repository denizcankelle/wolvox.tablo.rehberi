[Türkçe](../README.md)

# Akınsoft Wolvox Table Guide

English reference for the Akınsoft Wolvox ERP 8 and 9 database (Firebird or SQL Server), split into modules. 389 tables and 7,166 fields with their types, descriptions, codes and relations.

> **Note:** The descriptions were prepared with the help of AI. This is not official documentation and may contain mistakes. Most field descriptions were worked out from the field names. Check against your own database before use.

**[Search tables, fields and ready-made queries](https://denizcankelle.github.io/wolvox.tablo.rehberi/en/)** (works on phones too).

## Modules

| Module | Tables |
|---|---|
| [Item Cards](modules/01-stok-kart.md) | 30 |
| [Stock Movements and Warehouses](modules/02-stok-hareket.md) | 16 |
| [Prices, Discounts and Campaigns](modules/03-fiyat.md) | 22 |
| [Customers and Vendors](modules/04-cari.md) | 15 |
| [CRM and Follow-up](modules/05-crm.md) | 18 |
| [Invoices](modules/06-fatura.md) | 17 |
| [E-documents](modules/07-ebelge.md) | 7 |
| [Delivery Notes and Shipping](modules/08-irsaliye.md) | 10 |
| [Orders and Quotations](modules/09-siparis.md) | 15 |
| [Cash and Bank](modules/10-kasa-banka.md) | 22 |
| [Cheques, Notes and Currency](modules/11-cek-doviz.md) | 7 |
| [Production (MRP)](modules/12-uretim.md) | 41 |
| [Cost Accounting](modules/13-maliyet.md) | 14 |
| [Imports](modules/14-ithalat.md) | 5 |
| [Technical Service](modules/15-servis.md) | 16 |
| [Retail and Quick Sales](modules/16-perakende.md) | 17 |
| [Restaurant](modules/17-restoran.md) | 30 |
| [Hotel](modules/18-otel.md) | 66 |
| [System and Settings](modules/19-sistem.md) | 21 |

## Other files

- [List of all tables](https://denizcankelle.github.io/wolvox.tablo.rehberi/en/tablolar.html): a separate page for each table
- [Quick start: most used tables, basic concepts and codes](guide/tables.md)
- [Ready-made reports](reports/README.md): account ageing, balances, statement, stock, sales, open orders, price list, cash, cheques and notes, VAT, minimum stock, dispatch notes not invoiced, salespeople, banks, instalments, restaurant, hotel
- [Table relations](guide/relations.md) ([view on the site](https://denizcankelle.github.io/erp.tablo.rehberi/en/sema/akinsoft-wolvox.html))
- [Common mistakes](guide/common-mistakes.md)
- [Checking against your own system](../dogrulama/README.md) (in Turkish)
- [Changelog](CHANGELOG.md)

Search all programs together and compare their tables: [ERP Table Guide](https://denizcankelle.github.io/erp.tablo.rehberi/en/)

AI tools such as Claude can read table and field names straight from this guide: [AI connection (MCP)](https://github.com/denizcankelle/erp.tablo.rehberi/blob/main/mcp/README.md#english)

## Reading notes

- **Marks:** `*` means the table or field was seen in only one source; check it in your installation. Unmarked tables appear in at least two separate sources. In relationships, `*` means the link was worked out from the table or field name. Fields marked "Meaning not known" appear in the sources, but their meaning is unclear.
- **Types** are Firebird types. SQL Server installations use their equivalents (such as `datetime` for `timestamp`).
- **Not included:** temporary tables (starting with `PTMP_`), hotel settings tables and fields whose meaning is not clear from the name.
- The sample queries only read data.

## How it was prepared

Table, field and type names were read from the public field list of a demo database and compared with two MIT-licensed repositories that describe a separate Wolvox installation. The names were also compared with the column list of a Wolvox 9 installation. 386 tables appear in at least two sources. The descriptions were written for this guide. The reports were run on DuckDB with made-up data, not on a real Wolvox database, and the results were compared with values worked out by hand.

## Sources

- [acaksan/wol-woo-Entegrasyon](https://github.com/acaksan/wol-woo-Entegrasyon), MIT: table and field names
- [Ozcelik-Anil/akinsofterp](https://github.com/Ozcelik-Anil/akinsofterp), MIT: main tables, naming rules and codes
- [Birikim Teknoloji: sales report by price list](http://www.birikimteknoloji.com/index.php/kurumsal/ak%C4%B1nsoft-wolvox-efaturadestek-ear%C5%9Fiv-destek-eirsaliye-destek/110-wolvox-erp-program%C4%B1-fiyat-listesine-g%C3%B6re-sat%C4%B1%C5%9F-raporu.html) (in Turkish): names of the price list tables

Only table, field and type names were taken from a public review of a demo database that has no licence stated. A public Wolvox 9 invoice integration project with no licence stated was used only for table, field and type names; no data or code was taken. No text was copied from Akınsoft documents.

## Contributing

If you see a missing or wrong description, fill in the [correction form](https://github.com/denizcankelle/wolvox.tablo.rehberi/issues/new?template=fix-description.yml) or open a pull request. Do not share real company data, passwords or connection details. The English texts are in `ceviri/en.json`; after a change, run `python arac/veri_uret.py`, `python arac/en_uret.py`, `python arac/sayfa_uret.py` and `python arac/denetle.py` in this order. GitHub runs the same check automatically.

## License

[Apache 2.0](../LICENSE). Notices are in the [NOTICE](../NOTICE) file.

Akınsoft and Wolvox are trademarks of Akınsoft. This project is not affiliated with Akınsoft.
