# Changelog

[← Home](README.md) · [Türkçe](../DEGISIKLIKLER.md)

## 1.3.0 (2026-12-25)

- 15 new tables: 9 hotel tables (settings, AKBS notifications, switchboard, department messages and others), production cost, cash register log and system tables
- 1,948 new fields and 155 new relationships; the field lists of all tables except `AYAR` and `OKC_ANDROID_SATIS` are now complete
- The length of 12 text fields that were empty was filled in

## 1.2.0 (2026-12-25)

- Names were compared with the column list of a Wolvox 9 installation: the `*` mark was removed from 289 tables and 103 fields
- `*` was added to 2 fields missing from that list: `ADISYON_DISKO_FIYAT.BLSTKODU` and `OTEL_LOG.ESKI_ODA_ADI`

## 1.1.0 (2026-12-25)

- `STOK_FIYAT_LISTE` and `STOK_FIYAT_LISTE_DT` were found in a second source, so their `*` mark was removed
- The list of sources was extended

## 1.0.0 (2026-12-25)

- First version: 19 modules, 374 tables, 5,218 fields, 12 ready-made reports and the search page, in Turkish and English
