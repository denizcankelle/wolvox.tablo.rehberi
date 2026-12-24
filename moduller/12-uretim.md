# Üretim (MRP) Modülü

[← Ana sayfa](../README.md) · 40 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`BASIT_URETIM`](#basit_uretim) | Basit üretim fişleri * | 21 |
| [`BASIT_URETIMHR`](#basit_uretimhr) | Basit üretim fişinin satırları * | 23 |
| [`BASIT_URETIM_PRC`](#basit_uretim_prc) | Basit üretimde parçalama fişleri * | 18 |
| [`BASIT_URETIM_PRC_KAYNAK`](#basit_uretim_prc_kaynak) | Parçalanan (kaynak) stoklar * | 17 |
| [`BASIT_URETIM_PRC_HEDEF`](#basit_uretim_prc_hedef) | Parçalama sonucu çıkan stoklar * | 16 |
| [`MRP_EMIRLERI`](#mrp_emirleri) | Üretim emirleri * | 21 |
| [`MRP_EMIRLERI_DETAY`](#mrp_emirleri_detay) | Üretim emrinin satırları * | 31 |
| [`MRP_EMIRLERI_DETAY_ESLESTIRME`](#mrp_emirleri_detay_eslestirme) | Üretim emri satır eşleştirmeleri * | 2 |
| [`MRP_EMIRLERI_SIPARIS_DETAY`](#mrp_emirleri_siparis_detay) | Üretim emrinin sipariş bağlantıları * | 4 |
| [`MRP_EMIRLERI_OPERASYON`](#mrp_emirleri_operasyon) | Üretim emrinin operasyonları * | 10 |
| [`MRP_EMIRLERI_MAKINE`](#mrp_emirleri_makine) | Üretim emrinde kullanılan makineler * | 14 |
| [`MRP_EMIRLERI_IS_EMRI`](#mrp_emirleri_is_emri) | İş emirleri * | 9 |
| [`MRP_EMIRLERI_IS_EMRI_DETAY`](#mrp_emirleri_is_emri_detay) | İş emrinin satırları * | 28 |
| [`MRP_EMIRLERI_EKMALIYET`](#mrp_emirleri_ekmaliyet) | Üretim emrinin ek maliyetleri * | 4 |
| [`MRP_EMIRLERI_FASON`](#mrp_emirleri_fason) | Fason üretim kayıtları * | 14 |
| [`MRP_EMIRLERI_FASON_GIDEN`](#mrp_emirleri_fason_giden) | Fasona gönderilenler * | 9 |
| [`MRP_EMIRLERI_FASON_GELEN`](#mrp_emirleri_fason_gelen) | Fasondan gelenler * | 9 |
| [`MRP_EMIRLERI_FASON_STOK`](#mrp_emirleri_fason_stok) | Fasondaki stoklar * | 12 |
| [`MRP_EMIRLERI_GANTT`](#mrp_emirleri_gantt) | Üretim planı (Gantt) * | 20 |
| [`MRP_EMIRLERI_GANTT_DETAY`](#mrp_emirleri_gantt_detay) | Üretim planının satırları * | 16 |
| [`MRP_EMIRLERI_GANTT_KZAMAN`](#mrp_emirleri_gantt_kzaman) | Üretim planındaki kayıp zamanlar * | 4 |
| [`MRP_EMIRLERI_HURDA`](#mrp_emirleri_hurda) | Üretim emrinde öngörülen hurda * | 7 |
| [`MRP_EMIRLERI_HURDA_SONUC`](#mrp_emirleri_hurda_sonuc) | Üretim emrinde gerçekleşen hurda * | 11 |
| [`MRP_EMIRLERI_KALITE`](#mrp_emirleri_kalite) | Üretim emrinin kalite kontrolleri * | 9 |
| [`MRP_EMIRLERI_KALITE_SONUCLAR`](#mrp_emirleri_kalite_sonuclar) | Kalite kontrol sonuçları * | 5 |
| [`MRP_EMIRLERI_VERSIYON`](#mrp_emirleri_versiyon) | Üretim emri sürümleri * | 9 |
| [`MRP_HAMMADDE_GIRIS`](#mrp_hammadde_giris) | Üretime ham madde girişleri * | 9 |
| [`MRP_IS_MERKEZI`](#mrp_is_merkezi) | İş merkezleri * | 4 |
| [`MRP_MAKINE`](#mrp_makine) | Makineler * | 7 |
| [`MRP_MAKINE_PERSONEL`](#mrp_makine_personel) | Makinede çalışan personel * | 5 |
| [`MRP_MAKINE_STOK`](#mrp_makine_stok) | Makinede üretilen stoklar * | 9 |
| [`MRP_MAKINE_BAKIM_TANIM`](#mrp_makine_bakim_tanim) | Makine bakım tanımları * | 6 |
| [`MRP_MAKINE_BAKIM_HRK`](#mrp_makine_bakim_hrk) | Makine bakım kayıtları * | 8 |
| [`MRP_OPERASYON`](#mrp_operasyon) | Operasyon tanımları * | 5 |
| [`MRP_DURUS_TANIMLARI`](#mrp_durus_tanimlari) | Duruş nedeni tanımları * | 2 |
| [`MRP_KAYIP_ZAMAN`](#mrp_kayip_zaman) | Kayıp zaman kayıtları * | 5 |
| [`MRP_MESAI_TAKVIMI`](#mrp_mesai_takvimi) | Çalışma takvimi * | 4 |
| [`MRP_MOLA`](#mrp_mola) | Mola tanımları * | 4 |
| [`STOK_MRP_KK`](#stok_mrp_kk) | Stokun üretim kalite kontrol tanımları * | 5 |
| [`URETIM_SERILOT`](#uretim_serilot) | Üretimin seri ve lot numaraları * | 7 |

## BASIT_URETIM

Basit üretim fişleri *

> Bu tablo tek kaynakta görüldü; adı ve alanları kendi kurulumunuzda kontrol edin.

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `BLSTKODU` | bigint |  | Bağlı kaydın numarası (`STOK.BLKODU`) |
| `RECETE_TIPI` | smallint |  | Reçete tipi |
| `URETIM_KODU` | varchar | 30 | Üretim numarası |
| `URETIM_TANIMI` | varchar | 100 | Üretim tanımı |
| `MIKTARI` | double precision |  | Miktar |
| `HESAP` | varchar | 4 | Hesap |
| `KAYIT_TARIHI` | timestamp |  | Kayıt zamanı |
| `ACIKLAMA` | varchar | 200 | Açıklama |
| `OZEL_KODU` | varchar | 20 | Özel kod |
| `DEPO_ADI` | varchar | 30 | Depo adı |
| `DIGER_MALIYETLER` | double precision |  | Diğer maliyetler |
| `GM_ENTEGRASYON` | smallint |  | Genel muhasebeye aktarım bilgisi |
| `SUBE_KODU` | varchar | 30 | Şube kodu |
| `DOVIZ_KURU` | double precision |  | Döviz kuru |
| `DURUMU` | smallint |  | Durum |
| `STOK_BLOKE` | smallint |  | Stok bloke edilsin mi? |
| `KAYDEDEN` | varchar | 20 | Kaydı açan kullanıcı |
| `DEGISTIREN` | varchar | 20 | Son değiştiren kullanıcı |
| `DEGISTIRME_TARIHI` | timestamp |  | Son değişiklik zamanı |
| `SIPARIS_NO` | varchar |  | Sipariş numarası |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLSTKODU` | [`STOK`](01-stok-kart.md#stok) | BLKODU ile eşleşir |

## BASIT_URETIMHR

Basit üretim fişinin satırları *

> Bu tablo tek kaynakta görüldü; adı ve alanları kendi kurulumunuzda kontrol edin.

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `BLMASKODU` | bigint |  | Bağlı olduğu üst kaydın numarası |
| `BLSTKODU` | bigint |  | Bağlı kaydın numarası (`STOK.BLKODU`) |
| `STOKKODU` | varchar | 30 | Stok kodu |
| `STOK_ADI` | varchar | 250 | Stok adı |
| `MIKTARI` | double precision |  | Miktar |
| `FIRE_MIKTARI` | double precision |  | Fire miktarı |
| `TOPLAM_MIKTAR` | double precision |  | Toplam miktar |
| `MALIYET_TIPI` | smallint |  | Maliyet tipi |
| `DEPO_ADI` | varchar | 30 | Depo adı |
| `FIYATI` | double precision |  | Fiyat |
| `MUH_KODU_GENEL` | varchar | 30 | Muhasebe hesap kodu |
| `BIRIMI` | varchar | 15 | Birim |
| `BIRIMI_2` | varchar | 15 | İkinci birim |
| `BIRIM_CARPANI` | double precision |  | Birim çevrim çarpanı |
| `BIRIMLER` | blob |  | Birim bilgileri |
| `SERINO_KULLAN` | smallint |  | Seri numarası kullanılıyor mu? |
| `HESAP` | varchar | 6 | Hesap |
| `DOVIZ_KURU` | double precision |  | Döviz kuru |
| `KPB_FIYATI` | double precision |  | Fiyat (yerel para) |
| `BLHZMKODU` | bigint |  | Bağlı kaydın numarası (`HIZMET.BLKODU`) |
| `EK_MALIYET` | smallint |  | Ek maliyet |
| `SIRA_NO` | smallint |  | Sıra numarası |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLMASKODU` | [`BASIT_URETIM`](#basit_uretim) | BLKODU ile eşleşir * |
| `BLSTKODU` | [`STOK`](01-stok-kart.md#stok) | BLKODU ile eşleşir |
| `BLHZMKODU` | [`HIZMET`](01-stok-kart.md#hizmet) | BLKODU ile eşleşir |

## BASIT_URETIM_PRC

Basit üretimde parçalama fişleri *

> Bu tablo tek kaynakta görüldü; adı ve alanları kendi kurulumunuzda kontrol edin.

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `RECETE_TIPI` | smallint |  | Reçete tipi |
| `URETIM_KODU` | varchar | 30 | Üretim numarası |
| `URETIM_ADI` | varchar | 100 | Üretim adı |
| `HESAP` | varchar | 4 | Hesap |
| `KAYIT_TARIHI` | timestamp |  | Kayıt zamanı |
| `ACIKLAMA` | varchar | 200 | Açıklama |
| `OZEL_KODU` | varchar | 20 | Özel kod |
| `SUBE_KODU` | varchar | 30 | Şube kodu |
| `URETIM_TARIHI` | timestamp |  | Üretim tarihi |
| `URETIM_MIKTARI` | double precision |  | Üretim miktarı |
| `URETIM_ACIKLAMA` | varchar | 100 | Üretim açıklaması |
| `URETIM_TOPLAM_MALIYET` | double precision |  | Toplam üretim maliyeti |
| `GM_ENTEGRASYON` | smallint |  | Genel muhasebeye aktarım bilgisi |
| `KAYDEDEN` | varchar | 20 | Kaydı açan kullanıcı |
| `DEGISTIREN` | varchar | 20 | Son değiştiren kullanıcı |
| `DEGISTIRME_TARIHI` | timestamp |  | Son değişiklik zamanı |
| `DIGER_MALIYETLER` | double precision |  | Diğer maliyetler |

## BASIT_URETIM_PRC_KAYNAK

Parçalanan (kaynak) stoklar *

> Bu tablo tek kaynakta görüldü; adı ve alanları kendi kurulumunuzda kontrol edin.

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `BLMASKODU` | bigint |  | Bağlı olduğu üst kaydın numarası |
| `BLSTKODU` | bigint |  | Bağlı kaydın numarası (`STOK.BLKODU`) |
| `STOKKODU` | varchar | 30 | Stok kodu |
| `STOK_ADI` | varchar | 250 | Stok adı |
| `BIRIMLER` | blob |  | Birim bilgileri |
| `BIRIMI` | varchar | 15 | Birim |
| `BIRIMI_2` | varchar | 15 | İkinci birim |
| `BIRIM_CARPANI` | double precision |  | Birim çevrim çarpanı |
| `MIKTARI` | double precision |  | Miktar |
| `MALIYET_TIPI` | smallint |  | Maliyet tipi |
| `FIYATI` | double precision |  | Fiyat |
| `FIYATI_2` | double precision |  | Fiyat 2 |
| `MALIYETI` | double precision |  | Maliyet |
| `DEPO_ADI` | varchar | 30 | Depo adı |
| `SERINO_KULLAN` | smallint |  | Seri numarası kullanılıyor mu? |
| `EK_MALIYET` | smallint |  | Ek maliyet |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLMASKODU` | [`BASIT_URETIM_PRC`](#basit_uretim_prc) | BLKODU ile eşleşir * |
| `BLSTKODU` | [`STOK`](01-stok-kart.md#stok) | BLKODU ile eşleşir |

## BASIT_URETIM_PRC_HEDEF

Parçalama sonucu çıkan stoklar *

> Bu tablo tek kaynakta görüldü; adı ve alanları kendi kurulumunuzda kontrol edin.

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `BLMASKODU` | bigint |  | Bağlı olduğu üst kaydın numarası |
| `BLSTKODU` | bigint |  | Bağlı kaydın numarası (`STOK.BLKODU`) |
| `STOKKODU` | varchar | 30 | Stok kodu |
| `STOK_ADI` | varchar | 250 | Stok adı |
| `BIRIMLER` | blob |  | Birim bilgileri |
| `BIRIMI` | varchar | 15 | Birim |
| `BIRIMI_2` | varchar | 15 | İkinci birim |
| `BIRIM_CARPANI` | double precision |  | Birim çevrim çarpanı |
| `MIKTARI` | double precision |  | Miktar |
| `MALIYET_YUZDESI` | double precision |  | Maliyet yüzdesi |
| `MALIYET_TUTARI` | double precision |  | Maliyet tutarı |
| `MALIYET_FIYATI` | double precision |  | Maliyet fiyatı |
| `DEPO_ADI` | varchar | 30 | Depo adı |
| `URETILEN_MIKTAR` | double precision |  | Üretilen miktar |
| `SERINO_KULLAN` | smallint |  | Seri numarası kullanılıyor mu? |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLMASKODU` | [`BASIT_URETIM_PRC`](#basit_uretim_prc) | BLKODU ile eşleşir * |
| `BLSTKODU` | [`STOK`](01-stok-kart.md#stok) | BLKODU ile eşleşir |

## MRP_EMIRLERI

Üretim emirleri *

> Bu tablo tek kaynakta görüldü; adı ve alanları kendi kurulumunuzda kontrol edin.

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `BLCRKODU` | bigint |  | Bağlı kaydın numarası (`CARI.BLKODU`) |
| `BLSPKODU` | bigint |  | Bağlı kaydın numarası (`SIPARIS.BLKODU`) |
| `URETIM_MIKTARI` | double precision |  | Üretim miktarı |
| `BITIS_TARIHI` | timestamp |  | Bitiş tarihi |
| `BASLAMA_TARIHI` | timestamp |  | Başlangıç tarihi |
| `TESLIM_TARIHI` | timestamp |  | Teslim tarihi |
| `RESMI_TATIL` | varchar | 30 | Resmî tatil mi? |
| `ISEMRI_ZAMAN` | smallint |  | İş emri zamanı |
| `ISEMRI_TOLERANS` | smallint |  | İş emri toleransı |
| `URETIM_ADI` | varchar | 50 | Üretim adı |
| `OZEL_KODU` | varchar | 20 | Özel kod |
| `ACIKLAMA` | varchar | 250 | Açıklama |
| `DURUMU` | smallint |  | Durum |
| `URETIM_TIPI` | smallint |  | Üretim tipi |
| `BLSTKODU` | bigint |  | Bağlı kaydın numarası (`STOK.BLKODU`) |
| `URETIM_KODU` | varchar | 30 | Üretim numarası |
| `KAYIT_TARIHI` | timestamp |  | Kayıt zamanı |
| `KAYDEDEN` | varchar | 20 | Kaydı açan kullanıcı |
| `DEGISTIRME_TARIHI` | timestamp |  | Son değişiklik zamanı |
| `DEGISTIREN` | varchar | 20 | Son değiştiren kullanıcı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLCRKODU` | [`CARI`](04-cari.md#cari) | BLKODU ile eşleşir |
| `BLSPKODU` | [`SIPARIS`](09-siparis.md#siparis) | BLKODU ile eşleşir |
| `BLSTKODU` | [`STOK`](01-stok-kart.md#stok) | BLKODU ile eşleşir |

## MRP_EMIRLERI_DETAY

Üretim emrinin satırları *

> Bu tablo tek kaynakta görüldü; adı ve alanları kendi kurulumunuzda kontrol edin.

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `BLMASKODU` | bigint |  | Bağlı olduğu üst kaydın numarası |
| `MIKTARI_MAMUL` | double precision |  | Mamul miktarı |
| `MIKTARI_TOPLAM` | double precision |  | Toplam miktar |
| `FIRE_ORANI` | double precision |  | Fire oranı |
| `FIRE_MIKTARI` | double precision |  | Fire miktarı |
| `MIKTARI_TOLERANS` | double precision |  | Tolerans miktarı |
| `MIKTARI_STOK` | double precision |  | Stok miktarı |
| `MIKTARI_URETIM` | double precision |  | Üretim miktarı |
| `FIRE_URETIM` | double precision |  | Üretim firesi |
| `SIRALAMA` | smallint |  | Sıralama |
| `BLSTKODU` | bigint |  | Bağlı kaydın numarası (`STOK.BLKODU`) |
| `STOK_ADI` | varchar | 250 | Stok adı |
| `MALIYET_TIPI` | smallint |  | Maliyet tipi |
| `STOK_TIPI` | smallint |  | Stok tipi |
| `YARIMAMUL_MALIYETI` | double precision |  | Yarı mamul maliyeti |
| `ELEKTRIK_MALIYETI` | double precision |  | Elektrik maliyeti |
| `PERSONEL_MALIYETI` | double precision |  | Personel maliyeti |
| `DIGER_MALIYETLER` | double precision |  | Diğer maliyetler |
| `TOPLAM_MALIYET` | double precision |  | Toplam maliyet |
| `FIRE_MALIYETI` | double precision |  | Fire maliyeti |
| `BIRIM_FIYATI` | double precision |  | Birim fiyatı |
| `ORTALAMA_MALIYET` | double precision |  | Ortalama maliyet |
| `BIRIMI` | varchar | 15 | Birim |
| `BIRIM_KATSAYI` | double precision |  | Birim katsayısı |
| `STOKKODU` | varchar | 30 | Stok kodu |
| `DEPO_ADI` | varchar | 30 | Depo adı |
| `SERINO_KULLAN` | smallint |  | Seri numarası kullanılıyor mu? |
| `MALIYET_HESAP` | varchar | 6 | Maliyet hesabı |
| `SEVIYE` | smallint |  | Seviye |
| `GENEL_BLOB` | blob |  | Ek veriler (ikili) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLMASKODU` | [`MRP_EMIRLERI`](#mrp_emirleri) | BLKODU ile eşleşir * |
| `BLSTKODU` | [`STOK`](01-stok-kart.md#stok) | BLKODU ile eşleşir |

## MRP_EMIRLERI_DETAY_ESLESTIRME

Üretim emri satır eşleştirmeleri *

> Bu tablo tek kaynakta görüldü; adı ve alanları kendi kurulumunuzda kontrol edin.

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `BLMASKODU` | bigint |  | Bağlı olduğu üst kaydın numarası |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLMASKODU` | [`MRP_EMIRLERI_DETAY`](#mrp_emirleri_detay) | BLKODU ile eşleşir * |

## MRP_EMIRLERI_SIPARIS_DETAY

Üretim emrinin sipariş bağlantıları *

> Bu tablo tek kaynakta görüldü; adı ve alanları kendi kurulumunuzda kontrol edin.

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `BLMASKODU` | bigint |  | Bağlı olduğu üst kaydın numarası |
| `BLSPKODU` | bigint |  | Bağlı kaydın numarası (`SIPARIS.BLKODU`) |
| `MIKTARI` | double precision |  | Miktar |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLMASKODU` | [`MRP_EMIRLERI`](#mrp_emirleri) | BLKODU ile eşleşir * |
| `BLSPKODU` | [`SIPARIS`](09-siparis.md#siparis) | BLKODU ile eşleşir |

## MRP_EMIRLERI_OPERASYON

Üretim emrinin operasyonları *

> Bu tablo tek kaynakta görüldü; adı ve alanları kendi kurulumunuzda kontrol edin.

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `KODU` | varchar | 30 | Kod |
| `TANIMI` | varchar | 25 | Tanım |
| `TEDARIKCI` | smallint |  | Tedarikçi |
| `MIKTARI_URETIM` | double precision |  | Üretim miktarı |
| `FIRE_URETIM` | double precision |  | Üretim firesi |
| `ACIKLAMA_1` | varchar | 100 | Açıklama 1 |
| `ACIKLAMA_2` | varchar | 100 | Açıklama 2 |
| `SIRA_NO` | integer |  | Sıra numarası |
| `KALITE_KONTROL` | smallint |  | Kalite kontrol |

## MRP_EMIRLERI_MAKINE

Üretim emrinde kullanılan makineler *

> Bu tablo tek kaynakta görüldü; adı ve alanları kendi kurulumunuzda kontrol edin.

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `BLMASKODU` | bigint |  | Bağlı olduğu üst kaydın numarası |
| `BLMAKINEKODU` | bigint |  | Bağlı kaydın numarası (`MRP_MAKINE.BLKODU`) |
| `MAKINE_ADI` | varchar | 30 | Makine adı |
| `MIKTARI_URETIM` | double precision |  | Üretim miktarı |
| `BIRIM_SURE` | double precision |  | Birim süresi |
| `BIRIM_SURE_SONUC` | double precision |  | Gerçekleşen birim süresi |
| `TOPLAM_SURE` | double precision |  | Toplam süre |
| `MIKTARI_PARTI` | double precision |  | Parti miktarı |
| `BLCRKODU` | bigint |  | Bağlı kaydın numarası (`CARI.BLKODU`) |
| `CARIKODU` | varchar | 30 | Cari kodu |
| `TICARI_UNVANI` | varchar | 250 | Ticari unvan |
| `PERSONEL` | varchar | 45 | Personel |
| `SABIT_SURE` | double precision |  | Sabit süre |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLMASKODU` | [`MRP_EMIRLERI`](#mrp_emirleri) | BLKODU ile eşleşir * |
| `BLMAKINEKODU` | [`MRP_MAKINE`](#mrp_makine) | BLKODU ile eşleşir |
| `BLCRKODU` | [`CARI`](04-cari.md#cari) | BLKODU ile eşleşir |

## MRP_EMIRLERI_IS_EMRI

İş emirleri *

> Bu tablo tek kaynakta görüldü; adı ve alanları kendi kurulumunuzda kontrol edin.

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `BASLAMA_ZAMANI` | timestamp |  | Başlangıç zamanı |
| `BITIS_ZAMANI` | timestamp |  | Bitiş zamanı |
| `TOPLAM_SURE` | double precision |  | Toplam süre |
| `SONUCLANDI` | smallint |  | Sonuçlandı mı? |
| `NET_CALISMA` | double precision |  | Net çalışma |
| `MOLA_SURESI` | double precision |  | Mola süresi |
| `KAYIP_ZAMAN` | double precision |  | Kayıp zaman |
| `YAZDIRILDI` | smallint |  | Yazdırıldı mı? |

## MRP_EMIRLERI_IS_EMRI_DETAY

İş emrinin satırları *

> Bu tablo tek kaynakta görüldü; adı ve alanları kendi kurulumunuzda kontrol edin.

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `BLMASKODU` | bigint |  | Bağlı olduğu üst kaydın numarası |
| `MAKINE_ADI` | varchar | 30 | Makine adı |
| `STOK_ADI` | varchar | 250 | Stok adı |
| `BASLAMA_ZAMANI` | timestamp |  | Başlangıç zamanı |
| `BITIS_ZAMANI` | timestamp |  | Bitiş zamanı |
| `CALISMA_SURESI` | double precision |  | Çalışma süresi |
| `URETIM_MIKTARI` | double precision |  | Üretim miktarı |
| `BIRIM_SURE` | double precision |  | Birim süresi |
| `URETILEN_MIKTAR` | double precision |  | Üretilen miktar |
| `KAYIP_ZAMAN` | double precision |  | Kayıp zaman |
| `NET_CALISMA` | double precision |  | Net çalışma |
| `BIRIM_SURE_YENI` | double precision |  | Yeni birim süresi |
| `BLSTKODU` | bigint |  | Bağlı kaydın numarası (`STOK.BLKODU`) |
| `BLCRKODU` | bigint |  | Bağlı kaydın numarası (`CARI.BLKODU`) |
| `CARIKODU` | varchar | 30 | Cari kodu |
| `TICARI_UNVANI` | varchar | 250 | Ticari unvan |
| `PERSONEL` | varchar | 45 | Personel |
| `BLMAKINEKODU` | bigint |  | Bağlı kaydın numarası (`MRP_MAKINE.BLKODU`) |
| `PARTI_NO` | integer |  | Parti numarası |
| `OPERASYON_TANIMI` | varchar | 50 | Operasyon tanımı |
| `BLSPKODU` | bigint |  | Bağlı kaydın numarası (`SIPARIS.BLKODU`) |
| `TEDARIKCI` | smallint |  | Tedarikçi |
| `MOLA_SURESI` | double precision |  | Mola süresi |
| `SONUCLANDI` | smallint |  | Sonuçlandı mı? |
| `STOKKODU` | varchar | 30 | Stok kodu |
| `BAG_KODU` | varchar | 40 | Bağlantı kodu |
| `BIRIMI` | varchar | 20 | Birim |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLMASKODU` | [`MRP_EMIRLERI_IS_EMRI`](#mrp_emirleri_is_emri) | BLKODU ile eşleşir * |
| `BLSTKODU` | [`STOK`](01-stok-kart.md#stok) | BLKODU ile eşleşir |
| `BLCRKODU` | [`CARI`](04-cari.md#cari) | BLKODU ile eşleşir |
| `BLMAKINEKODU` | [`MRP_MAKINE`](#mrp_makine) | BLKODU ile eşleşir |
| `BLSPKODU` | [`SIPARIS`](09-siparis.md#siparis) | BLKODU ile eşleşir |

## MRP_EMIRLERI_EKMALIYET

Üretim emrinin ek maliyetleri *

> Bu tablo tek kaynakta görüldü; adı ve alanları kendi kurulumunuzda kontrol edin.

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `BLMASKODU` | bigint |  | Bağlı olduğu üst kaydın numarası |
| `TANIMI` | varchar | 100 | Tanım |
| `TUTARI` | double precision |  | Tutar |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLMASKODU` | [`MRP_EMIRLERI`](#mrp_emirleri) | BLKODU ile eşleşir * |

## MRP_EMIRLERI_FASON

Fason üretim kayıtları *

> Bu tablo tek kaynakta görüldü; adı ve alanları kendi kurulumunuzda kontrol edin.

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `EVRAK_NO` | varchar | 30 | Evrak numarası |
| `BLSTKODU` | bigint |  | Bağlı kaydın numarası (`STOK.BLKODU`) |
| `MIKTARI` | double precision |  | Miktar |
| `FASON_TIPI` | smallint |  | Fason tipi |
| `FASON_MALIYETI` | double precision |  | Fason maliyeti |
| `ACIKLAMA` | varchar | 100 | Açıklama |
| `BLCRKODU` | bigint |  | Bağlı kaydın numarası (`CARI.BLKODU`) |
| `DURUMU` | smallint |  | Durum |
| `NAKLIYE_MALIYETI` | double precision |  | Nakliye maliyeti |
| `DIGER_MALIYETLER` | double precision |  | Diğer maliyetler |
| `FASON_MALIYET_TIPI` | smallint |  | Fason maliyet tipi |
| `NAKLIYE_MALIYET_TIPI` | smallint |  | Nakliye maliyet tipi |
| `OZEL_KODU` | varchar | 20 | Özel kod |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLSTKODU` | [`STOK`](01-stok-kart.md#stok) | BLKODU ile eşleşir |
| `BLCRKODU` | [`CARI`](04-cari.md#cari) | BLKODU ile eşleşir |

## MRP_EMIRLERI_FASON_GIDEN

Fasona gönderilenler *

> Bu tablo tek kaynakta görüldü; adı ve alanları kendi kurulumunuzda kontrol edin.

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `BLMASKODU` | bigint |  | Bağlı olduğu üst kaydın numarası |
| `BLSTKODU` | bigint |  | Bağlı kaydın numarası (`STOK.BLKODU`) |
| `PARTI_NO` | smallint |  | Parti numarası |
| `GIDIS_TARIHI` | timestamp |  | Gidiş tarihi |
| `MIKTARI` | double precision |  | Miktar |
| `STOK_ADI` | varchar | 250 | Stok adı |
| `BLIRSKODU` | bigint |  | Bağlı kaydın numarası (`IRSALIYE.BLKODU`) |
| `IRSALIYE_NO` | varchar |  | İrsaliye numarası |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLMASKODU` | [`MRP_EMIRLERI_FASON`](#mrp_emirleri_fason) | BLKODU ile eşleşir * |
| `BLSTKODU` | [`STOK`](01-stok-kart.md#stok) | BLKODU ile eşleşir |
| `BLIRSKODU` | [`IRSALIYE`](08-irsaliye.md#irsaliye) | BLKODU ile eşleşir |

## MRP_EMIRLERI_FASON_GELEN

Fasondan gelenler *

> Bu tablo tek kaynakta görüldü; adı ve alanları kendi kurulumunuzda kontrol edin.

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `BLMASKODU` | bigint |  | Bağlı olduğu üst kaydın numarası |
| `BLSTKODU` | bigint |  | Bağlı kaydın numarası (`STOK.BLKODU`) |
| `PARTI_NO` | smallint |  | Parti numarası |
| `GELIS_TARIHI` | timestamp |  | Geliş tarihi |
| `MIKTARI` | double precision |  | Miktar |
| `FIRE_MIKTARI` | double precision |  | Fire miktarı |
| `STOK_ADI` | varchar | 250 | Stok adı |
| `MIKTARI_TOPLAM` | double precision |  | Toplam miktar |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLMASKODU` | [`MRP_EMIRLERI_FASON`](#mrp_emirleri_fason) | BLKODU ile eşleşir * |
| `BLSTKODU` | [`STOK`](01-stok-kart.md#stok) | BLKODU ile eşleşir |

## MRP_EMIRLERI_FASON_STOK

Fasondaki stoklar *

> Bu tablo tek kaynakta görüldü; adı ve alanları kendi kurulumunuzda kontrol edin.

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `BLSTKODU` | bigint |  | Bağlı kaydın numarası (`STOK.BLKODU`) |
| `MIKTARI` | double precision |  | Miktar |
| `MALIYET_YUZDESI` | double precision |  | Maliyet yüzdesi |
| `BLMASKODU` | bigint |  | Bağlı olduğu üst kaydın numarası |
| `MIKTARI_FIRE` | double precision |  | Fire miktarı |
| `STOK_ADI` | varchar | 250 | Stok adı |
| `MALIYET_TIPI` | smallint |  | Maliyet tipi |
| `MIKTARI_TOPLAM` | double precision |  | Toplam miktar |
| `BIRIMI` | varchar | 15 | Birim |
| `BIRIM_KATSAYI` | double precision |  | Birim katsayısı |
| `STOK_TIPI` | smallint |  | Stok tipi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLSTKODU` | [`STOK`](01-stok-kart.md#stok) | BLKODU ile eşleşir |
| `BLMASKODU` | [`MRP_EMIRLERI_FASON`](#mrp_emirleri_fason) | BLKODU ile eşleşir * |

## MRP_EMIRLERI_GANTT

Üretim planı (Gantt) *

> Bu tablo tek kaynakta görüldü; adı ve alanları kendi kurulumunuzda kontrol edin.

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `BLMAKINEKODU` | bigint |  | Bağlı kaydın numarası (`MRP_MAKINE.BLKODU`) |
| `BLSTKODU` | bigint |  | Bağlı kaydın numarası (`STOK.BLKODU`) |
| `MAKINE_ADI` | varchar | 30 | Makine adı |
| `OPERASYON_TANIMI` | varchar | 50 | Operasyon tanımı |
| `STOK_ADI` | varchar | 250 | Stok adı |
| `DURUMU` | smallint |  | Durum |
| `URETIM_MIKTARI` | double precision |  | Üretim miktarı |
| `BIRIM_SURE` | double precision |  | Birim süresi |
| `BASLAMA` | double precision |  | Başlangıç |
| `BITIS` | double precision |  | Bitiş |
| `URETILEN_MIKTAR` | double precision |  | Üretilen miktar |
| `TEDARIKCI` | smallint |  | Tedarikçi |
| `PARTI_NO` | integer |  | Parti numarası |
| `ONAYLANAN_MIKTAR` | double precision |  | Onaylanan miktar |
| `FIRE_MIKTARI` | double precision |  | Fire miktarı |
| `MIN_BASLAMA_ZAMANI` | timestamp |  | En erken başlangıç zamanı |
| `MIN_BITIS_ZAMANI` | timestamp |  | En erken bitiş zamanı |
| `MOLA_KULLAN` | smallint |  | Mola kullanılıyor mu? |
| `STOKKODU` | varchar | 30 | Stok kodu |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLMAKINEKODU` | [`MRP_MAKINE`](#mrp_makine) | BLKODU ile eşleşir |
| `BLSTKODU` | [`STOK`](01-stok-kart.md#stok) | BLKODU ile eşleşir |

## MRP_EMIRLERI_GANTT_DETAY

Üretim planının satırları *

> Bu tablo tek kaynakta görüldü; adı ve alanları kendi kurulumunuzda kontrol edin.

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `BLMASKODU` | bigint |  | Bağlı olduğu üst kaydın numarası |
| `BASLAMA_ZAMANI` | timestamp |  | Başlangıç zamanı |
| `BITIS_ZAMANI` | timestamp |  | Bitiş zamanı |
| `CALISMA_SURESI` | double precision |  | Çalışma süresi |
| `KAYIP_ZAMAN` | double precision |  | Kayıp zaman |
| `NET_CALISMA` | double precision |  | Net çalışma |
| `BIRIM_SURE` | double precision |  | Birim süresi |
| `URETIM_MIKTARI` | double precision |  | Üretim miktarı |
| `URETILEN_MIKTAR` | double precision |  | Üretilen miktar |
| `BLISEMRIKODU` | bigint |  | Bağlı kaydın numarası (`MRP_EMIRLERI_IS_EMRI.BLKODU`) |
| `BLMAKINEKODU` | bigint |  | Bağlı kaydın numarası (`MRP_MAKINE.BLKODU`) |
| `ONAYLANAN_MIKTAR` | double precision |  | Onaylanan miktar |
| `FIRE_MIKTARI` | double precision |  | Fire miktarı |
| `DURUMU` | smallint |  | Durum |
| `MOLA_SURESI` | double precision |  | Mola süresi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLMASKODU` | [`MRP_EMIRLERI_GANTT`](#mrp_emirleri_gantt) | BLKODU ile eşleşir * |
| `BLISEMRIKODU` | [`MRP_EMIRLERI_IS_EMRI`](#mrp_emirleri_is_emri) | BLKODU ile eşleşir |
| `BLMAKINEKODU` | [`MRP_MAKINE`](#mrp_makine) | BLKODU ile eşleşir |

## MRP_EMIRLERI_GANTT_KZAMAN

Üretim planındaki kayıp zamanlar *

> Bu tablo tek kaynakta görüldü; adı ve alanları kendi kurulumunuzda kontrol edin.

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `BLMASKODU` | bigint |  | Bağlı olduğu üst kaydın numarası |
| `DURUMU` | smallint |  | Durum |
| `BLMAKINEKODU` | bigint |  | Bağlı kaydın numarası (`MRP_MAKINE.BLKODU`) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLMASKODU` | [`MRP_EMIRLERI_GANTT`](#mrp_emirleri_gantt) | BLKODU ile eşleşir * |
| `BLMAKINEKODU` | [`MRP_MAKINE`](#mrp_makine) | BLKODU ile eşleşir |

## MRP_EMIRLERI_HURDA

Üretim emrinde öngörülen hurda *

> Bu tablo tek kaynakta görüldü; adı ve alanları kendi kurulumunuzda kontrol edin.

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `BLMASKODU` | bigint |  | Bağlı olduğu üst kaydın numarası |
| `BLSTKODU` | bigint |  | Bağlı kaydın numarası (`STOK.BLKODU`) |
| `STOK_ADI` | varchar | 250 | Stok adı |
| `MIKTARI` | double precision |  | Miktar |
| `BIRIMI` | varchar | 15 | Birim |
| `GERI_DONUSUM` | smallint |  | Geri dönüşüm |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLMASKODU` | [`MRP_EMIRLERI`](#mrp_emirleri) | BLKODU ile eşleşir * |
| `BLSTKODU` | [`STOK`](01-stok-kart.md#stok) | BLKODU ile eşleşir |

## MRP_EMIRLERI_HURDA_SONUC

Üretim emrinde gerçekleşen hurda *

> Bu tablo tek kaynakta görüldü; adı ve alanları kendi kurulumunuzda kontrol edin.

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `BLMASKODU` | bigint |  | Bağlı olduğu üst kaydın numarası |
| `MALIYET_TIPI` | smallint |  | Maliyet tipi |
| `BLSTKODU` | bigint |  | Bağlı kaydın numarası (`STOK.BLKODU`) |
| `STOK_ADI` | varchar | 250 | Stok adı |
| `MIKTARI` | double precision |  | Miktar |
| `ACIKLAMA` | varchar | 100 | Açıklama |
| `BIRIM_FIYATI` | double precision |  | Birim fiyatı |
| `BIRIMI` | varchar | 15 | Birim |
| `MODUL` | varchar | 10 | Modül |
| `GERI_DONUSUM` | smallint |  | Geri dönüşüm |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLMASKODU` | [`MRP_EMIRLERI_HURDA`](#mrp_emirleri_hurda) | BLKODU ile eşleşir * |
| `BLSTKODU` | [`STOK`](01-stok-kart.md#stok) | BLKODU ile eşleşir |

## MRP_EMIRLERI_KALITE

Üretim emrinin kalite kontrolleri *

> Bu tablo tek kaynakta görüldü; adı ve alanları kendi kurulumunuzda kontrol edin.

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `BLISEMRIKODU` | bigint |  | Bağlı kaydın numarası (`MRP_EMIRLERI_IS_EMRI.BLKODU`) |
| `GRUBU` | smallint |  | Ana grup |
| `TARIHI` | timestamp |  | Tarih |
| `URETILEN_MIKTAR` | double precision |  | Üretilen miktar |
| `ONAYLANAN_MIKTAR` | double precision |  | Onaylanan miktar |
| `ONAYLANMAYAN_MIKTAR` | double precision |  | Onaylanmayan miktar |
| `ONAY_DURUMU` | smallint |  | Onay durumu |
| `BAG_KODU` | varchar | 40 | Bağlantı kodu |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLISEMRIKODU` | [`MRP_EMIRLERI_IS_EMRI`](#mrp_emirleri_is_emri) | BLKODU ile eşleşir |

## MRP_EMIRLERI_KALITE_SONUCLAR

Kalite kontrol sonuçları *

> Bu tablo tek kaynakta görüldü; adı ve alanları kendi kurulumunuzda kontrol edin.

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `BLMASKODU` | bigint |  | Bağlı olduğu üst kaydın numarası |
| `BLSTKODU` | bigint |  | Bağlı kaydın numarası (`STOK.BLKODU`) |
| `ONAY` | smallint |  | Onay |
| `ACIKLAMA` | varchar | 50 | Açıklama |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLMASKODU` | [`MRP_EMIRLERI_KALITE`](#mrp_emirleri_kalite) | BLKODU ile eşleşir * |
| `BLSTKODU` | [`STOK`](01-stok-kart.md#stok) | BLKODU ile eşleşir |

## MRP_EMIRLERI_VERSIYON

Üretim emri sürümleri *

> Bu tablo tek kaynakta görüldü; adı ve alanları kendi kurulumunuzda kontrol edin.

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `BLMASKODU` | bigint |  | Bağlı olduğu üst kaydın numarası |
| `VERSIYON` | varchar | 30 | Sürüm |
| `DURUMU` | smallint |  | Durum |
| `ACIKLAMA` | varchar | 150 | Açıklama |
| `KAYIT_TARIHI` | timestamp |  | Kayıt zamanı |
| `KAYDEDEN` | varchar | 20 | Kaydı açan kullanıcı |
| `ONAY_TARIHI` | timestamp |  | Onay tarihi |
| `ONAYLAYAN` | varchar | 20 | Onaylayan |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLMASKODU` | [`MRP_EMIRLERI`](#mrp_emirleri) | BLKODU ile eşleşir * |

## MRP_HAMMADDE_GIRIS

Üretime ham madde girişleri *

> Bu tablo tek kaynakta görüldü; adı ve alanları kendi kurulumunuzda kontrol edin.

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `KONTROL_TARIHI` | timestamp |  | Kontrol tarihi |
| `KONTROL_NO` | varchar | 30 | Kontrol numarası |
| `BLSTKODU` | bigint |  | Bağlı kaydın numarası (`STOK.BLKODU`) |
| `GELIS_TARIHI` | timestamp |  | Geliş tarihi |
| `GELIS_EVRAKNO` | varchar | 30 | Geliş evrak numarası |
| `MIKTAR_SIPARIS` | double precision |  | Sipariş miktarı |
| `ONAY_DURUMU` | smallint |  | Onay durumu |
| `ACIKLAMA` | varchar | 200 | Açıklama |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLSTKODU` | [`STOK`](01-stok-kart.md#stok) | BLKODU ile eşleşir |

## MRP_IS_MERKEZI

İş merkezleri *

> Bu tablo tek kaynakta görüldü; adı ve alanları kendi kurulumunuzda kontrol edin.

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `IM_KODU` | varchar | 30 | İş merkezi kodu |
| `IM_TANIMI` | varchar | 100 | İş merkezi tanımı |
| `YETKILI_PERSONELLER` | blob |  | Yetkili personel |

## MRP_MAKINE

Makineler *

> Bu tablo tek kaynakta görüldü; adı ve alanları kendi kurulumunuzda kontrol edin.

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `MAKINE_ADI` | varchar | 30 | Makine adı |
| `ALIS_TARIHI` | timestamp |  | Alış tarihi |
| `SERI_NO` | varchar | 100 | Seri numarası |
| `PERSONEL_MALIYETI` | double precision |  | Personel maliyeti |
| `MOLA_KULLAN` | smallint |  | Mola kullanılıyor mu? |
| `YETKILI_PERSONELLER` | blob |  | Yetkili personel |

## MRP_MAKINE_PERSONEL

Makinede çalışan personel *

> Bu tablo tek kaynakta görüldü; adı ve alanları kendi kurulumunuzda kontrol edin.

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `BLMASKODU` | bigint |  | Bağlı olduğu üst kaydın numarası |
| `MAKINE_ADI` | varchar | 30 | Makine adı |
| `PERSONEL` | varchar | 45 | Personel |
| `VARSAYILAN` | smallint |  | Varsayılan mı? |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLMASKODU` | [`MRP_MAKINE`](#mrp_makine) | BLKODU ile eşleşir * |

## MRP_MAKINE_STOK

Makinede üretilen stoklar *

> Bu tablo tek kaynakta görüldü; adı ve alanları kendi kurulumunuzda kontrol edin.

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `BLMASKODU` | bigint |  | Bağlı olduğu üst kaydın numarası |
| `BLSTKODU` | bigint |  | Bağlı kaydın numarası (`STOK.BLKODU`) |
| `STOK_ADI` | varchar | 250 | Stok adı |
| `BIRIM_SURE` | double precision |  | Birim süresi |
| `PARTI_MIKTARI` | double precision |  | Parti miktarı |
| `OPERASYON_TANIMI` | varchar | 50 | Operasyon tanımı |
| `BIRIMI` | varchar | 15 | Birim |
| `STOKKODU` | varchar |  | Stok kodu |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLMASKODU` | [`MRP_MAKINE`](#mrp_makine) | BLKODU ile eşleşir * |
| `BLSTKODU` | [`STOK`](01-stok-kart.md#stok) | BLKODU ile eşleşir |

## MRP_MAKINE_BAKIM_TANIM

Makine bakım tanımları *

> Bu tablo tek kaynakta görüldü; adı ve alanları kendi kurulumunuzda kontrol edin.

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `BLMASKODU` | bigint |  | Bağlı olduğu üst kaydın numarası |
| `TANIMI` | varchar | 30 | Tanım |
| `PERSONEL` | varchar | 30 | Personel |
| `ACIKLAMA` | varchar | 150 | Açıklama |
| `RESMI_TATIL` | varchar | 30 | Resmî tatil mi? |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLMASKODU` | [`MRP_MAKINE`](#mrp_makine) | BLKODU ile eşleşir * |

## MRP_MAKINE_BAKIM_HRK

Makine bakım kayıtları *

> Bu tablo tek kaynakta görüldü; adı ve alanları kendi kurulumunuzda kontrol edin.

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `BLMASKODU` | bigint |  | Bağlı olduğu üst kaydın numarası |
| `BAKIM_TARIHI` | timestamp |  | Bakım tarihi |
| `PERSONEL` | varchar | 30 | Personel |
| `DURUMU` | smallint |  | Durum |
| `ACIKLAMA` | varchar | 100 | Açıklama |
| `BLMAKINEKODU` | bigint |  | Bağlı kaydın numarası (`MRP_MAKINE.BLKODU`) |
| `BAKIM_MALIYETI` | double precision |  | Bakım maliyeti |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLMASKODU` | [`MRP_MAKINE`](#mrp_makine) | BLKODU ile eşleşir * |
| `BLMAKINEKODU` | [`MRP_MAKINE`](#mrp_makine) | BLKODU ile eşleşir |

## MRP_OPERASYON

Operasyon tanımları *

> Bu tablo tek kaynakta görüldü; adı ve alanları kendi kurulumunuzda kontrol edin.

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `OPERASYON_KODU` | varchar | 20 | Operasyon kodu |
| `TANIMI` | varchar | 50 | Tanım |
| `ACIKLAMA` | varchar | 100 | Açıklama |
| `TEDARIKCI` | smallint |  | Tedarikçi |

## MRP_DURUS_TANIMLARI

Duruş nedeni tanımları *

> Bu tablo tek kaynakta görüldü; adı ve alanları kendi kurulumunuzda kontrol edin.

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `ACIKLAMA` | varchar | 100 | Açıklama |

## MRP_KAYIP_ZAMAN

Kayıp zaman kayıtları *

> Bu tablo tek kaynakta görüldü; adı ve alanları kendi kurulumunuzda kontrol edin.

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `BASLAMA_ZAMANI` | timestamp |  | Başlangıç zamanı |
| `BITIS_ZAMANI` | timestamp |  | Bitiş zamanı |
| `ACIKLAMA` | varchar | 100 | Açıklama |
| `ISLEM_TIPI` | smallint |  | İşlem tipi |

## MRP_MESAI_TAKVIMI

Çalışma takvimi *

> Bu tablo tek kaynakta görüldü; adı ve alanları kendi kurulumunuzda kontrol edin.

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `BASLAMA_TARIHI` | timestamp |  | Başlangıç tarihi |
| `GRUBU` | varchar | 30 | Ana grup |
| `BITIS_TARIHI` | timestamp |  | Bitiş tarihi |

## MRP_MOLA

Mola tanımları *

> Bu tablo tek kaynakta görüldü; adı ve alanları kendi kurulumunuzda kontrol edin.

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `BASLAMA_SAATI` | timestamp |  | Başlangıç saati |
| `BITIS_SAATI` | timestamp |  | Bitiş saati |
| `MOLA_TURU` | smallint |  | Mola türü |

## STOK_MRP_KK

Stokun üretim kalite kontrol tanımları *

> Bu tablo tek kaynakta görüldü; adı ve alanları kendi kurulumunuzda kontrol edin.

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `BLSTKODU` | bigint |  | Bağlı kaydın numarası (`STOK.BLKODU`) |
| `TANIM_ADI` | varchar | 40 | Tanım adı |
| `TOLERANS_1` | double precision |  | Tolerans 1 |
| `TOLERANS_2` | double precision |  | Tolerans 2 |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLSTKODU` | [`STOK`](01-stok-kart.md#stok) | BLKODU ile eşleşir |

## URETIM_SERILOT

Üretimin seri ve lot numaraları *

> Bu tablo tek kaynakta görüldü; adı ve alanları kendi kurulumunuzda kontrol edin.

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `MODUL` | varchar | 20 | Modül |
| `SERINO` | varchar | 100 | Seri numarası |
| `MIKTARI` | double precision |  | Miktar |
| `SON_KULLANMA_TARIHI` | timestamp |  | Son kullanma tarihi |
| `URETIM_TARIHI` | timestamp |  | Üretim tarihi |
| `BLSTKODU` | bigint |  | Bağlı kaydın numarası (`STOK.BLKODU`) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLSTKODU` | [`STOK`](01-stok-kart.md#stok) | BLKODU ile eşleşir |
