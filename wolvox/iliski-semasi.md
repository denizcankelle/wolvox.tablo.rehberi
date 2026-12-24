# Tablo İlişki Şeması

[← Ana sayfa](../README.md)

Veritabanında tanımlı yabancı anahtar yoktur; bağlantılar alan adlarından ve herkese açık sorgulardan çıkarıldı.

## Cari ve belgeler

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

## Stok ve fiyat

```mermaid
erDiagram
    STOK ||--o{ STOKHR : "BLSTKODU"
    STOK ||--o{ STOK_FIYAT : "BLSTKODU"
    STOK ||--o{ STOK_DEPO : "BLSTKODU"
    STOK ||--o{ STOK_BARKOD : "BLSTKODU"
    STOK ||--o{ STOK_TEDARIKCI : "BLSTKODU"
    STOK ||--o{ FATURAHR : "BLSTKODU"
```

## Belge başlığı ve satırları

```mermaid
erDiagram
    FATURA ||--o{ FATURAHR : "BLFTKODU"
    FATURA ||--o{ FATURA_KDV : "BLFTKODU"
    SIPARIS ||--o{ SIPARISHR : "BLMASKODU"
    TEKLIF ||--o{ TEKLIFHR : "BLMASKODU"
    IRSALIYE ||--o{ IRSALIYEHR : "BLIRKODU"
```

## Finans

```mermaid
erDiagram
    BANKA_HESAP ||--o{ BANKAHR : "BLHSKODU"
    BANKA_HESAP ||--o{ CEK_SENET : "BLBNHSKODU"
    CEK_SENET ||--o{ CEK_SENET_DT : "BLCSKODU"
```
