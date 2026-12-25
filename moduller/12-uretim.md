# Üretim (MRP) Modülü

[← Ana sayfa](../README.md) · 41 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`BASIT_URETIM`](#basit_uretim) | Basit üretim fişleri | 43 |
| [`BASIT_URETIMHR`](#basit_uretimhr) | Basit üretim fişinin satırları | 27 |
| [`BASIT_URETIM_PRC`](#basit_uretim_prc) | Basit üretimde parçalama fişleri | 19 |
| [`BASIT_URETIM_PRC_KAYNAK`](#basit_uretim_prc_kaynak) | Parçalanan (kaynak) stoklar | 19 |
| [`BASIT_URETIM_PRC_HEDEF`](#basit_uretim_prc_hedef) | Parçalama sonucu çıkan stoklar | 19 |
| [`MRP_EMIRLERI`](#mrp_emirleri) | Üretim emirleri | 37 |
| [`MRP_EMIRLERI_DETAY`](#mrp_emirleri_detay) | Üretim emrinin satırları | 52 |
| [`MRP_EMIRLERI_DETAY_ESLESTIRME`](#mrp_emirleri_detay_eslestirme) | Üretim emri satır eşleştirmeleri | 5 |
| [`MRP_EMIRLERI_SIPARIS_DETAY`](#mrp_emirleri_siparis_detay) | Üretim emrinin sipariş bağlantıları | 4 |
| [`MRP_EMIRLERI_OPERASYON`](#mrp_emirleri_operasyon) | Üretim emrinin operasyonları | 16 |
| [`MRP_EMIRLERI_MAKINE`](#mrp_emirleri_makine) | Üretim emrinde kullanılan makineler | 17 |
| [`MRP_EMIRLERI_IS_EMRI`](#mrp_emirleri_is_emri) | İş emirleri | 10 |
| [`MRP_EMIRLERI_IS_EMRI_DETAY`](#mrp_emirleri_is_emri_detay) | İş emrinin satırları | 37 |
| [`MRP_EMIRLERI_EKMALIYET`](#mrp_emirleri_ekmaliyet) | Üretim emrinin ek maliyetleri | 4 |
| [`MRP_EMIRLERI_FASON`](#mrp_emirleri_fason) | Fason üretim kayıtları | 35 |
| [`MRP_EMIRLERI_FASON_GIDEN`](#mrp_emirleri_fason_giden) | Fasona gönderilenler | 9 |
| [`MRP_EMIRLERI_FASON_GELEN`](#mrp_emirleri_fason_gelen) | Fasondan gelenler | 11 |
| [`MRP_EMIRLERI_FASON_STOK`](#mrp_emirleri_fason_stok) | Fasondaki stoklar | 23 |
| [`MRP_EMIRLERI_GANTT`](#mrp_emirleri_gantt) | Üretim planı (Gantt) | 25 |
| [`MRP_EMIRLERI_GANTT_DETAY`](#mrp_emirleri_gantt_detay) | Üretim planının satırları | 19 |
| [`MRP_EMIRLERI_GANTT_KZAMAN`](#mrp_emirleri_gantt_kzaman) | Üretim planındaki kayıp zamanlar | 6 |
| [`MRP_EMIRLERI_HURDA`](#mrp_emirleri_hurda) | Üretim emrinde öngörülen hurda | 9 |
| [`MRP_EMIRLERI_HURDA_SONUC`](#mrp_emirleri_hurda_sonuc) | Üretim emrinde gerçekleşen hurda | 14 |
| [`MRP_EMIRLERI_KALITE`](#mrp_emirleri_kalite) | Üretim emrinin kalite kontrolleri | 16 |
| [`MRP_EMIRLERI_KALITE_SONUCLAR`](#mrp_emirleri_kalite_sonuclar) | Kalite kontrol sonuçları | 8 |
| [`MRP_EMIRLERI_VERSIYON`](#mrp_emirleri_versiyon) | Üretim emri sürümleri | 10 |
| [`MRP_HAMMADDE_GIRIS`](#mrp_hammadde_giris) | Üretime ham madde girişleri | 16 |
| [`MRP_IS_MERKEZI`](#mrp_is_merkezi) | İş merkezleri | 4 |
| [`MRP_MAKINE`](#mrp_makine) | Makineler | 11 |
| [`MRP_MAKINE_PERSONEL`](#mrp_makine_personel) | Makinede çalışan personel | 9 |
| [`MRP_MAKINE_STOK`](#mrp_makine_stok) | Makinede üretilen stoklar | 10 |
| [`MRP_MAKINE_BAKIM_TANIM`](#mrp_makine_bakim_tanim) | Makine bakım tanımları | 8 |
| [`MRP_MAKINE_BAKIM_HRK`](#mrp_makine_bakim_hrk) | Makine bakım kayıtları | 8 |
| [`MRP_OPERASYON`](#mrp_operasyon) | Operasyon tanımları | 5 |
| [`MRP_DURUS_TANIMLARI`](#mrp_durus_tanimlari) | Duruş nedeni tanımları | 2 |
| [`MRP_KAYIP_ZAMAN`](#mrp_kayip_zaman) | Kayıp zaman kayıtları | 6 |
| [`MRP_MESAI_TAKVIMI`](#mrp_mesai_takvimi) | Çalışma takvimi | 4 |
| [`MRP_MOLA`](#mrp_mola) | Mola tanımları | 4 |
| [`STOK_MRP_KK`](#stok_mrp_kk) | Stokun üretim kalite kontrol tanımları | 10 |
| [`URETIM_SERILOT`](#uretim_serilot) | Üretimin seri ve lot numaraları | 9 |
| [`MRP_EMIRLERI_MALIYET_TEMP`](#mrp_emirleri_maliyet_temp) | Üretim emri maliyetinin geçici hesap satırları | 13 |

## BASIT_URETIM

Basit üretim fişleri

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
| `SIPARIS_NO` | varchar | 30 | Sipariş numarası |
| `DIGMLY_HESAP_KODU` | varchar | 30 | Diğer maliyetlerin hesap kodu |
| `S_URETIM_MIKTARI` | double precision |  | Sonuçta üretim miktarı |
| `S_FIRE_MIKTARI` | double precision |  | Sonuçta fire miktarı |
| `S_BRM_MAMUL_MALIYETI` | double precision |  | Sonuçta birim mamul maliyeti |
| `S_BRM_MAMUL_FIRE_MLY` | double precision |  | Sonuçta birim fire maliyeti |
| `S_BRM_DIGER_MALIYETLER` | double precision |  | Sonuçta birim diğer maliyetler |
| `S_BRM_ARA_MALIYET` | double precision |  | Sonuçta birim ara maliyet |
| `S_BRM_TOPLAM_MALIYET` | double precision |  | Sonuçta birim toplam maliyet |
| `S_TPL_MAMUL_MALIYETI` | double precision |  | Sonuçta toplam mamul maliyeti |
| `S_TPL_MAMUL_FIRE_MLY` | double precision |  | Sonuçta toplam mamul fire maliyeti |
| `S_TPL_DIGER_MALIYETLER` | double precision |  | Sonuçta toplam diğer maliyetler |
| `S_TPL_FIRE_MALIYETI` | double precision |  | Sonuçta toplam fire maliyeti |
| `S_TPL_TOPLAM_MALIYET` | double precision |  | Sonuçta genel toplam maliyet |
| `S_FIRE_ORANI` | double precision |  | Sonuçta fire oranı |
| `S_NET_URETILEN` | double precision |  | Sonuçta net üretilen miktar |
| `S_BRM_URETIM_FIREMLYT` | double precision |  | Sonuçta birim üretim fire maliyeti |
| `S_URETIM_TARIHI` | timestamp |  | Sonuçta üretim tarihi |
| `S_URETIM_ACIKLAMA` | varchar | 100 | Sonuçta üretim açıklaması |
| `SUBE_ORTAK` | smallint |  | Şubelerde ortak kullanma seçeneği |
| `BLRECETEKODU` | bigint |  | Reçete kaydının numarası |
| `ENTEGRASYON_YAPILDI` | smallint |  | Entegrasyonun yapılma durumu |
| `BLSPHRKODU` | bigint |  | Bağlı kaydın numarası (`SIPARISHR.BLKODU`) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLSTKODU` | [`STOK`](01-stok-kart.md#stok) | BLKODU ile eşleşir |
| `BLSPHRKODU` | [`SIPARISHR`](09-siparis.md#siparishr) | BLKODU ile eşleşir * |

## BASIT_URETIMHR

Basit üretim fişinin satırları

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
| `SERILOT_MALIYET_ESLESTIR` | smallint |  | Maliyeti seri veya lot ile eşleştirme seçeneği |
| `KPB_KARSILIGI` | double precision |  | Ana para birimindeki karşılığı |
| `SABIT_MIKTARMI` | smallint |  | Sabit miktar seçeneği |
| `SABIT_FIREMI` | smallint |  | Sabit fire seçeneği |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLMASKODU` | [`BASIT_URETIM`](#basit_uretim) | BLKODU ile eşleşir * |
| `BLSTKODU` | [`STOK`](01-stok-kart.md#stok) | BLKODU ile eşleşir |
| `BLHZMKODU` | [`HIZMET`](01-stok-kart.md#hizmet) | BLKODU ile eşleşir |

## BASIT_URETIM_PRC

Basit üretimde parçalama fişleri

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
| `BLRECETEKODU` | bigint |  | Reçete kaydının numarası |

## BASIT_URETIM_PRC_KAYNAK

Parçalanan (kaynak) stoklar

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
| `GEREKLI_MIKTAR` | double precision |  | Gerekli miktar |
| `SERILOT_MALIYET_ESLESTIR` | smallint |  | Maliyeti seri veya lot ile eşleştirme seçeneği |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLMASKODU` | [`BASIT_URETIM_PRC`](#basit_uretim_prc) | BLKODU ile eşleşir * |
| `BLSTKODU` | [`STOK`](01-stok-kart.md#stok) | BLKODU ile eşleşir |

## BASIT_URETIM_PRC_HEDEF

Parçalama sonucu çıkan stoklar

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
| `MALIYET_FIYATI_TEMEL` | double precision |  | Temel maliyet fiyatı |
| `SERILOT_MALIYET_ESLESTIR` | smallint |  | Maliyeti seri veya lot ile eşleştirme seçeneği |
| `PLANLAMA_MIKTARI` | double precision |  | Planlanan miktar |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLMASKODU` | [`BASIT_URETIM_PRC`](#basit_uretim_prc) | BLKODU ile eşleşir * |
| `BLSTKODU` | [`STOK`](01-stok-kart.md#stok) | BLKODU ile eşleşir |

## MRP_EMIRLERI

Üretim emirleri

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
| `RESMI_TATIL` | varchar | 30 | Resmî tatil tanımı |
| `ISEMRI_ZAMAN` | smallint |  | İş emrinde zaman seçimi |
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
| `GANTT_ZAMAN_TIPI` | smallint |  | Gantt çizelgesinde zaman tipi |
| `GANTT_LEVEL_WIDTH` | smallint |  | Gantt çizelgesinde düzey genişliği |
| `GANTT_LEVEL_STEP` | smallint |  | Gantt çizelgesinde düzey adımı |
| `GANTT_IS_EMRI` | smallint |  | Gantt çizelgesinde iş emri seçeneği |
| `ISEMRI_ARALIK` | smallint |  | İş emirleri arasındaki süre |
| `GANTT_YENILE` | smallint |  | Gantt çizelgesini yenileme seçeneği |
| `MALIYET_HESAPLANDI` | smallint |  | Maliyetin hesaplanma durumu |
| `SONUC_MALIYETI_HESAPLANDI` | smallint |  | Sonuç maliyetinin hesaplanma durumu |
| `AGAC_OPERASYON` | smallint |  | Ürün ağacında operasyon seçeneği |
| `STOK_ENTEGRASYONU` | smallint |  | Stok entegrasyonunun durumu |
| `GANTT_TEDARIKCI` | smallint |  | Gantt çizelgesinde tedarikçi seçeneği |
| `GANTT_MOLAYI_GOSTER` | smallint |  | Gantt çizelgesinde molayı gösterme seçeneği |
| `ISEMRI_OPERASYON_BAZINDA` | smallint |  | İş emrini operasyon bazında açma seçeneği |
| `URETIM_ONCELIGI` | double precision |  | Üretim önceliği |
| `STOK_ENT_TARIHI` | timestamp |  | Stok entegrasyon tarihi |
| `MLYHES_TARIHI_PLAN` | timestamp |  | Planlanan maliyetin hesaplandığı tarih |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLCRKODU` | [`CARI`](04-cari.md#cari) | BLKODU ile eşleşir |
| `BLSPKODU` | [`SIPARIS`](09-siparis.md#siparis) | BLKODU ile eşleşir |
| `BLSTKODU` | [`STOK`](01-stok-kart.md#stok) | BLKODU ile eşleşir |

## MRP_EMIRLERI_DETAY

Üretim emrinin satırları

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
| `BLPARENTKODU` | bigint |  | Üst kaydın numarası |
| `MIKTARI_YM` | double precision |  | Yarı mamul miktarı |
| `FIRE_ALTURUN` | double precision |  | Alt üründeki fire |
| `MIKTARI_URETILEBILIR` | double precision |  | Üretilebilir miktar |
| `YARIMAMUL_MALIYETI_SNC` | double precision |  | Gerçekleşen yarı mamul maliyeti |
| `ELEKTRIK_MALIYETI_SNC` | double precision |  | Gerçekleşen elektrik maliyeti |
| `PERSONEL_MALIYETI_SNC` | double precision |  | Gerçekleşen personel maliyeti |
| `DIGER_MALIYETLER_SNC` | double precision |  | Gerçekleşen diğer maliyetler |
| `TOPLAM_MALIYET_SNC` | double precision |  | Gerçekleşen toplam maliyet |
| `FIRE_MALIYETI_SNC` | double precision |  | Gerçekleşen fire maliyeti |
| `ORTALAMA_MALIYET_SNC` | double precision |  | Gerçekleşen ortalama maliyet |
| `BLFASONKODU` | bigint |  | Bağlı kaydın numarası (`MRP_EMIRLERI_FASON.BLKODU`) |
| `MALIYET_GERIDONUSUM_SNC` | double precision |  | Gerçekleşen geri dönüşüm maliyeti |
| `SIRALAMA_TEMP` | smallint |  | Geçici sıralama |
| `MIKTARI_STOK_KULLAN` | double precision |  | Stoktan kullanılacak miktar |
| `MALIYET_GERIDONUSUM_PLN` | double precision |  | Planlanan geri dönüşüm maliyeti |
| `SERILOT_MALIYET_ESLESTIR` | smallint |  | Maliyeti seri veya lot ile eşleştirme seçeneği |
| `BLSTOKEKOZL_KODU` | bigint |  | Ek özellik kaydının numarası |
| `RCTEDT_BLKODU` | bigint |  | Reçete kaydının numarası |
| `AGAC_FONT_RENK` | integer |  | Ürün ağacında yazı rengi |
| `AGAC_ZEMIN_RENK` | integer |  | Ürün ağacında zemin rengi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLMASKODU` | [`MRP_EMIRLERI`](#mrp_emirleri) | BLKODU ile eşleşir * |
| `BLSTKODU` | [`STOK`](01-stok-kart.md#stok) | BLKODU ile eşleşir |
| `BLFASONKODU` | [`MRP_EMIRLERI_FASON`](#mrp_emirleri_fason) | BLKODU ile eşleşir * |

## MRP_EMIRLERI_DETAY_ESLESTIRME

Üretim emri satır eşleştirmeleri

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `BLMASKODU` | bigint |  | Bağlı olduğu üst kaydın numarası |
| `BLURKODU` | bigint |  | Bağlı kaydın numarası (`MRP_EMIRLERI.BLKODU`) |
| `MASTER_BLSTKODU` | bigint |  | Bağlı kaydın numarası (`STOK.BLKODU`) |
| `HAMMADDE_BLSTKODU` | bigint |  | Bağlı kaydın numarası (`STOK.BLKODU`) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLMASKODU` | [`MRP_EMIRLERI_DETAY`](#mrp_emirleri_detay) | BLKODU ile eşleşir * |
| `BLURKODU` | [`MRP_EMIRLERI`](#mrp_emirleri) | BLKODU ile eşleşir * |
| `MASTER_BLSTKODU` | [`STOK`](01-stok-kart.md#stok) | BLKODU ile eşleşir * |
| `HAMMADDE_BLSTKODU` | [`STOK`](01-stok-kart.md#stok) | BLKODU ile eşleşir * |

## MRP_EMIRLERI_SIPARIS_DETAY

Üretim emrinin sipariş bağlantıları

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

Üretim emrinin operasyonları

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
| `BLOPERASYONKODU` | bigint |  | Bağlı kaydın numarası (`MRP_OPERASYON.BLKODU`) |
| `BLURKODU` | bigint |  | Bağlı kaydın numarası (`MRP_EMIRLERI.BLKODU`) |
| `BLHRKODU` | bigint |  | Bağlı hareket satırının numarası |
| `FIRE_ALTURUN` | double precision |  | Alt üründeki fire |
| `MIKTARI_URETILEBILIR` | double precision |  | Üretilebilir miktar |
| `HAMMADDE_BLKODU` | blob |  | Kullanılan ham maddelerin kayıt numaraları |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLURKODU` | [`MRP_EMIRLERI`](#mrp_emirleri) | BLKODU ile eşleşir * |
| `BLOPERASYONKODU` | [`MRP_OPERASYON`](#mrp_operasyon) | BLKODU ile eşleşir * |

## MRP_EMIRLERI_MAKINE

Üretim emrinde kullanılan makineler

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
| `BLURKODU` | bigint |  | Bağlı kaydın numarası (`MRP_EMIRLERI.BLKODU`) |
| `BLHRKODU` | bigint |  | Bağlı hareket satırının numarası |
| `BLPERSKODU` | bigint |  | Personel kaydının numarası |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLMASKODU` | [`MRP_EMIRLERI`](#mrp_emirleri) | BLKODU ile eşleşir * |
| `BLMAKINEKODU` | [`MRP_MAKINE`](#mrp_makine) | BLKODU ile eşleşir |
| `BLCRKODU` | [`CARI`](04-cari.md#cari) | BLKODU ile eşleşir |
| `BLURKODU` | [`MRP_EMIRLERI`](#mrp_emirleri) | BLKODU ile eşleşir * |

## MRP_EMIRLERI_IS_EMRI

İş emirleri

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
| `BLURKODU` | bigint |  | Bağlı kaydın numarası (`MRP_EMIRLERI.BLKODU`) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLURKODU` | [`MRP_EMIRLERI`](#mrp_emirleri) | BLKODU ile eşleşir * |

## MRP_EMIRLERI_IS_EMRI_DETAY

İş emrinin satırları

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
| `BLURKODU` | bigint |  | Bağlı kaydın numarası (`MRP_EMIRLERI.BLKODU`) |
| `BIRIM_SURE_ORT` | double precision |  | Ortalama birim süre |
| `KK_ONAY_MIKTARI` | double precision |  | Kalite kontrolde onaylanan miktar |
| `KK_IPTAL_MIKTARI` | double precision |  | Kalite kontrolde iptal edilen miktar |
| `BLPERSKODU` | bigint |  | Personel kaydının numarası |
| `BLURHRKODU` | bigint |  | Bağlı kaydın numarası (`MRP_EMIRLERI_DETAY.BLKODU`) |
| `BLOPRKODU` | bigint |  | Bağlı kaydın numarası (`MRP_EMIRLERI_OPERASYON.BLKODU`) |
| `OTO_UYARI` | smallint |  | Otomatik uyarı seçeneği |
| `BLMKZKODU` | bigint |  | Kayıp zaman kaydının numarası |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLMASKODU` | [`MRP_EMIRLERI_IS_EMRI`](#mrp_emirleri_is_emri) | BLKODU ile eşleşir * |
| `BLSTKODU` | [`STOK`](01-stok-kart.md#stok) | BLKODU ile eşleşir |
| `BLCRKODU` | [`CARI`](04-cari.md#cari) | BLKODU ile eşleşir |
| `BLMAKINEKODU` | [`MRP_MAKINE`](#mrp_makine) | BLKODU ile eşleşir |
| `BLSPKODU` | [`SIPARIS`](09-siparis.md#siparis) | BLKODU ile eşleşir |
| `BLURKODU` | [`MRP_EMIRLERI`](#mrp_emirleri) | BLKODU ile eşleşir * |
| `BLURHRKODU` | [`MRP_EMIRLERI_DETAY`](#mrp_emirleri_detay) | BLKODU ile eşleşir * |
| `BLOPRKODU` | [`MRP_EMIRLERI_OPERASYON`](#mrp_emirleri_operasyon) | BLKODU ile eşleşir * |

## MRP_EMIRLERI_EKMALIYET

Üretim emrinin ek maliyetleri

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

Fason üretim kayıtları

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
| `BLURKODU` | bigint |  | Bağlı kaydın numarası (`MRP_EMIRLERI.BLKODU`) |
| `BLURHRKODU` | bigint |  | Bağlı kaydın numarası (`MRP_EMIRLERI_DETAY.BLKODU`) |
| `DIGER_MALIYET_TIPI` | smallint |  | Diğer maliyetin tipi |
| `PLN_MALIYET_YM` | double precision |  | Planlanan yarı mamul maliyeti |
| `PLN_MALIYET_FIRE` | double precision |  | Planlanan fire maliyeti |
| `PLN_MALIYET_FASON` | double precision |  | Planlanan fason maliyeti |
| `PLN_MALIYET_NAKLIYE` | double precision |  | Planlanan nakliye maliyeti |
| `PLN_MALIYET_DIGER` | double precision |  | Planlanan diğer maliyet |
| `PLN_MALIYET_TOPLAM` | double precision |  | Planlanan toplam maliyet |
| `SNC_MALIYET_YM` | double precision |  | Gerçekleşen yarı mamul maliyeti |
| `SNC_MALIYET_FIRE` | double precision |  | Gerçekleşen fire maliyeti |
| `SNC_MALIYET_FASON` | double precision |  | Gerçekleşen fason maliyeti |
| `SNC_MALIYET_NAKLIYE` | double precision |  | Gerçekleşen nakliye maliyeti |
| `SNC_MALIYET_DIGER` | double precision |  | Gerçekleşen diğer maliyet |
| `SNC_MALIYET_TOPLAM` | double precision |  | Gerçekleşen toplam maliyet |
| `PLN_MALIYET_BIRIM` | double precision |  | Planlanan birim maliyet |
| `SNC_MALIYET_BIRIM` | double precision |  | Gerçekleşen birim maliyet |
| `PLN_MALIYET_HESAPLANDI` | smallint |  | Planlanan maliyetin hesaplanma durumu |
| `SNC_MALIYET_HESAPLANDI` | smallint |  | Gerçekleşen maliyetin hesaplanma durumu |
| `STOK_ENTEGRASYONU` | smallint |  | Stok entegrasyonunun durumu |
| `URETIM_EMIR_KODU` | varchar | 20 | Üretim emri kodu |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLSTKODU` | [`STOK`](01-stok-kart.md#stok) | BLKODU ile eşleşir |
| `BLCRKODU` | [`CARI`](04-cari.md#cari) | BLKODU ile eşleşir |
| `BLURKODU` | [`MRP_EMIRLERI`](#mrp_emirleri) | BLKODU ile eşleşir * |
| `BLURHRKODU` | [`MRP_EMIRLERI_DETAY`](#mrp_emirleri_detay) | BLKODU ile eşleşir * |

## MRP_EMIRLERI_FASON_GIDEN

Fasona gönderilenler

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
| `IRSALIYE_NO` | varchar | 30 | İrsaliye numarası |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLMASKODU` | [`MRP_EMIRLERI_FASON`](#mrp_emirleri_fason) | BLKODU ile eşleşir * |
| `BLSTKODU` | [`STOK`](01-stok-kart.md#stok) | BLKODU ile eşleşir |
| `BLIRSKODU` | [`IRSALIYE`](08-irsaliye.md#irsaliye) | BLKODU ile eşleşir |

## MRP_EMIRLERI_FASON_GELEN

Fasondan gelenler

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
| `TAH_GELIS_TARIHI` | timestamp |  | Tahmini geliş tarihi |
| `TAH_MIKTARI` | double precision |  | Tahmini miktar |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLMASKODU` | [`MRP_EMIRLERI_FASON`](#mrp_emirleri_fason) | BLKODU ile eşleşir * |
| `BLSTKODU` | [`STOK`](01-stok-kart.md#stok) | BLKODU ile eşleşir |

## MRP_EMIRLERI_FASON_STOK

Fasondaki stoklar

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
| `BLURKODU` | bigint |  | Bağlı kaydın numarası (`MRP_EMIRLERI.BLKODU`) |
| `BLURHRKODU` | bigint |  | Bağlı kaydın numarası (`MRP_EMIRLERI_DETAY.BLKODU`) |
| `PLN_MALIYET_YM` | double precision |  | Planlanan yarı mamul maliyeti |
| `PLN_MALIYET_ARATOP` | double precision |  | Planlanan maliyetin ara toplamı |
| `PLN_MALIYET_FIRE` | double precision |  | Planlanan fire maliyeti |
| `PLN_MALIYET_GENTOP` | double precision |  | Planlanan maliyetin genel toplamı |
| `SNC_MALIYET_YM` | double precision |  | Gerçekleşen yarı mamul maliyeti |
| `SNC_MALIYET_ARATOP` | double precision |  | Gerçekleşen maliyetin ara toplamı |
| `SNC_MALIYET_FIRE` | double precision |  | Gerçekleşen fire maliyeti |
| `SNC_MALIYET_GENTOP` | double precision |  | Gerçekleşen maliyetin genel toplamı |
| `MIKTARI_YM` | double precision |  | Yarı mamul miktarı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLSTKODU` | [`STOK`](01-stok-kart.md#stok) | BLKODU ile eşleşir |
| `BLMASKODU` | [`MRP_EMIRLERI_FASON`](#mrp_emirleri_fason) | BLKODU ile eşleşir * |
| `BLURKODU` | [`MRP_EMIRLERI`](#mrp_emirleri) | BLKODU ile eşleşir * |
| `BLURHRKODU` | [`MRP_EMIRLERI_DETAY`](#mrp_emirleri_detay) | BLKODU ile eşleşir * |

## MRP_EMIRLERI_GANTT

Üretim planı (Gantt)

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
| `BLURKODU` | bigint |  | Bağlı kaydın numarası (`MRP_EMIRLERI.BLKODU`) |
| `BLURHRKODU` | bigint |  | Bağlı kaydın numarası (`MRP_EMIRLERI_DETAY.BLKODU`) |
| `BLPARENTKODU` | bigint |  | Üst kaydın numarası |
| `BLOPRKODU` | bigint |  | Bağlı kaydın numarası (`MRP_EMIRLERI_OPERASYON.BLKODU`) |
| `SIPARIS_VERILDI` | smallint |  | Siparişin verilme durumu |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLMAKINEKODU` | [`MRP_MAKINE`](#mrp_makine) | BLKODU ile eşleşir |
| `BLSTKODU` | [`STOK`](01-stok-kart.md#stok) | BLKODU ile eşleşir |
| `BLURKODU` | [`MRP_EMIRLERI`](#mrp_emirleri) | BLKODU ile eşleşir * |
| `BLURHRKODU` | [`MRP_EMIRLERI_DETAY`](#mrp_emirleri_detay) | BLKODU ile eşleşir * |
| `BLOPRKODU` | [`MRP_EMIRLERI_OPERASYON`](#mrp_emirleri_operasyon) | BLKODU ile eşleşir * |

## MRP_EMIRLERI_GANTT_DETAY

Üretim planının satırları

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
| `BLURKODU` | bigint |  | Bağlı kaydın numarası (`MRP_EMIRLERI.BLKODU`) |
| `BLURHRKODU` | bigint |  | Bağlı kaydın numarası (`MRP_EMIRLERI_DETAY.BLKODU`) |
| `IEDURUMU` | smallint |  | İş emrinin durumu |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLMASKODU` | [`MRP_EMIRLERI_GANTT`](#mrp_emirleri_gantt) | BLKODU ile eşleşir * |
| `BLISEMRIKODU` | [`MRP_EMIRLERI_IS_EMRI`](#mrp_emirleri_is_emri) | BLKODU ile eşleşir |
| `BLMAKINEKODU` | [`MRP_MAKINE`](#mrp_makine) | BLKODU ile eşleşir |
| `BLURKODU` | [`MRP_EMIRLERI`](#mrp_emirleri) | BLKODU ile eşleşir * |
| `BLURHRKODU` | [`MRP_EMIRLERI_DETAY`](#mrp_emirleri_detay) | BLKODU ile eşleşir * |

## MRP_EMIRLERI_GANTT_KZAMAN

Üretim planındaki kayıp zamanlar

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `BLMASKODU` | bigint |  | Bağlı olduğu üst kaydın numarası |
| `DURUMU` | smallint |  | Durum |
| `BLMAKINEKODU` | bigint |  | Bağlı kaydın numarası (`MRP_MAKINE.BLKODU`) |
| `BLURKODU` | bigint |  | Bağlı kaydın numarası (`MRP_EMIRLERI.BLKODU`) |
| `BLKZKODU` | bigint |  | Bağlı kaydın numarası (`MRP_KAYIP_ZAMAN.BLKODU`) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLMASKODU` | [`MRP_EMIRLERI_GANTT`](#mrp_emirleri_gantt) | BLKODU ile eşleşir * |
| `BLMAKINEKODU` | [`MRP_MAKINE`](#mrp_makine) | BLKODU ile eşleşir |
| `BLURKODU` | [`MRP_EMIRLERI`](#mrp_emirleri) | BLKODU ile eşleşir * |
| `BLKZKODU` | [`MRP_KAYIP_ZAMAN`](#mrp_kayip_zaman) | BLKODU ile eşleşir * |

## MRP_EMIRLERI_HURDA

Üretim emrinde öngörülen hurda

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
| `BLURHRKODU` | bigint |  | Bağlı kaydın numarası (`MRP_EMIRLERI_DETAY.BLKODU`) |
| `BLOPRKODU` | bigint |  | Bağlı kaydın numarası (`MRP_EMIRLERI_OPERASYON.BLKODU`) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLMASKODU` | [`MRP_EMIRLERI`](#mrp_emirleri) | BLKODU ile eşleşir * |
| `BLSTKODU` | [`STOK`](01-stok-kart.md#stok) | BLKODU ile eşleşir |
| `BLURHRKODU` | [`MRP_EMIRLERI_DETAY`](#mrp_emirleri_detay) | BLKODU ile eşleşir * |
| `BLOPRKODU` | [`MRP_EMIRLERI_OPERASYON`](#mrp_emirleri_operasyon) | BLKODU ile eşleşir * |

## MRP_EMIRLERI_HURDA_SONUC

Üretim emrinde gerçekleşen hurda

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
| `BLURKODU` | bigint |  | Bağlı kaydın numarası (`MRP_EMIRLERI.BLKODU`) |
| `HURDA_STOGU` | smallint |  | Hurda stoğu seçeneği |
| `MIKTARI_YM` | double precision |  | Yarı mamul miktarı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLMASKODU` | [`MRP_EMIRLERI_HURDA`](#mrp_emirleri_hurda) | BLKODU ile eşleşir * |
| `BLSTKODU` | [`STOK`](01-stok-kart.md#stok) | BLKODU ile eşleşir |
| `BLURKODU` | [`MRP_EMIRLERI`](#mrp_emirleri) | BLKODU ile eşleşir * |

## MRP_EMIRLERI_KALITE

Üretim emrinin kalite kontrolleri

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
| `BLISDTKODU` | bigint |  | Bağlı kaydın numarası (`MRP_EMIRLERI_IS_EMRI_DETAY.BLKODU`) |
| `DUZENLEYEN` | varchar | 40 | Düzenleyen |
| `OLCULEN_MIKTAR` | double precision |  | Ölçülen miktar |
| `BLURKODU` | bigint |  | Bağlı kaydın numarası (`MRP_EMIRLERI.BLKODU`) |
| `MAX_RED_MIKTARI` | double precision |  | En fazla ret miktarı |
| `BLSTKKKODU` | bigint |  | Bağlı kaydın numarası (`STOK_MRP_KK.BLKODU`) |
| `BLRESIMKODU` | bigint |  | Resim kaydının numarası |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLISEMRIKODU` | [`MRP_EMIRLERI_IS_EMRI`](#mrp_emirleri_is_emri) | BLKODU ile eşleşir |
| `BLISDTKODU` | [`MRP_EMIRLERI_IS_EMRI_DETAY`](#mrp_emirleri_is_emri_detay) | BLKODU ile eşleşir * |
| `BLURKODU` | [`MRP_EMIRLERI`](#mrp_emirleri) | BLKODU ile eşleşir * |
| `BLSTKKKODU` | [`STOK_MRP_KK`](#stok_mrp_kk) | BLKODU ile eşleşir * |

## MRP_EMIRLERI_KALITE_SONUCLAR

Kalite kontrol sonuçları

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `BLMASKODU` | bigint |  | Bağlı olduğu üst kaydın numarası |
| `BLSTKODU` | bigint |  | Bağlı kaydın numarası (`STOK.BLKODU`) |
| `ONAY` | smallint |  | Onay |
| `ACIKLAMA` | varchar | 50 | Açıklama |
| `OLCUM_NO` | integer |  | Ölçüm numarası |
| `BLURKODU` | bigint |  | Bağlı kaydın numarası (`MRP_EMIRLERI.BLKODU`) |
| `OLCUM_DEGERI` | double precision |  | Ölçüm değeri |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLMASKODU` | [`MRP_EMIRLERI_KALITE`](#mrp_emirleri_kalite) | BLKODU ile eşleşir * |
| `BLSTKODU` | [`STOK`](01-stok-kart.md#stok) | BLKODU ile eşleşir |
| `BLURKODU` | [`MRP_EMIRLERI`](#mrp_emirleri) | BLKODU ile eşleşir * |

## MRP_EMIRLERI_VERSIYON

Üretim emri sürümleri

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
| `BLMASPARENTKODU` | bigint |  | Ana üst satırın numarası |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLMASKODU` | [`MRP_EMIRLERI`](#mrp_emirleri) | BLKODU ile eşleşir * |

## MRP_HAMMADDE_GIRIS

Üretime ham madde girişleri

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
| `KONTROL_EDEN_PERS` | varchar | 30 | Kontrol eden personel |
| `TED_BLCRKODU` | bigint |  | Bağlı kaydın numarası (`CARI.BLKODU`) |
| `MIKTAR_GELEN` | double precision |  | Gelen miktar |
| `MIKTAR_OLCUM` | double precision |  | Ölçülen miktar |
| `MIKTAR_MAXRED` | double precision |  | En fazla ret miktarı |
| `MIKTAR_ONAYLANMAYAN` | double precision |  | Onaylanmayan miktar |
| `MIKTAR_ONAYLANAN` | double precision |  | Onaylanan miktar |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLSTKODU` | [`STOK`](01-stok-kart.md#stok) | BLKODU ile eşleşir |
| `TED_BLCRKODU` | [`CARI`](04-cari.md#cari) | BLKODU ile eşleşir * |

## MRP_IS_MERKEZI

İş merkezleri

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `IM_KODU` | varchar | 30 | İş merkezi kodu |
| `IM_TANIMI` | varchar | 100 | İş merkezi tanımı |
| `YETKILI_PERSONELLER` | blob |  | Yetkili personel |

## MRP_MAKINE

Makineler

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
| `ELEKTRIK_TUKETIMI` | double precision |  | Elektrik tüketimi |
| `DOGALGAZ_TUKETIMI` | double precision |  | Doğal gaz tüketimi |
| `IM_BLKODU` | bigint |  | Bağlı kaydın numarası (`MRP_IS_MERKEZI.BLKODU`) |
| `MESAI_GRUBU` | varchar | 300 | Mesai grubu |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `IM_BLKODU` | [`MRP_IS_MERKEZI`](#mrp_is_merkezi) | BLKODU ile eşleşir * |

## MRP_MAKINE_PERSONEL

Makinede çalışan personel

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `BLMASKODU` | bigint |  | Bağlı olduğu üst kaydın numarası |
| `MAKINE_ADI` | varchar | 30 | Makine adı |
| `PERSONEL` | varchar | 45 | Personel |
| `VARSAYILAN` | smallint |  | Varsayılan mı? |
| `BLPERSKODU` | bigint |  | Personel kaydının numarası |
| `ORAN_ISYAPMA` | double precision |  | İş yapma oranı |
| `ORAN_OGRENME` | double precision |  | Öğrenme oranı |
| `ORAN_PERFORMANS` | double precision |  | Performans oranı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLMASKODU` | [`MRP_MAKINE`](#mrp_makine) | BLKODU ile eşleşir * |

## MRP_MAKINE_STOK

Makinede üretilen stoklar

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
| `STOKKODU` | varchar | 30 | Stok kodu |
| `BLOPERASYONKODU` | bigint |  | Bağlı kaydın numarası (`MRP_OPERASYON.BLKODU`) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLMASKODU` | [`MRP_MAKINE`](#mrp_makine) | BLKODU ile eşleşir * |
| `BLSTKODU` | [`STOK`](01-stok-kart.md#stok) | BLKODU ile eşleşir |
| `BLOPERASYONKODU` | [`MRP_OPERASYON`](#mrp_operasyon) | BLKODU ile eşleşir * |

## MRP_MAKINE_BAKIM_TANIM

Makine bakım tanımları

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `BLMASKODU` | bigint |  | Bağlı olduğu üst kaydın numarası |
| `TANIMI` | varchar | 30 | Tanım |
| `PERSONEL` | varchar | 30 | Personel |
| `ACIKLAMA` | varchar | 150 | Açıklama |
| `RESMI_TATIL` | varchar | 30 | Resmî tatil tanımı |
| `BAKIM_ARALIGI_GUN` | smallint |  | Bakım aralığı, gün |
| `BAKIM_ARALIGI_AY` | smallint |  | Bakım aralığı, ay |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLMASKODU` | [`MRP_MAKINE`](#mrp_makine) | BLKODU ile eşleşir * |

## MRP_MAKINE_BAKIM_HRK

Makine bakım kayıtları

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

Operasyon tanımları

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

Duruş nedeni tanımları

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `ACIKLAMA` | varchar | 100 | Açıklama |

## MRP_KAYIP_ZAMAN

Kayıp zaman kayıtları

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `BASLAMA_ZAMANI` | timestamp |  | Başlangıç zamanı |
| `BITIS_ZAMANI` | timestamp |  | Bitiş zamanı |
| `ACIKLAMA` | varchar | 100 | Açıklama |
| `ISLEM_TIPI` | smallint |  | İşlem tipi |
| `ETKILENEN_MAKINELER` | blob |  | Etkilenen makineler |

## MRP_MESAI_TAKVIMI

Çalışma takvimi

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `BASLAMA_TARIHI` | timestamp |  | Başlangıç tarihi |
| `GRUBU` | varchar | 30 | Ana grup |
| `BITIS_TARIHI` | timestamp |  | Bitiş tarihi |

## MRP_MOLA

Mola tanımları

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `BASLAMA_SAATI` | timestamp |  | Başlangıç saati |
| `BITIS_SAATI` | timestamp |  | Bitiş saati |
| `MOLA_TURU` | smallint |  | Mola türü |

## STOK_MRP_KK

Stokun üretim kalite kontrol tanımları

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `BLSTKODU` | bigint |  | Bağlı kaydın numarası (`STOK.BLKODU`) |
| `TANIM_ADI` | varchar | 40 | Tanım adı |
| `TOLERANS_1` | double precision |  | Tolerans 1 |
| `TOLERANS_2` | double precision |  | Tolerans 2 |
| `OLCUM_YONTEMI` | varchar | 40 | Ölçüm yöntemi |
| `OLCUM_TIPI` | smallint |  | Ölçüm tipi |
| `STANDART_DEGER` | double precision |  | Standart değer |
| `OPRS_BLKODU` | bigint |  | Bağlı kaydın numarası (`MRP_OPERASYON.BLKODU`) |
| `OPRS_TANIMI` | varchar | 50 | Operasyonun tanımı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLSTKODU` | [`STOK`](01-stok-kart.md#stok) | BLKODU ile eşleşir |
| `OPRS_BLKODU` | [`MRP_OPERASYON`](#mrp_operasyon) | BLKODU ile eşleşir * |

## URETIM_SERILOT

Üretimin seri ve lot numaraları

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
| `BLURKODU` | bigint |  | Bağlı kaydın numarası (`MRP_EMIRLERI.BLKODU`) |
| `BLHRKODU` | bigint |  | Bağlı hareket satırının numarası |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLSTKODU` | [`STOK`](01-stok-kart.md#stok) | BLKODU ile eşleşir |
| `BLURKODU` | [`MRP_EMIRLERI`](#mrp_emirleri) | BLKODU ile eşleşir * |

## MRP_EMIRLERI_MALIYET_TEMP

Üretim emri maliyetinin geçici hesap satırları

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `BLURKODU` | bigint |  | Bağlı kaydın numarası (`MRP_EMIRLERI.BLKODU`) |
| `BLURHRKODU` | bigint |  | Bağlı kaydın numarası (`MRP_EMIRLERI_DETAY.BLKODU`) |
| `USER_ID` | bigint |  | Kullanıcının numarası |
| `YARIMAMUL_MALIYETI` | double precision |  | Yarı mamul maliyeti |
| `ELEKTRIK_MALIYETI` | double precision |  | Elektrik maliyeti |
| `PERSONEL_MALIYETI` | double precision |  | Personel maliyeti |
| `DIGER_MALIYETLER` | double precision |  | Diğer maliyetler |
| `BLPARENTKODU` | double precision |  | Üst kaydın numarası |
| `FIRE_MALIYETI` | double precision |  | Fire maliyeti |
| `TOPLAM_MALIYET` | double precision |  | Toplam maliyet |
| `ORTALAMA_MALIYET` | double precision |  | Ortalama maliyet |
| `GERI_DONUSUM` | double precision |  | Geri dönüşüm |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLURKODU` | [`MRP_EMIRLERI`](#mrp_emirleri) | BLKODU ile eşleşir * |
| `BLURHRKODU` | [`MRP_EMIRLERI_DETAY`](#mrp_emirleri_detay) | BLKODU ile eşleşir * |
