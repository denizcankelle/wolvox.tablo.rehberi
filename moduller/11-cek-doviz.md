# Çek, Senet ve Döviz Modülü

[← Ana sayfa](../README.md) · 7 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`CEK_SENET`](#cek_senet) | Çek ve senetler | 61 |
| [`CEK_SENET_DT`](#cek_senet_dt) | Çek ve senet hareketleri | 22 |
| [`CEK_SENET_BORDRO`](#cek_senet_bordro) | Çek ve senet bordroları | 13 |
| [`GM_CEKSENET`](#gm_ceksenet) | Çek ve senet muhasebe bağlantıları | 12 |
| [`DOVIZ`](#doviz) | Döviz tanımları ve kurlar | 17 |
| [`DOVIZ_HAREKET`](#doviz_hareket) | Döviz hareketleri | 12 |
| [`DOVIZ_BUROSU`](#doviz_burosu) | Döviz bürosu işlemleri | 21 |

## CEK_SENET

Çek ve senetler

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `EVRAK_TURU` | smallint |  | Evrak türü (1 müşteri çeki, 2 müşteri senedi, 3 kendi çekimiz, 4 kendi senedimiz) |
| `EVRAK_DURUMU` | smallint |  | Evrak durumu |
| `BANKA_DURUMU` | smallint |  | Banka durumu |
| `TARIHI` | timestamp |  | Tarih |
| `VADESI` | timestamp |  | Vade tarihi |
| `ODEME_TARIHI` | timestamp |  | Ödeme tarihi |
| `BANKA_ADI` | varchar | 70 | Banka adı |
| `KASA_ADI` | varchar | 20 | Kasa adı |
| `EVRAK_NO` | varchar | 30 | Evrak numarası |
| `KESIDE_YERI` | varchar | 30 | Keşide yeri |
| `EVRAK_BANKA` | varchar | 40 | Evrakın bankası |
| `BANKA_SUBESI` | varchar | 30 | Banka şubesi |
| `BANKA_HESAPNO` | varchar | 32 | Banka hesap numarası |
| `KPBDVZ` | smallint |  | Belge yerel parayla mı dövizle mi işlendi |
| `KPB_TUTARI` | double precision |  | Tutar (yerel para) |
| `DOVIZ_TUTARI` | double precision |  | Döviz tutarı |
| `DOVIZ_BIRIMI` | varchar | 4 | Döviz birimi |
| `DOVIZ_ALIS` | double precision |  | Belge anındaki alış kuru |
| `DOVIZ_SATIS` | double precision |  | Belge anındaki satış kuru |
| `ODKS_ADI` | varchar | 50 | Ödeyecek kişinin adı |
| `ODKS_SOYADI` | varchar | 50 | Ödeyecek kişinin soyadı |
| `ODKS_UNVANI` | varchar | 250 | Ödeyecek firmanın unvanı |
| `ODKS_TEL` | varchar | 15 | Ödeyecek kişinin telefonu |
| `ODKS_ADRESI` | varchar | 250 | Ödeyecek kişinin adresi |
| `KEFIL_ADI` | varchar | 50 | Kefil adı |
| `KEFIL_SOYADI` | varchar | 50 | Kefil soyadı |
| `KEFIL_VERGI_NO` | varchar | 20 | Kefil vergi numarası |
| `KEFIL_VERGI_DR` | varchar | 250 | Kefil vergi dairesi |
| `KEFIL_ADRESI` | varchar | 250 | Kefil adresi |
| `KEFIL_TELEFON` | varchar | 20 | Kefil telefonu |
| `CIRO1` | varchar | 100 | Ciro 1 |
| `CIRO2` | varchar | 100 | Ciro 2 |
| `NOT1` | varchar | 100 | Not 1 |
| `NOT2` | varchar | 100 | Not 2 |
| `TEMINAT_MI` | smallint |  | Teminat mı? |
| `KAYDEDEN` | varchar | 20 | Kaydı açan kullanıcı |
| `DEGISTIREN` | varchar | 20 | Son değiştiren kullanıcı |
| `DEGISTIRME_TARIHI` | timestamp |  | Son değişiklik zamanı |
| `BLBNHSKODU` | bigint |  | Bağlı kaydın numarası (`BANKA_HESAP.BLKODU`) |
| `SILINDI` | smallint |  | Silindi mi? Raporda `SILINDI = 0` süzün |
| `BLCRKODU` | bigint |  | Bağlı kaydın numarası (`CARI.BLKODU`) |
| `PROTESTO_OLDU` | smallint |  | Protesto oldu mu? |
| `ODKS_CARIKODU` | varchar | 30 | Ödeyecek carinin kodu |
| `CEK_TANIMI` | varchar | 30 | Çek tanımı |
| `GM_ENTEGRASYON` | smallint |  | Genel muhasebeye aktarım bilgisi |
| `DOVIZ_HES_ISLE` | smallint |  | Döviz hesabına işlensin mi? |
| `OZEL_KODU` | varchar | 20 | Özel kod |
| `DEVIR` | smallint |  | Devir kaydı mı? |
| `ASIL_BORCLU` | smallint |  | Asıl borçlu |
| `OZEL_KODU2` | varchar | 20 | Özel kod 2 |
| `OFFLINE_DURUM` | smallint |  | Çevrimdışı eşitleme durumu |
| `SOURCE_APP` | varchar | 20 | Kaydı oluşturan uygulama |
| `ODENEN_TUTAR` | double precision |  | Ödenen tutar |
| `KALAN_TUTAR` | double precision |  | Kalan tutar |
| `CIROBLCRKODU` | bigint |  | Bağlı kaydın numarası (`CARI.BLKODU`) |
| `HAVUZ_SISTEMI` | smallint |  | Havuz sistemi seçeneği |
| `TEMINAT_SENET_DEVIR` | double precision |  | Devreden teminat senedi tutarı |
| `GM_PORTFOY_HSKODU` | varchar | 30 | Portföy muhasebe hesap kodu |
| `ODENEN_TUTAR_DEVIR` | double precision |  | Devreden ödenmiş tutar |
| `PROTESTO_MASRAFI_KPB` | double precision |  | Protesto masrafı, ana para birimi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLBNHSKODU` | [`BANKA_HESAP`](10-kasa-banka.md#banka_hesap) | BLKODU ile eşleşir |
| `BLCRKODU` | [`CARI`](04-cari.md#cari) | BLKODU ile eşleşir |
| `CIROBLCRKODU` | [`CARI`](04-cari.md#cari) | BLKODU ile eşleşir * |

## CEK_SENET_DT

Çek ve senet hareketleri

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `BLCSKODU` | bigint |  | Bağlı kaydın numarası (`CEK_SENET.BLKODU`) |
| `TARIHI` | timestamp |  | Tarih |
| `ISLEM_TIPI` | varchar | 50 | İşlem tipi |
| `ISLEM_KODU` | varchar | 50 | İşlem kodu |
| `EVRAK_NO` | varchar | 30 | Evrak numarası |
| `ACIKLAMA` | varchar | 100 | Açıklama |
| `BAG_NO` | varchar | 30 | Bağlantı numarası (aynı işlemin kayıtlarını eşler) |
| `CS_DURUMU` | smallint |  | Çek veya senedin durumu |
| `BANKA_DURUMU` | smallint |  | Banka durumu |
| `BORDRO_NO` | varchar | 30 | Bordro numarası |
| `TICARI_UNVANI` | varchar | 250 | Ticari unvan |
| `CS_DURUMU_YENI` | smallint |  | Çek veya senedin yeni durumu |
| `BANKA_DURUMU_YENI` | smallint |  | Bankadaki yeni durum |
| `BLBNHSKODU` | bigint |  | Bağlı kaydın numarası (`BANKA_HESAP.BLKODU`) |
| `BANKA_ADI` | varchar | 70 | Banka adı |
| `SUBE_KODU` | varchar | 30 | Şube kodu |
| `CH_ISLEM_TURU` | smallint |  | Cari hareketin işlem türü |
| `ODEME_TUTARI` | double precision |  | Ödeme tutarı |
| `ODEME_KAYNAK` | varchar | 50 | Ödemenin kaynağı |
| `BAG_NO2` | varchar | 30 | Bağlantı numarası (aynı işlemin kayıtlarını eşler) 2 |
| `ODEME_KPB_KARSILIGI` | double precision |  | Ödemenin ana para birimi karşılığı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLCSKODU` | [`CEK_SENET`](#cek_senet) | BLKODU ile eşleşir |
| `BLBNHSKODU` | [`BANKA_HESAP`](10-kasa-banka.md#banka_hesap) | BLKODU ile eşleşir |

## CEK_SENET_BORDRO

Çek ve senet bordroları

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `BORDRO_NO` | varchar | 30 | Bordro numarası |
| `TARIHI` | timestamp |  | Tarih |
| `ACIKLAMA` | varchar | 100 | Açıklama |
| `KAYDEDEN` | varchar | 20 | Kaydı açan kullanıcı |
| `DEGISTIREN` | varchar | 20 | Son değiştiren kullanıcı |
| `DEGISTIRME_TARIHI` | timestamp |  | Son değişiklik zamanı |
| `ISLEM_TIPI` | smallint |  | İşlem tipi |
| `VALOR_TARIHI` | timestamp |  | Valör tarihi |
| `BLCRKODU` | bigint |  | Bağlı kaydın numarası (`CARI.BLKODU`) |
| `OZEL_KODU` | varchar | 20 | Özel kod |
| `SUBE_KODU` | varchar | 30 | Şube kodu |
| `OFFLINE_DURUM` | smallint |  | Çevrimdışı eşitleme durumu |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLCRKODU` | [`CARI`](04-cari.md#cari) | BLKODU ile eşleşir |

## GM_CEKSENET

Çek ve senet muhasebe bağlantıları

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `SUBE_KODU` | varchar | 30 | Şube kodu |
| `MC_PORTFOY` | varchar | 30 | Portföydeki müşteri çeki hesabı |
| `MS_PORTFOY` | varchar | 30 | Portföydeki müşteri senedi hesabı |
| `MC_TAKAS` | varchar | 30 | Takastaki müşteri çeki hesabı |
| `MS_TAKAS` | varchar | 30 | Takastaki müşteri senedi hesabı |
| `MC_TEMINAT` | varchar | 30 | Teminattaki müşteri çeki hesabı |
| `MS_TEMINAT` | varchar | 30 | Teminattaki müşteri senedi hesabı |
| `KS_ODENMEDI` | varchar | 30 | Ödenmeyen kendi senedimiz hesabı |
| `KS_TEMINAT` | varchar | 30 | Teminattaki kendi senedimiz hesabı |
| `KC_ODENMEDI` | varchar | 30 | Ödenmeyen kendi çekimiz hesabı |
| `MC_BANKAKREDI` | varchar | 30 | Banka kredisindeki müşteri çeki hesabı |

## DOVIZ

Döviz tanımları ve kurlar

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `DOVIZ_BIRIMI` | varchar | 25 | Döviz birimi |
| `DOVIZ_SIMGESI` | varchar | 4 | Döviz simgesi |
| `TARIHI` | timestamp |  | Tarih |
| `ALIS_FIYATI` | double precision |  | Alış fiyatı |
| `SATIS_FIYATI` | double precision |  | Satış fiyatı |
| `OZEL_KODU` | varchar | 15 | Özel kod |
| `PARA_ORANI` | smallint |  | Kurun kaç birim için verildiği (100 birimlik dövizlerde böl) |
| `NOT_1` | varchar | 60 | Not 1 |
| `NOT_2` | varchar | 60 | Not 2 |
| `KAYDEDEN` | varchar | 20 | Kaydı açan kullanıcı |
| `DEGISTIREN` | varchar | 20 | Son değiştiren kullanıcı |
| `DEGISTIRME_TARIHI` | timestamp |  | Son değişiklik zamanı |
| `GUNLUK_KUR_UYARISI` | smallint |  | Günlük kur uyarısı seçeneği |
| `KUR_HASSASIYETI` | integer |  | Kurun ondalık hassasiyeti |
| `KUCUK_BIRIMI` | varchar | 25 | Alt para birimi |
| `KUCUK_SIMGESI` | varchar | 4 | Alt para biriminin simgesi |

## DOVIZ_HAREKET

Döviz hareketleri

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `DOVIZ_BIRIMI` | varchar | 4 | Döviz birimi |
| `ALIS_FIYATI` | double precision |  | Alış fiyatı |
| `SATIS_FIYATI` | double precision |  | Satış fiyatı |
| `TARIHI` | timestamp |  | Tarih |
| `OZEL_KODU` | varchar | 20 | Özel kod |
| `ACIKLAMA` | varchar | 60 | Açıklama |
| `KAYDEDEN` | varchar | 20 | Kaydı açan kullanıcı |
| `DEGISTIREN` | varchar | 20 | Son değiştiren kullanıcı |
| `DEGISTIRME_TARIHI` | timestamp |  | Son değişiklik zamanı |
| `SUBE_KODU` | varchar | 30 | Şube kodu |
| `KAYIT_TARIHI` | timestamp |  | Kayıt zamanı |

## DOVIZ_BUROSU

Döviz bürosu işlemleri

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `BLCRKODU` | bigint |  | Bağlı kaydın numarası (`CARI.BLKODU`) |
| `ISLEM_TARIHI` | timestamp |  | İşlem tarihi |
| `TUTAR_TURU` | smallint |  | Hareketin yönü (1 giriş, 0 çıkış) |
| `DOVIZ_TUTARI` | double precision |  | Döviz tutarı |
| `DOVIZ_BIRIMI` | varchar | 4 | Döviz birimi |
| `DOVIZ_ALIS` | double precision |  | Belge anındaki alış kuru |
| `DOVIZ_SATIS` | double precision |  | Belge anındaki satış kuru |
| `KPB_TUTARI` | double precision |  | Tutar (yerel para) |
| `YUVARLAMA_TUTARI` | double precision |  | Yuvarlama tutarı |
| `KAYDEDEN` | varchar | 20 | Kaydı açan kullanıcı |
| `DEGISTIREN` | varchar | 20 | Son değiştiren kullanıcı |
| `DEGISTIRME_TARIHI` | timestamp |  | Son değişiklik zamanı |
| `SUBE_KODU` | varchar | 30 | Şube kodu |
| `CIKAN_KASA` | varchar | 20 | Çıkış yapılan kasa |
| `GIREN_KASA` | varchar | 20 | Giriş yapılan kasa |
| `ALINACAK_TUTAR` | double precision |  | Alınacak tutar |
| `ALINAN_TUTAR` | double precision |  | Alınan tutar |
| `PARA_USTU` | double precision |  | Para üstü |
| `BLKHKODU1` | bigint |  | Bağlı kaydın numarası (`KASAHR.BLKODU`) |
| `BLKHKODU2` | bigint |  | Bağlı kaydın numarası (`KASAHR.BLKODU`) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLCRKODU` | [`CARI`](04-cari.md#cari) | BLKODU ile eşleşir |
| `BLKHKODU1` | [`KASAHR`](10-kasa-banka.md#kasahr) | BLKODU ile eşleşir * |
| `BLKHKODU2` | [`KASAHR`](10-kasa-banka.md#kasahr) | BLKODU ile eşleşir * |
