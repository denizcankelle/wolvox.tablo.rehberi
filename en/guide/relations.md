# Table Relations

[← Home](../README.md)

The database has no foreign keys defined; the links were worked out from field names and public queries.

## Accounts and documents

```mermaid
erDiagram
    CARI ||--o{ CARIHR : "BLCRKODU"
    CARI ||--o{ FATURA : "BLCRKODU"
    CARI ||--o{ IRSALIYE : "BLCRKODU"
    CARI ||--o{ SIPARIS : "BLCRKODU"
    CARI ||--o{ TEKLIF : "BLCRKODU"
    CARI ||--o{ CEK_SENET : "BLCRKODU"
    CARI ||--o{ CARI_ADRES : "BLCRKODU"
```

## Items and prices

```mermaid
erDiagram
    STOK ||--o{ STOKHR : "BLSTKODU"
    STOK ||--o{ STOK_FIYAT : "BLSTKODU"
    STOK ||--o{ STOK_DEPO : "BLSTKODU"
    STOK ||--o{ STOK_BARKOD : "BLSTKODU"
    STOK ||--o{ STOK_TEDARIKCI : "BLSTKODU"
    STOK ||--o{ FATURAHR : "BLSTKODU"
```

## Document headers and lines

```mermaid
erDiagram
    FATURA ||--o{ FATURAHR : "BLFTKODU"
    FATURA ||--o{ FATURA_KDV : "BLFTKODU"
    SIPARIS ||--o{ SIPARISHR : "BLMASKODU"
    TEKLIF ||--o{ TEKLIFHR : "BLMASKODU"
    IRSALIYE ||--o{ IRSALIYEHR : "BLIRKODU"
```

## Finance

```mermaid
erDiagram
    BANKA_HESAP ||--o{ BANKAHR : "BLHSKODU"
    BANKA_HESAP ||--o{ CEK_SENET : "BLBNHSKODU"
    CEK_SENET ||--o{ CEK_SENET_DT : "BLCSKODU"
```
