# İthalat Modülü

[← Ana sayfa](../README.md) · 5 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`ITHALAT`](#ithalat) | İthalat dosyaları | 29 |
| [`ITHALAT_GIRIS`](#ithalat_giris) | İthalat girişleri | 11 |
| [`ITHALAT_GIRIS_STOK`](#ithalat_giris_stok) | İthalat girişindeki stoklar | 18 |
| [`ITHALAT_GIRIS_MALIYET`](#ithalat_giris_maliyet) | İthalat girişinin ek maliyetleri | 9 |
| [`ITHALAT_GIRIS_SERINO`](#ithalat_giris_serino) | İthalat girişinin seri numaraları | 15 |

## ITHALAT

İthalat dosyaları

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `KODU` | varchar | 30 | Kod |
| `ACIKLAMA` | varchar | 100 | Açıklama |
| `DURUMU` | smallint |  | Durum |
| `ACILIS_TARIHI` | timestamp |  | Açılış tarihi |
| `KAPANIS_TARIHI` | timestamp |  | Kapanış tarihi |
| `BLCRKODU` | bigint |  | Bağlı kaydın numarası (`CARI.BLKODU`) |
| `ULKE_TIPI` | smallint |  | Ülke tipi |
| `ULKE_KODU` | varchar | 10 | Ülke kodu |
| `ULKE_ADI` | varchar | 50 | Ülke adı |
| `TESLIM_SEKLI` | smallint |  | Teslim şekli |
| `ODEME_SEKLI` | smallint |  | Ödeme şekli |
| `HESAP` | varchar | 6 | Hesap |
| `GUMRUK_KODU` | varchar | 10 | Gümrük kodu |
| `GUMRUK_ADI` | varchar | 100 | Gümrük adı |
| `TASIMA_SEKLI` | smallint |  | Taşıma şekli |
| `MENSEI_ULKE_TIPI` | smallint |  | Menşe ülke tipi |
| `MENSEI_ULKE_KODU` | varchar | 10 | Menşe ülke kodu |
| `MENSEI_ULKE_ADI` | varchar | 50 | Menşe ülke adı |
| `KAYDEDEN` | varchar | 20 | Kaydı açan kullanıcı |
| `DEGISTIREN` | varchar | 20 | Son değiştiren kullanıcı |
| `KAYIT_TARIHI` | timestamp |  | Kayıt zamanı |
| `DEGISTIRME_TARIHI` | timestamp |  | Son değişiklik zamanı |
| `SUBE_KODU` | varchar | 30 | Şube kodu |
| `STOK_HESAP_KODU` | varchar | 30 | Stok hesap kodu |
| `GUMRUK_BYN_TARIHI` | timestamp |  | Gümrük beyanname tarihi |
| `GUMRUK_BYN_NO` | varchar | 30 | Gümrük beyanname numarası |
| `TASIYICI_BLCRKODU` | bigint |  | Bağlı kaydın numarası (`CARI.BLKODU`) |
| `GUMRUK_MUSAVIR_BLCRKODU` | bigint |  | Bağlı kaydın numarası (`CARI.BLKODU`) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLCRKODU` | [`CARI`](04-cari.md#cari) | BLKODU ile eşleşir |
| `TASIYICI_BLCRKODU` | [`CARI`](04-cari.md#cari) | BLKODU ile eşleşir * |
| `GUMRUK_MUSAVIR_BLCRKODU` | [`CARI`](04-cari.md#cari) | BLKODU ile eşleşir * |

## ITHALAT_GIRIS

İthalat girişleri

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `KODU` | varchar | 30 | Kod |
| `ACIKLAMA` | varchar | 100 | Açıklama |
| `TARIHI` | timestamp |  | Tarih |
| `KAYDEDEN` | varchar | 20 | Kaydı açan kullanıcı |
| `DEGISTIREN` | varchar | 20 | Son değiştiren kullanıcı |
| `KAYIT_TARIHI` | timestamp |  | Kayıt zamanı |
| `DEGISTIRME_TARIHI` | timestamp |  | Son değişiklik zamanı |
| `SUBE_KODU` | varchar | 30 | Şube kodu |
| `DEPO_ADI` | varchar | 30 | Depo adı |
| `ITHALAT_BLKODU` | bigint |  | Bağlı kaydın numarası (`ITHALAT.BLKODU`) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `ITHALAT_BLKODU` | [`ITHALAT`](#ithalat) | BLKODU ile eşleşir * |

## ITHALAT_GIRIS_STOK

İthalat girişindeki stoklar

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `BLMASKODU` | bigint |  | Bağlı olduğu üst kaydın numarası |
| `BLFHKODU` | bigint |  | Bağlı kaydın numarası (`FATURAHR.BLKODU`) |
| `MIKTARI` | double precision |  | Miktar |
| `KPB_FIYATI` | double precision |  | Fiyat (yerel para) |
| `KPB_FIYATI_SON` | double precision |  | Son fiyat (yerel para) |
| `KPB_TUTARI` | double precision |  | Tutar (yerel para) |
| `KPB_TUTARI_SON` | double precision |  | Son tutar (yerel para) |
| `DVZ_FIYATI` | double precision |  | Fiyat (döviz) |
| `DVZ_FIYATI_SON` | double precision |  | Son fiyat (döviz) |
| `DVZ_TUTARI` | double precision |  | Tutar (döviz) |
| `DVZ_TUTARI_SON` | double precision |  | Son tutar (döviz) |
| `DOVIZ_ALIS` | double precision |  | Belge anındaki alış kuru |
| `DOVIZ_SATIS` | double precision |  | Belge anındaki satış kuru |
| `KPB_EKMLY_FIYATI` | double precision |  | Ek maliyet fiyatı, ana para birimi |
| `KPB_EKMLY_TUTARI` | double precision |  | Ek maliyet tutarı, ana para birimi |
| `DVZ_EKMLY_FIYATI` | double precision |  | Ek maliyet fiyatı, döviz |
| `DVZ_EKMLY_TUTARI` | double precision |  | Ek maliyet tutarı, döviz |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLMASKODU` | [`ITHALAT_GIRIS`](#ithalat_giris) | BLKODU ile eşleşir * |
| `BLFHKODU` | [`FATURAHR`](06-fatura.md#faturahr) | BLKODU ile eşleşir |

## ITHALAT_GIRIS_MALIYET

İthalat girişinin ek maliyetleri

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `BLMASKODU` | bigint |  | Bağlı olduğu üst kaydın numarası |
| `BLFHKODU` | bigint |  | Bağlı kaydın numarası (`FATURAHR.BLKODU`) |
| `DAGITIM_SEKLI` | smallint |  | Dağıtım şekli |
| `DAGITIM_TUTARI` | double precision |  | Dağıtım tutarı |
| `BLFORMULKODU` | bigint |  | Bağlı kaydın numarası (`ENBOY_FORMUL_TANIM.BLKODU`) |
| `TUM_URUNLERE_YANSIT` | smallint |  | Bütün ürünlere yansıtma seçeneği |
| `DAGITILAN_TUTAR` | double precision |  | Dağıtılan tutar |
| `DAGITIM_BLFHKODLARI` | varchar | 500 | Dağıtımın yapıldığı fatura satırları |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLMASKODU` | [`ITHALAT_GIRIS`](#ithalat_giris) | BLKODU ile eşleşir * |
| `BLFHKODU` | [`FATURAHR`](06-fatura.md#faturahr) | BLKODU ile eşleşir |
| `BLFORMULKODU` | [`ENBOY_FORMUL_TANIM`](01-stok-kart.md#enboy_formul_tanim) | BLKODU ile eşleşir |

## ITHALAT_GIRIS_SERINO

İthalat girişinin seri numaraları

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `BLSTKODU` | bigint |  | Bağlı kaydın numarası (`STOK.BLKODU`) |
| `TUTAR_TURU` | smallint |  | Hareketin yönü (1 giriş, 0 çıkış) |
| `SERINO` | varchar | 100 | Seri numarası |
| `ANA_SERINO` | varchar | 100 | Ana seri numarası |
| `TARIHI` | timestamp |  | Tarih |
| `OZEL_KODU` | varchar | 20 | Özel kod |
| `ACIKLAMA` | varchar | 60 | Açıklama |
| `GARANTI_TARIHI` | timestamp |  | Garanti tarihi |
| `SERVIS_NO` | varchar | 30 | Servis fişi numarası |
| `MIKTARI` | double precision |  | Miktar |
| `SON_KULLANMA_TARIHI` | timestamp |  | Son kullanma tarihi |
| `URETIM_TARIHI` | timestamp |  | Üretim tarihi |
| `BLIHKODU` | bigint |  | Bağlı kaydın numarası (`ITHALAT_GIRIS_STOK.BLKODU`) |
| `BLIGKODU` | bigint |  | Bağlı kaydın numarası (`ITHALAT_GIRIS.BLKODU`) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLSTKODU` | [`STOK`](01-stok-kart.md#stok) | BLKODU ile eşleşir |
| `BLIGKODU` | [`ITHALAT_GIRIS`](#ithalat_giris) | BLKODU ile eşleşir * |
| `BLIHKODU` | [`ITHALAT_GIRIS_STOK`](#ithalat_giris_stok) | BLKODU ile eşleşir * |
