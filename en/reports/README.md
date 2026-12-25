# Reports

[← Home](../README.md)

| Report | What it shows |
|---|---|
| [Account ageing](01-cari-yaslandirma.sql) | Net receivables by days overdue |
| [Account balances](02-cari-bakiye.sql) | Debit, credit and balance of each account |
| [Account statement](03-cari-ekstre.sql) | Movements of one account in a date range |
| [Stock on hand](04-stok-durumu.sql) | Quantity in, out and on hand by warehouse |
| [Monthly sales](05-aylik-satis.sql) | Monthly sales invoices, excluding and including VAT |
| [Best-selling items](06-en-cok-satan-urunler.sql) | Quantity and amount by item on sales invoices |
| [Open sales orders](07-acik-siparisler.sql) | Order lines not delivered yet |
| [Slow-moving stock](08-hareketsiz-stok.sql) | Items in stock with no issues for 180 days |
| [Sales price list](09-satis-fiyat-listesi.sql) | Sales prices of items excluding VAT |
| [Cash balances](10-kasa-bakiyesi.sql) | Cash received, paid out and balance |
| [Cheque and note due dates](11-cek-senet-vade.sql) | Due dates of cheques and notes not fully paid |
| [VAT summary](12-kdv-ozeti.sql) | Tax base and VAT by rate on sales invoices |
| [Items below minimum stock](13-asgari-stok.sql) | Items below the minimum quantity by warehouse |
| [Open purchase orders](14-acik-satinalma-siparisleri.sql) | Purchase order lines not received yet |
| [Dispatch notes not invoiced](15-faturalanmamis-irsaliyeler.sql) | Dispatch notes without an invoice |
| [Sales by salesperson](16-satis-elemani-cirosu.sql) | Invoice count and sales excluding VAT by salesperson |
| [Bank balances](17-banka-bakiyeleri.sql) | Debit, credit and balance by bank account |
| [Statement with running balance](18-yuruyen-bakiyeli-ekstre.sql) | Transactions of an account with the balance on every line |
| [Unpaid instalments](19-odenmemis-taksitler.sql) | Overdue and pending instalments |
| [Restaurant sales by product](20-adisyon-urun-satisi.sql) | Quantity and amount of products on restaurant checks |
| [Hotel arrivals](21-otel-giris-listesi.sql) | Reservations arriving between two dates |

## Before you run them

- The queries use syntax common to Firebird and SQL Server.
- Connect to the database of the right year and module; choose the `WOLVOX` module.
- Change the dates and the account code inside the query.
- The sales reports assume `FATURA_DURUMU = 1`; check the code in your own data.
- The queries were tested with made-up data, not on a real Wolvox database.
