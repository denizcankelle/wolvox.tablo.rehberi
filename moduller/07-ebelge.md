# e-Belge Modülü

[← Ana sayfa](../README.md) · 7 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`EFATURA_AYAR`](#efatura_ayar) | e-Belge (e-Fatura, e-Arşiv, e-İrsaliye) ayarları | 7 |
| [`EFATURA_FIRMA`](#efatura_firma) | e-Fatura kayıtlı kullanıcı listesi | 5 |
| [`EIRSALIYE_FIRMA`](#eirsaliye_firma) | e-İrsaliye kayıtlı kullanıcı listesi * | 5 |
| [`EFATURA_ESLESTIRME`](#efatura_eslestirme) | Gelen e-Fatura eşleştirme tanımları | 10 |
| [`EFATURA_ESL_DETAY1`](#efatura_esl_detay1) | e-Fatura eşleştirmesinin birinci düzey ayrıntıları | 2 |
| [`EFATURA_ESL_DETAY2`](#efatura_esl_detay2) | e-Fatura eşleştirmesinin ikinci düzey ayrıntıları | 7 |
| [`EFATURA_OPSALAN`](#efatura_opsalan) | e-Faturaya eklenen isteğe bağlı alanlar | 5 |

## EFATURA_AYAR

e-Belge (e-Fatura, e-Arşiv, e-İrsaliye) ayarları

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `FIRMA_KODU` | varchar | 25 | Firma kodu |
| `MAIL_KONU` | varchar | 100 | Konu e-postası |
| `MAIL_CARI_MAIL` | smallint |  | Carinin e-posta adresi |
| `CARI_SENARYO` | smallint |  | Carinin senaryosu |
| `CARI_HESAP` | smallint |  | Cari hesap |
| `ENTEGRATOR` | smallint |  | e-Belge entegratörü |

## EFATURA_FIRMA

e-Fatura kayıtlı kullanıcı listesi

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `VERGI_NO` | varchar | 11 | Vergi numarası |
| `TICARI_UNVANI` | varchar | 250 | Ticari unvan |
| `POSTA_KUTUSU` | varchar | 100 | e-Belge posta kutusu etiketi |
| `SURUM` | bigint |  | Sürüm |

## EIRSALIYE_FIRMA

e-İrsaliye kayıtlı kullanıcı listesi *

> Bu tablo tek kaynakta görüldü; adı ve alanları kendi kurulumunuzda kontrol edin.

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `VERGI_NO` | varchar | 11 | Vergi numarası |
| `TICARI_UNVANI` | varchar | 250 | Ticari unvan |
| `POSTA_KUTUSU` | varchar | 100 | e-Belge posta kutusu etiketi |
| `SURUM` | bigint |  | Sürüm |

## EFATURA_ESLESTIRME

Gelen e-Fatura eşleştirme tanımları

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `BLCRKODU` | bigint |  | Bağlı kaydın numarası (`CARI.BLKODU`) |
| `FATURA_TIPI` | smallint |  | Fatura tipi |
| `KDV_ORANI` | double precision |  | KDV oranı |
| `OIV_ORANI` | double precision |  | ÖİV oranı |
| `VERGI_NO` | varchar | 11 | Vergi numarası |
| `EARSIV` | smallint |  | e-Arşiv |
| `BLSTKODU` | bigint |  | Bağlı kaydın numarası (`STOK.BLKODU`) |
| `BLHZMKODU` | bigint |  | Bağlı kaydın numarası (`HIZMET.BLKODU`) |
| `TICARI_UNVANI` | varchar |  | Ticari unvan |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLCRKODU` | [`CARI`](04-cari.md#cari) | BLKODU ile eşleşir |
| `BLSTKODU` | [`STOK`](01-stok-kart.md#stok) | BLKODU ile eşleşir |
| `BLHZMKODU` | [`HIZMET`](01-stok-kart.md#hizmet) | BLKODU ile eşleşir |

## EFATURA_ESL_DETAY1

e-Fatura eşleştirmesinin birinci düzey ayrıntıları

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `BLMASKODU` | bigint |  | Bağlı olduğu üst kaydın numarası |

## EFATURA_ESL_DETAY2

e-Fatura eşleştirmesinin ikinci düzey ayrıntıları

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `BLMASKODU` | bigint |  | Bağlı olduğu üst kaydın numarası |
| `KDV_ORANI` | double precision |  | KDV oranı |
| `BLHZMKODU` | bigint |  | Bağlı kaydın numarası (`HIZMET.BLKODU`) |
| `MODUL_KODU` | smallint |  | Modül kodu |
| `VERGI_KODU` | varchar | 10 | Vergi kodu |
| `HIZMET_ADI` | varchar |  | Hizmet adı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLHZMKODU` | [`HIZMET`](01-stok-kart.md#hizmet) | BLKODU ile eşleşir |

## EFATURA_OPSALAN

e-Faturaya eklenen isteğe bağlı alanlar

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `ALAN_ADI` | varchar | 64 | Alan adı |
| `ALAN_ADI_XML` | varchar | 64 | XML alan adı |
| `MODUL_KODU` | varchar | 10 | Modül kodu |
| `HASSASIYET` | smallint |  | Ondalık basamak sayısı |
