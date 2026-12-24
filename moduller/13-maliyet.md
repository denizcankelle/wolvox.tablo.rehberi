# Maliyet Muhasebesi Modülü

[← Ana sayfa](../README.md) · 14 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`MLYMUH_DONEM`](#mlymuh_donem) | Maliyet muhasebesi dönemleri * | 4 |
| [`MLYMUH_DAGITIM`](#mlymuh_dagitim) | Gider dağıtım tanımları * | 5 |
| [`MLYMUH_DAGITIM_DETAY`](#mlymuh_dagitim_detay) | Gider dağıtımının satırları * | 4 |
| [`MLYMUH_GENEL_GIDER`](#mlymuh_genel_gider) | Genel üretim giderleri * | 9 |
| [`MLYMUH_GENEL_GIDER_HESKODU`](#mlymuh_genel_gider_heskodu) | Genel giderin muhasebe hesapları * | 5 |
| [`MM_DONEM`](#mm_donem) | Maliyet merkezi dönemleri * | 5 |
| [`MM_GIDER`](#mm_gider) | Maliyet merkezi giderleri * | 5 |
| [`MM_GIDER_DETAY`](#mm_gider_detay) | Maliyet merkezi giderinin satırları * | 4 |
| [`MM_DAGITIM_GIDER`](#mm_dagitim_gider) | Dağıtılan giderler * | 11 |
| [`MM_DAGITIM_URETIM`](#mm_dagitim_uretim) | Giderin üretimlere dağılımı * | 17 |
| [`MM_DAGITIM_YEVMIYE`](#mm_dagitim_yevmiye) | Gider dağıtımının yevmiye kayıtları * | 7 |
| [`MM_ILKMADDE`](#mm_ilkmadde) | İlk madde fişleri * | 11 |
| [`MM_ILKMADDE_DETAY`](#mm_ilkmadde_detay) | İlk madde fişinin satırları * | 21 |
| [`MM_ILKMADDE_SERINO`](#mm_ilkmadde_serino) | İlk madde satırının seri numaraları * | 10 |

## MLYMUH_DONEM

Maliyet muhasebesi dönemleri *

> Bu tablo tek kaynakta görüldü; adı ve alanları kendi kurulumunuzda kontrol edin.

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `BSL_TARIHI` | timestamp |  | Başlangıç tarihi |
| `BTS_TARIHI` | timestamp |  | Bitiş tarihi |
| `DAGITIM_TIPI2` | smallint |  | Dağıtım tipi 2 |

## MLYMUH_DAGITIM

Gider dağıtım tanımları *

> Bu tablo tek kaynakta görüldü; adı ve alanları kendi kurulumunuzda kontrol edin.

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `MODUL_KODU` | varchar | 15 | Modül kodu |
| `TOPLAM` | double precision |  | Toplam |
| `DAGITIM_TIPI` | smallint |  | Dağıtım tipi |
| `DAGITIM_BIRIMI` | varchar | 25 | Dağıtım birimi |

## MLYMUH_DAGITIM_DETAY

Gider dağıtımının satırları *

> Bu tablo tek kaynakta görüldü; adı ve alanları kendi kurulumunuzda kontrol edin.

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `BLMASKODU` | bigint |  | Bağlı olduğu üst kaydın numarası |
| `MODUL_KODU` | varchar | 15 | Modül kodu |
| `TUTAR` | double precision |  | Tutar |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLMASKODU` | [`MLYMUH_DAGITIM`](#mlymuh_dagitim) | BLKODU ile eşleşir * |

## MLYMUH_GENEL_GIDER

Genel üretim giderleri *

> Bu tablo tek kaynakta görüldü; adı ve alanları kendi kurulumunuzda kontrol edin.

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `KODU` | varchar | 30 | Kod |
| `ADI` | varchar | 50 | Ad |
| `ACIKLAMA` | varchar | 100 | Açıklama |
| `BIRIMI` | varchar | 15 | Birim |
| `TIPI` | smallint |  | Tip |
| `MODUL_KODU` | varchar | 10 | Modül kodu |
| `DURUMU` | smallint |  | Durum |
| `SIRA_NO` | smallint |  | Sıra numarası |

## MLYMUH_GENEL_GIDER_HESKODU

Genel giderin muhasebe hesapları *

> Bu tablo tek kaynakta görüldü; adı ve alanları kendi kurulumunuzda kontrol edin.

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `BLMASKODU` | bigint |  | Bağlı olduğu üst kaydın numarası |
| `HESAP_KODU` | varchar | 30 | Hesap kodu |
| `HESAP_ADI` | varchar | 250 | Hesap adı |
| `MODUL_KODU` | varchar | 10 | Modül kodu |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLMASKODU` | [`MLYMUH_GENEL_GIDER`](#mlymuh_genel_gider) | BLKODU ile eşleşir * |

## MM_DONEM

Maliyet merkezi dönemleri *

> Bu tablo tek kaynakta görüldü; adı ve alanları kendi kurulumunuzda kontrol edin.

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `BASLANGIC_TARIHI` | timestamp |  | Başlangıç tarihi |
| `BITIS_TARIHI` | timestamp |  | Bitiş tarihi |
| `DONEM_TANIMI` | varchar | 100 | Dönem tanımı |
| `ACIKLAMA` | varchar | 100 | Açıklama |

## MM_GIDER

Maliyet merkezi giderleri *

> Bu tablo tek kaynakta görüldü; adı ve alanları kendi kurulumunuzda kontrol edin.

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `GIDER_KODU` | varchar | 30 | Gider kodu |
| `GIDER_TANIMI` | varchar | 100 | Gider tanımı |
| `AKTIF` | smallint |  | Aktif mi? (1 aktif, 0 pasif) |
| `ACIKLAMA` | varchar | 100 | Açıklama |

## MM_GIDER_DETAY

Maliyet merkezi giderinin satırları *

> Bu tablo tek kaynakta görüldü; adı ve alanları kendi kurulumunuzda kontrol edin.

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `HESAP_KODU` | varchar | 30 | Hesap kodu |
| `HESAP_ADI` | varchar | 250 | Hesap adı |
| `GIDER_YANSIMA_HESKODU` | varchar | 30 | Gider yansıtma hesap kodu |

## MM_DAGITIM_GIDER

Dağıtılan giderler *

> Bu tablo tek kaynakta görüldü; adı ve alanları kendi kurulumunuzda kontrol edin.

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `URUN_TIPI` | smallint |  | Ürün tipi |
| `BLSTKODU` | bigint |  | Bağlı kaydın numarası (`STOK.BLKODU`) |
| `STOKKODU` | varchar | 30 | Stok kodu |
| `STOK_ADI` | varchar | 250 | Stok adı |
| `DEPO_ADI` | varchar | 30 | Depo adı |
| `URETIM_KODU` | varchar | 30 | Üretim numarası |
| `URETILEN_MIKTAR` | double precision |  | Üretilen miktar |
| `GIDER_TUTARI` | double precision |  | Gider tutarı |
| `SIRALAMA` | integer |  | Sıralama |
| `SEVIYE` | integer |  | Seviye |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLSTKODU` | [`STOK`](01-stok-kart.md#stok) | BLKODU ile eşleşir |

## MM_DAGITIM_URETIM

Giderin üretimlere dağılımı *

> Bu tablo tek kaynakta görüldü; adı ve alanları kendi kurulumunuzda kontrol edin.

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `URUN_TIPI` | smallint |  | Ürün tipi |
| `DAGITIM_TURU` | smallint |  | Dağıtım türü |
| `BLSTKODU` | bigint |  | Bağlı kaydın numarası (`STOK.BLKODU`) |
| `STOKKODU` | varchar | 30 | Stok kodu |
| `STOK_ADI` | varchar | 250 | Stok adı |
| `DEPO_ADI` | varchar | 30 | Depo adı |
| `URETIM_KODU` | varchar | 30 | Üretim numarası |
| `URETILEN_MIKTAR` | double precision |  | Üretilen miktar |
| `GIDER_TUTARI` | double precision |  | Gider tutarı |
| `GENEL_TOPLAM` | double precision |  | Genel toplam |
| `SIRALAMA` | integer |  | Sıralama |
| `SEVIYE` | integer |  | Seviye |
| `KAYIT_TARIHI` | timestamp |  | Kayıt zamanı |
| `KAYDEDEN` | varchar | 20 | Kaydı açan kullanıcı |
| `DEGISTIREN` | varchar | 20 | Son değiştiren kullanıcı |
| `DEGISTIRME_TARIHI` | timestamp |  | Son değişiklik zamanı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLSTKODU` | [`STOK`](01-stok-kart.md#stok) | BLKODU ile eşleşir |

## MM_DAGITIM_YEVMIYE

Gider dağıtımının yevmiye kayıtları *

> Bu tablo tek kaynakta görüldü; adı ve alanları kendi kurulumunuzda kontrol edin.

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `GIDER_TANIMI` | varchar | 100 | Gider tanımı |
| `HESAP_KODU` | varchar | 30 | Hesap kodu |
| `HESAP_ADI` | varchar | 250 | Hesap adı |
| `GIDER_TUTARI` | double precision |  | Gider tutarı |
| `KALAN_TUTAR` | double precision |  | Kalan tutar |
| `GIDER_YANSIMA_HESKODU` | varchar | 30 | Gider yansıtma hesap kodu |

## MM_ILKMADDE

İlk madde fişleri *

> Bu tablo tek kaynakta görüldü; adı ve alanları kendi kurulumunuzda kontrol edin.

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `KAYIT_TARIHI` | timestamp |  | Kayıt zamanı |
| `EVRAK_NO` | varchar | 30 | Evrak numarası |
| `OZEL_KODU` | varchar | 20 | Özel kod |
| `DEPO_ADI` | varchar | 30 | Depo adı |
| `DOVIZ_BIRIMI` | varchar | 4 | Döviz birimi |
| `ACIKLAMA` | varchar | 250 | Açıklama |
| `SUBE_KODU` | varchar | 30 | Şube kodu |
| `KAYDEDEN` | varchar | 20 | Kaydı açan kullanıcı |
| `DEGISTIREN` | varchar | 20 | Son değiştiren kullanıcı |
| `DEGISTIRME_TARIHI` | timestamp |  | Son değişiklik zamanı |

## MM_ILKMADDE_DETAY

İlk madde fişinin satırları *

> Bu tablo tek kaynakta görüldü; adı ve alanları kendi kurulumunuzda kontrol edin.

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `BLSTKODU` | bigint |  | Bağlı kaydın numarası (`STOK.BLKODU`) |
| `STOKKODU` | varchar | 30 | Stok kodu |
| `STOK_ADI` | varchar | 250 | Stok adı |
| `DEPO_ADI` | varchar | 30 | Depo adı |
| `URETIM_KODU` | varchar | 30 | Üretim numarası |
| `SATIR_ACIKLAMASI` | varchar | 250 | Satır açıklaması |
| `BIRIMI` | varchar | 15 | Birim |
| `BIRIMI_2` | varchar | 15 | İkinci birim |
| `BIRIM_CARPANI` | double precision |  | Birim çevrim çarpanı |
| `BIRIMLER` | blob |  | Birim bilgileri |
| `DOVIZ_BIRIMI` | varchar | 4 | Döviz birimi |
| `DOVIZ_KUR_SATIS` | double precision |  | Döviz satış kuru |
| `MIKTARI` | double precision |  | Miktar |
| `FIYATI` | double precision |  | Fiyat |
| `KPB_FIYATI` | double precision |  | Fiyat (yerel para) |
| `DVZ_FIYATI` | double precision |  | Fiyat (döviz) |
| `SERINO_KULLAN` | smallint |  | Seri numarası kullanılıyor mu? |
| `MALIYET_TIPI` | smallint |  | Maliyet tipi |
| `MALIYET_EK` | smallint |  | Ek maliyet |
| `MALIYET_TUTARI` | double precision |  | Maliyet tutarı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLSTKODU` | [`STOK`](01-stok-kart.md#stok) | BLKODU ile eşleşir |

## MM_ILKMADDE_SERINO

İlk madde satırının seri numaraları *

> Bu tablo tek kaynakta görüldü; adı ve alanları kendi kurulumunuzda kontrol edin.

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `BLSTKODU` | bigint |  | Bağlı kaydın numarası (`STOK.BLKODU`) |
| `TARIHI` | timestamp |  | Tarih |
| `SERINO` | varchar | 100 | Seri numarası |
| `ANA_SERINO` | varchar | 100 | Ana seri numarası |
| `OZEL_KODU` | varchar | 20 | Özel kod |
| `ACIKLAMA` | varchar | 250 | Açıklama |
| `MIKTARI` | double precision |  | Miktar |
| `SON_KULLANMA_TARIHI` | timestamp |  | Son kullanma tarihi |
| `URETIM_TARIHI` | timestamp |  | Üretim tarihi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLSTKODU` | [`STOK`](01-stok-kart.md#stok) | BLKODU ile eşleşir |
