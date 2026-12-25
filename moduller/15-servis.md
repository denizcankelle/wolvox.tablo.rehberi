# Teknik Servis Modülü

[← Ana sayfa](../README.md) · 16 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`SERVIS`](#servis) | Servis fişleri | 127 |
| [`SERVISHR`](#servishr) | Servis fişinin satırları | 83 |
| [`SERVIS_ISLEM`](#servis_islem) | Servis işlem tanımları | 5 |
| [`SERVIS_FIS_ISLEMLERI`](#servis_fis_islemleri) | Servis fişinde yapılan işlemler | 12 |
| [`SERVIS_FIS_PERSONEL`](#servis_fis_personel) | Servis fişinde çalışan personel | 6 |
| [`SERVIS_FISDURUMU`](#servis_fisdurumu) | Servis fişi durum tanımları | 10 |
| [`SERVIS_ARAC`](#servis_arac) | Servis araçları | 20 |
| [`SERVIS_URUN`](#servis_urun) | Servisteki ürünler | 3 |
| [`SERVIS_SOZLESME`](#servis_sozlesme) | Servis sözleşmeleri | 22 |
| [`SERVIS_SOZLESME_URUN`](#servis_sozlesme_urun) | Servis sözleşmesindeki ürünler | 3 |
| [`SERVIS_DISSRV`](#servis_dissrv) | Dış servise gönderimler | 19 |
| [`SERVIS_DISMODUL`](#servis_dismodul) | Servis fişinin dış modül bağlantıları | 7 |
| [`SERVIS_KDV`](#servis_kdv) | Servis fişinin KDV oranına göre toplamları | 5 |
| [`SERVIS_KUR`](#servis_kur) | Servis fişinde kullanılan kurlar | 5 |
| [`SERVIS_SERINO`](#servis_serino) | Servis satırının seri numaraları | 12 |
| [`TEKNIKDESTEK`](#teknikdestek) | Teknik destek kayıtları | 33 |

## SERVIS

Servis fişleri

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `SERVIS_DURUMU` | smallint |  | Servis durumu |
| `BLCRKODU` | bigint |  | Bağlı kaydın numarası (`CARI.BLKODU`) |
| `CARIKODU` | varchar | 30 | Cari kodu |
| `TICARI_UNVANI` | varchar | 250 | Ticari unvan |
| `ADI_SOYADI` | varchar | 101 | Ad ve soyad |
| `VERGI_NO` | varchar | 20 | Vergi numarası |
| `VERGI_DAIRESI` | varchar | 250 | Vergi dairesi |
| `TEL1` | varchar | 20 | Telefon 1 |
| `FAKS` | varchar | 20 | Faks |
| `ADRESI` | varchar | 250 | Adres |
| `ILI` | varchar | 25 | İl |
| `ILCESI` | varchar | 25 | İlçe |
| `OZEL_KODU` | varchar | 20 | Özel kod |
| `KUL_STOK_FIYATI` | smallint |  | Kullanılacak stok fiyatının numarası |
| `SERVIS_NO` | varchar | 30 | Servis fişi numarası |
| `GRUBU` | varchar | 35 | Ana grup |
| `KDV_DURUMU` | smallint |  | KDV durumu (dahil veya hariç) |
| `KDV_ORANI` | double precision |  | KDV oranı |
| `DOVIZ_KULLAN` | smallint |  | Döviz kullanılıyor mu? |
| `DOVIZ_BIRIMI` | varchar | 4 | Döviz birimi |
| `KPBDVZ` | smallint |  | Belge yerel parayla mı dövizle mi işlendi |
| `TOPLAM_ISCILIK_KPB` | double precision |  | İşçilik toplamı (yerel para) |
| `TOPLAM_ARA_KPB` | double precision |  | Ara toplam (yerel para) |
| `YUVARLAMA_KPB` | double precision |  | Yuvarlama (yerel para) |
| `TOPLAM_KDV_KPB` | double precision |  | Toplam KDV (yerel para) |
| `TOPLAM_GENEL_KPB` | double precision |  | Genel toplam (yerel para) |
| `TOPLAM_ISCILIK_DVZ` | double precision |  | İşçilik toplamı (döviz) |
| `TOPLAM_ARA_DVZ` | double precision |  | Ara toplam (döviz) |
| `YUVARLAMA_DVZ` | double precision |  | Yuvarlama (döviz) |
| `TOPLAM_KDV_DVZ` | double precision |  | Toplam KDV (döviz) |
| `TOPLAM_GENEL_DVZ` | double precision |  | Genel toplam (döviz) |
| `DEGISTIRME_TARIHI` | timestamp |  | Son değişiklik zamanı |
| `KAYDEDEN` | varchar | 20 | Kaydı açan kullanıcı |
| `DEGISTIREN` | varchar | 20 | Son değiştiren kullanıcı |
| `SILINDI` | smallint |  | Silindi mi? Raporda `SILINDI = 0` süzün |
| `GELIS_TARIHI` | timestamp |  | Geliş tarihi |
| `GELIS_PERSONEL` | varchar | 40 | Teslim alan personel |
| `GELIS_MUSTERI` | varchar | 40 | Getiren müşteri |
| `TESLIM_TARIHI` | timestamp |  | Teslim tarihi |
| `TESLIM_PERSONEL` | varchar | 40 | Teslim eden personel |
| `TESLIM_MUSTERI` | varchar | 40 | Teslim alan müşteri |
| `GECERLILIK_TARIHI` | timestamp |  | Geçerlilik tarihi |
| `MUHASEBELENDI` | smallint |  | Muhasebeleşti mi? |
| `MUHASEBE_FISNO` | varchar | 30 | Muhasebe fiş numarası |
| `MUSTERI_ARIZA` | blob |  | Müşterinin bildirdiği arıza |
| `PAZ_DURUMU` | smallint |  | Satış primi durumu |
| `PAZ_PERSONEL` | varchar | 40 | Satış elemanı |
| `PAZ_PERS_BLKODU` | bigint |  | Satış elemanının kayıt numarası |
| `PAZ_ISC_ORANI` | double precision |  | İşçilik prim oranı |
| `PAZ_URUN_ORANI` | double precision |  | Ürüne göre prim oranı |
| `URUN_ADI` | varchar | 250 | Ürün adı |
| `MARKASI` | varchar | 50 | Marka |
| `MODELI` | varchar | 50 | Model |
| `SERI_NO` | varchar | 100 | Seri numarası |
| `SUBE_KODU` | varchar | 30 | Şube kodu |
| `ISK_KUL_CARI` | smallint |  | Cari iskontosu uygulansın mı? |
| `ISK_ORAN_CARI` | double precision |  | Cari iskontosu oranı |
| `ISK_TUTAR_CARI` | double precision |  | Cari iskontosu tutarı |
| `ISK_KUL_1` | smallint |  | İskonto uygulansın mı? 1 |
| `ISK_ORAN_1` | double precision |  | İskonto oranı 1 |
| `ISK_TUTAR_1` | double precision |  | İskonto tutarı 1 |
| `ISK_KUL_2` | smallint |  | İskonto uygulansın mı? 2 |
| `ISK_ORAN_2` | double precision |  | İskonto oranı 2 |
| `ISK_TUTAR_2` | double precision |  | İskonto tutarı 2 |
| `ISK_KUL_3` | smallint |  | İskonto uygulansın mı? 3 |
| `ISK_ORAN_3` | double precision |  | İskonto oranı 3 |
| `ISK_TUTAR_3` | double precision |  | İskonto tutarı 3 |
| `ISK_KUL_STOK` | smallint |  | Stok iskontosu uygulansın mı? |
| `ISK_TUTAR_STOK` | double precision |  | Stok iskontosu tutarı |
| `ISK_KUL_OZEL` | smallint |  | Özel iskonto uygulansın mı? |
| `ISK_TUTAR_OZEL` | double precision |  | Özel iskonto tutarı |
| `ISK_KUL_ALT` | smallint |  | Alt iskonto uygulansın mı? |
| `ISK_ORAN_ALT` | double precision |  | Alt iskonto oranı |
| `ISK_TUTAR_ALT1` | double precision |  | Alt iskonto tutarı 1 |
| `ISK_TUTAR_ALT2` | double precision |  | Alt iskonto tutarı 2 |
| `TOPLAM_ISK_KPB` | double precision |  | Toplam iskonto (yerel para) |
| `TOPLAM_ARA2_KPB` | double precision |  | Ara toplam 2 (yerel para) |
| `TOPLAM_ISK_STOK` | double precision |  | Stok iskontoları toplamı |
| `TOPLAM_ISK_FAT` | double precision |  | Faturanın alt iskonto toplamı |
| `TOPLAM_ISK_YUZDESI` | double precision |  | Toplam iskonto yüzdesi |
| `TOPLAM_ISK_DVZ` | double precision |  | Toplam iskonto (döviz) |
| `TOPLAM_ARA2_DVZ` | double precision |  | Ara toplam 2 (döviz) |
| `CARIHRK_ISLE` | smallint |  | Cari hareketi oluşsun mu? (1 evet, 0 hayır) |
| `STOKHRK_ISLE` | smallint |  | Stok hareketi oluşsun mu? (1 evet, 0 hayır) |
| `DVZ_HSISLE_CARI` | smallint |  | Cari hesaba işlenecek tutar (döviz) |
| `DVZ_HSISLE_STOK` | smallint |  | Stok hesabına işlenecek tutar (döviz) |
| `ISK_TUTAR_CARI_DVZ` | double precision |  | Cari iskontosu tutarı (döviz) |
| `ISK_TUTAR_1_DVZ` | double precision |  | İskonto tutarı 1 (döviz) |
| `ISK_TUTAR_2_DVZ` | double precision |  | İskonto tutarı 2 (döviz) |
| `ISK_TUTAR_3_DVZ` | double precision |  | İskonto tutarı 3 (döviz) |
| `ISK_TUTAR_STOK_DVZ` | double precision |  | Stok iskontosu tutarı (döviz) |
| `ISK_TUTAR_OZEL_DVZ` | double precision |  | Özel iskonto tutarı (döviz) |
| `ISK_TUTAR_ALT1_DVZ` | double precision |  | Alt iskonto tutarı 1 (döviz) |
| `ISK_TUTAR_ALT2_DVZ` | double precision |  | Alt iskonto tutarı 2 (döviz) |
| `TOPLAM_ISK_STOK_DVZ` | double precision |  | Stok iskontoları toplamı (döviz) |
| `TOPLAM_ISK_FAT_DVZ` | double precision |  | Faturanın alt iskonto toplamı (döviz) |
| `ACIKLAMA` | varchar | 100 | Açıklama |
| `BAG_KODU` | varchar | 20 | Bağlantı kodu |
| `BLSERVISARACKODU` | bigint |  | Bağlı kaydın numarası (`SERVIS_ARAC.BLKODU`) |
| `YUVARLAMA_KULLAN` | smallint |  | Yuvarlama kullanılıyor mu? |
| `CEP_TEL` | varchar | 20 | Cep telefonu |
| `KAYIT_TARIHI` | timestamp |  | Kayıt zamanı |
| `GARANTI_DURUMU` | smallint |  | Garanti durumu |
| `BLFIRSATKODU` | bigint |  | Bağlı kaydın numarası (`FIRSAT.BLKODU`) |
| `BLKAMPANYAKODU` | bigint |  | Bağlı kaydın numarası (`KAMPANYA.BLKODU`) |
| `ADRES_TANIMI` | varchar | 30 | Adres tanımı |
| `MUSTERI_ARIZA_NOTU` | blob |  | Müşterinin bildirdiği arıza notu |
| `ACIKLAMA_2` | blob |  | Açıklama 2 |
| `TOPLAM_PARCA_KPB` | double precision |  | Parça toplamı, ana para birimi |
| `TOPLAM_PARCA_DVZ` | double precision |  | Parça toplamı, döviz |
| `MUHASEBE_FISTARIHI` | timestamp |  | Muhasebe fişinin tarihi |
| `EK_PARCALAR` | blob |  | Ek parçalar |
| `TOPLAM_YPLISLEM_KPB` | double precision |  | Yapılan işlemlerin toplamı, ana para birimi |
| `RANDEVU_DURUMU` | smallint |  | Randevu durumu |
| `DIS_BLCRKODU` | bigint |  | Bağlı kaydın numarası (`CARI.BLKODU`) |
| `DIS_CARIKODU` | varchar | 30 | Dış servisin cari kodu |
| `DIS_TICARI_UNVANI` | varchar | 250 | Dış servisin ticari unvanı |
| `DIS_ADI_SOYADI` | varchar | 40 | Dış servisteki kişinin adı soyadı |
| `DIS_GIDIS_TARIHI` | timestamp |  | Dış servise gidiş tarihi |
| `DIS_DONUS_TARIHI` | timestamp |  | Dış servisten dönüş tarihi |
| `DIS_ACIKLAMA` | varchar | 500 | Dış servis açıklaması |
| `BLSOZKODU` | bigint |  | Bağlı kaydın numarası (`SERVIS_SOZLESME.BLKODU`) |
| `TOPLAM_DISSRV_1_KPB` | double precision |  | 1. dış servis toplamı, ana para birimi |
| `TOPLAM_DISSRV_2_KPB` | double precision |  | 2. dış servis toplamı, ana para birimi |
| `TOPLAM_DISSRV_FARK_KPB` | double precision |  | Dış servis toplam farkı, ana para birimi |
| `OZELALANTANIM_2` | varchar | 30 | 2. özel alan * |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLCRKODU` | [`CARI`](04-cari.md#cari) | BLKODU ile eşleşir |
| `BLSERVISARACKODU` | [`SERVIS_ARAC`](#servis_arac) | BLKODU ile eşleşir |
| `BLFIRSATKODU` | [`FIRSAT`](05-crm.md#firsat) | BLKODU ile eşleşir |
| `BLKAMPANYAKODU` | [`KAMPANYA`](03-fiyat.md#kampanya) | BLKODU ile eşleşir |
| `DIS_BLCRKODU` | [`CARI`](04-cari.md#cari) | BLKODU ile eşleşir * |
| `BLSOZKODU` | [`SERVIS_SOZLESME`](#servis_sozlesme) | BLKODU ile eşleşir * |

## SERVISHR

Servis fişinin satırları

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `BLMASKODU` | bigint |  | Bağlı olduğu üst kaydın numarası |
| `BLSTKODU` | bigint |  | Bağlı kaydın numarası (`STOK.BLKODU`) |
| `STOKKODU` | varchar | 30 | Stok kodu |
| `STOK_ADI` | varchar | 250 | Stok adı |
| `BIRIMI` | varchar | 15 | Birim |
| `BIRIMI_2` | varchar | 15 | İkinci birim |
| `MIKTARI` | double precision |  | Miktar |
| `MIKTARI_2` | double precision |  | İkinci birimle miktar |
| `KPB_FIYATI` | double precision |  | Fiyat (yerel para) |
| `KPB_KDV_HARICFY` | double precision |  | KDV hariç fiyat (yerel para) |
| `KPB_ARA_TUTAR` | double precision |  | Ara tutar (yerel para) |
| `DVZ_FIYATI` | double precision |  | Fiyat (döviz) |
| `DVZ_KDV_HARICFY` | double precision |  | KDV hariç fiyat (döviz) |
| `DVZ_ARA_TUTAR` | double precision |  | Ara tutar (döviz) |
| `DOVIZ_BIRIMI` | varchar | 4 | Döviz birimi |
| `BIRIM_CARPANI` | double precision |  | Birim çevrim çarpanı |
| `KDV_ORANI` | double precision |  | KDV oranı |
| `KDV_TUTARI` | double precision |  | KDV tutarı |
| `KPB_TOPLAM_TUTAR` | double precision |  | Toplam tutar (yerel para) |
| `KPB_KDVLI_TUTAR` | double precision |  | KDV dahil tutar (yerel para) |
| `DVZ_TOPLAM_TUTAR` | double precision |  | Toplam tutar (döviz) |
| `DVZ_KDVLI_TUTAR` | double precision |  | KDV dahil tutar (döviz) |
| `DEPO_ADI` | varchar | 30 | Depo adı |
| `MUH_KODU_GENEL` | varchar | 30 | Muhasebe hesap kodu |
| `OZEL_KODU` | varchar | 20 | Özel kod |
| `EKBILGI_1` | varchar | 30 | Ek bilgi 1 |
| `EKBILGI_2` | varchar | 30 | Ek bilgi 2 |
| `EKBILGI_3` | varchar | 30 | Ek bilgi 3 |
| `EKBILGI_4` | varchar | 30 | Ek bilgi 4 |
| `PAZ_PERSONEL` | varchar | 40 | Satış elemanı |
| `PAZ_PERS_BLKODU` | bigint |  | Satış elemanının kayıt numarası |
| `PAZ_URUN_ORANI` | double precision |  | Ürüne göre prim oranı |
| `PAZ_ISC_ORANI` | double precision |  | İşçilik prim oranı |
| `BARKODU` | varchar | 100 | Barkod |
| `BLHZMKODU` | bigint |  | Bağlı kaydın numarası (`HIZMET.BLKODU`) |
| `BIRIMLER` | blob |  | Birim bilgileri |
| `KPBDVZ` | smallint |  | Belge yerel parayla mı dövizle mi işlendi |
| `ANA_STOKKODU` | varchar | 30 | Ana stokun kodu |
| `ISK_ORAN_CARI` | double precision |  | Cari iskontosu oranı |
| `ISK_TUTAR_CARI` | double precision |  | Cari iskontosu tutarı |
| `ISK_SNTUTAR_CARI` | double precision |  | Cari iskontosundan sonraki tutar |
| `ISK_ORAN_1` | double precision |  | İskonto oranı 1 |
| `ISK_TUTAR_1` | double precision |  | İskonto tutarı 1 |
| `ISK_SNTUTAR_1` | double precision |  | İskontodan sonraki tutar 1 |
| `ISK_ORAN_2` | double precision |  | İskonto oranı 2 |
| `ISK_TUTAR_2` | double precision |  | İskonto tutarı 2 |
| `ISK_SNTUTAR_2` | double precision |  | İskontodan sonraki tutar 2 |
| `ISK_ORAN_3` | double precision |  | İskonto oranı 3 |
| `ISK_TUTAR_3` | double precision |  | İskonto tutarı 3 |
| `ISK_SNTUTAR_3` | double precision |  | İskontodan sonraki tutar 3 |
| `ISK_ORAN_STOK` | double precision |  | Stok iskontosu oranı |
| `ISK_TUTAR_STOK` | double precision |  | Stok iskontosu tutarı |
| `ISK_SNTUTAR_STOK` | double precision |  | Stok iskontosundan sonraki tutar |
| `ISK_OZEL` | double precision |  | Özel iskonto |
| `ISK_SNTUTAR_OZEL` | double precision |  | Özel iskontodan sonraki tutar |
| `KPB_IND_FIYAT` | double precision |  | İndirimli fiyat (yerel para) |
| `KPB_IND_TUTAR` | double precision |  | İndirimli tutar (yerel para) |
| `DVZ_IND_FIYAT` | double precision |  | İndirimli fiyat (döviz) |
| `DVZ_IND_TUTAR` | double precision |  | İndirimli tutar (döviz) |
| `KDV_DURUMU` | smallint |  | KDV durumu (dahil veya hariç) |
| `SIRA_NO` | smallint |  | Sıra numarası |
| `ISK_TUTAR_CARI_DVZ` | double precision |  | Cari iskontosu tutarı (döviz) |
| `ISK_SNTUTAR_CARI_DVZ` | double precision |  | Cari iskontosundan sonraki tutar (döviz) |
| `ISK_TUTAR_1_DVZ` | double precision |  | İskonto tutarı 1 (döviz) |
| `ISK_SNTUTAR_1_DVZ` | double precision |  | İskontodan sonraki tutar 1 (döviz) |
| `ISK_TUTAR_2_DVZ` | double precision |  | İskonto tutarı 2 (döviz) |
| `ISK_SNTUTAR_2_DVZ` | double precision |  | İskontodan sonraki tutar 2 (döviz) |
| `ISK_TUTAR_3_DVZ` | double precision |  | İskonto tutarı 3 (döviz) |
| `ISK_SNTUTAR_3_DVZ` | double precision |  | İskontodan sonraki tutar 3 (döviz) |
| `ISK_TUTAR_STOK_DVZ` | double precision |  | Stok iskontosu tutarı (döviz) |
| `ISK_SNTUTAR_STOK_DVZ` | double precision |  | Stok iskontosundan sonraki tutar (döviz) |
| `ISK_OZEL_DVZ` | double precision |  | Özel iskonto (döviz) |
| `ISK_SNTUTAR_OZEL_DVZ` | double precision |  | Özel iskontodan sonraki tutar (döviz) |
| `DOVIZ_ALIS` | double precision |  | Belge anındaki alış kuru |
| `DOVIZ_SATIS` | double precision |  | Belge anındaki satış kuru |
| `KPB_FIYATI_2` | double precision |  | Fiyat 2 (yerel para) |
| `SERINO_KULLAN` | smallint |  | Seri numarası kullanılıyor mu? |
| `DVZ_FIYATI_2` | double precision |  | Fiyat 2 (döviz) |
| `STOK_ADI_YD` | varchar | 250 | Stok adının yabancı dildeki karşılığı |
| `VARYANT_KODU` | varchar | 50 | Varyant kodu |
| `VARYANT_ACIKLAMA` | varchar | 200 | Varyant açıklaması |
| `BLPAKETKODU` | bigint |  | Bağlı kaydın numarası (`STOK_PAKET.BLKODU`) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLMASKODU` | [`SERVIS`](#servis) | BLKODU ile eşleşir * |
| `BLSTKODU` | [`STOK`](01-stok-kart.md#stok) | BLKODU ile eşleşir |
| `BLHZMKODU` | [`HIZMET`](01-stok-kart.md#hizmet) | BLKODU ile eşleşir |
| `BLPAKETKODU` | [`STOK_PAKET`](01-stok-kart.md#stok_paket) | BLKODU ile eşleşir * |

## SERVIS_ISLEM

Servis işlem tanımları

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `ISLEM_KODU` | varchar | 20 | İşlem kodu |
| `ISLEM_TANIMI` | varchar | 150 | İşlem tanımı |
| `UCRETI` | double precision |  | Ücret |
| `BLHIZMETKODU` | integer |  | Bağlı kaydın numarası (`HIZMET.BLKODU`) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLHIZMETKODU` | [`HIZMET`](01-stok-kart.md#hizmet) | BLKODU ile eşleşir * |

## SERVIS_FIS_ISLEMLERI

Servis fişinde yapılan işlemler

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `BLMASKODU` | bigint |  | Bağlı olduğu üst kaydın numarası |
| `ISLEM_KODU` | varchar | 20 | İşlem kodu |
| `ISLEM_TANIMI` | varchar | 150 | İşlem tanımı |
| `DURUMU` | smallint |  | Durum |
| `ACIKLAMA` | varchar | 100 | Açıklama |
| `UCRETI` | double precision |  | Ücret |
| `BSL_TARIHI` | timestamp |  | Başlangıç tarihi |
| `BTS_TARIHI` | timestamp |  | Bitiş tarihi |
| `ISLEM_SAATI` | double precision |  | İşlem saati |
| `SAATI_UCRETI` | double precision |  | Saat ücreti |
| `BLHIZMETKODU` | integer |  | Bağlı kaydın numarası (`HIZMET.BLKODU`) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLMASKODU` | [`SERVIS`](#servis) | BLKODU ile eşleşir * |
| `BLHIZMETKODU` | [`HIZMET`](01-stok-kart.md#hizmet) | BLKODU ile eşleşir * |

## SERVIS_FIS_PERSONEL

Servis fişinde çalışan personel

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `BLMASKODU` | bigint |  | Bağlı olduğu üst kaydın numarası |
| `BLCRKODU` | bigint |  | Bağlı kaydın numarası (`CARI.BLKODU`) |
| `ADI_SOYADI` | varchar | 101 | Ad ve soyad |
| `MODUL` | varchar | 20 | Modül |
| `BLSRKODU` | bigint |  | Bağlı kaydın numarası (`SERVIS.BLKODU`) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLMASKODU` | [`SERVIS`](#servis) | BLKODU ile eşleşir * |
| `BLCRKODU` | [`CARI`](04-cari.md#cari) | BLKODU ile eşleşir |
| `BLSRKODU` | [`SERVIS`](#servis) | BLKODU ile eşleşir * |

## SERVIS_FISDURUMU

Servis fişi durum tanımları

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `TANIMI` | varchar | 25 | Tanım |
| `ACIKLAMA` | varchar | 100 | Açıklama |
| `VARSAYILAN` | smallint |  | Varsayılan mı? |
| `KODU` | smallint |  | Kod |
| `RENK` | integer |  | Renk |
| `SIRA_NO` | smallint |  | Sıra numarası |
| `YETKI_KULLANIM` | blob |  | Kullanım yetkisi |
| `ISYUKU` | smallint |  | İş yükü |
| `FIS_EDITONAY_KNT` | smallint |  | Fiş düzenlemede onay kontrolü |

## SERVIS_ARAC

Servis araçları

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `PLAKA` | varchar | 10 | Plaka |
| `ARAC_TANIMI` | varchar | 150 | Araç tanımı |
| `OZEL_KODU1` | varchar | 20 | Özel kod 1 |
| `OZEL_KODU2` | varchar | 20 | Özel kod 2 |
| `ACIKLAMA` | varchar | 300 | Açıklama |
| `KAYIT_TARIHI` | timestamp |  | Kayıt zamanı |
| `KAYDEDEN` | varchar | 20 | Kaydı açan kullanıcı |
| `DEGISTIREN` | varchar | 20 | Son değiştiren kullanıcı |
| `DEGISTIRME_TARIHI` | timestamp |  | Son değişiklik zamanı |
| `SUBE_KODU` | varchar | 30 | Şube kodu |
| `SOFOR_ADI` | varchar | 40 | Şoför adı |
| `KAPASITE_HACIM` | double precision |  | Kapasite hacmi |
| `SOFOR_TEL` | varchar | 20 | Şoför telefonu |
| `TC_KIMLIK_NO` | varchar | 11 | T.C. kimlik numarası |
| `VARSAYILAN` | smallint |  | Varsayılan mı? |
| `DORSE_PLAKA` | varchar | 10 | Dorse plakası |
| `OFFLINE_GUID` | varchar | 40 | Çevrimdışı eşitleme kimliği |
| `OFFLINE_DURUM` | smallint |  | Çevrimdışı eşitleme durumu |
| `KAPASITE_TONAJ` | double precision |  | Tonaj kapasitesi |

## SERVIS_URUN

Servisteki ürünler

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `ACIKLAMA` | varchar | 100 | Açıklama |
| `URUN_ADI` | varchar | 250 | Ürün adı |

## SERVIS_SOZLESME

Servis sözleşmeleri

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `BLCRKODU` | bigint |  | Bağlı kaydın numarası (`CARI.BLKODU`) |
| `KAYIT_TARIHI` | timestamp |  | Kayıt zamanı |
| `BASLAMA_TARIHI` | timestamp |  | Başlangıç tarihi |
| `BITIS_TARIHI` | timestamp |  | Bitiş tarihi |
| `SORUMLU_PERSONEL` | varchar | 50 | Sorumlu personel |
| `SOZLESME_NO` | varchar | 30 | Sözleşme numarası |
| `TUTAR` | double precision |  | Tutar |
| `PERIYODIK_ZAMAN` | smallint |  | Periyodik zaman |
| `DURUMU` | smallint |  | Durum |
| `ACIKLAMA` | varchar | 200 | Açıklama |
| `DEGISTIRME_TARIHI` | timestamp |  | Son değişiklik zamanı |
| `KAYDEDEN` | varchar | 20 | Kaydı açan kullanıcı |
| `DEGISTIREN` | varchar | 20 | Son değiştiren kullanıcı |
| `SUBE_KODU` | varchar | 30 | Şube kodu |
| `SILINDI` | smallint |  | Silindi mi? Raporda `SILINDI = 0` süzün |
| `OZEL_KODU` | varchar | 20 | Özel kod |
| `DOVIZ_BIRIMI` | varchar | 4 | Döviz birimi |
| `ISLEM_KODU` | varchar | 20 | İşlem kodu |
| `TEKNIK_PERSONEL` | varchar | 50 | Teknik personel |
| `PERIYODIK_RAKAM` | smallint |  | Periyot sayısı |
| `GELECEK_BAKIM_TARIHI` | timestamp |  | Gelecek bakım tarihi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLCRKODU` | [`CARI`](04-cari.md#cari) | BLKODU ile eşleşir |

## SERVIS_SOZLESME_URUN

Servis sözleşmesindeki ürünler

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `BLMASKODU` | bigint |  | Bağlı olduğu üst kaydın numarası |
| `BLCARISERVISKODU` | bigint |  | Bağlı kaydın numarası (`CARI_SERVIS.BLKODU`) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLMASKODU` | [`SERVIS_SOZLESME`](#servis_sozlesme) | BLKODU ile eşleşir * |
| `BLCARISERVISKODU` | [`CARI_SERVIS`](04-cari.md#cari_servis) | BLKODU ile eşleşir * |

## SERVIS_DISSRV

Dış servise gönderimler

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `BLMASKODU` | bigint |  | Bağlı olduğu üst kaydın numarası |
| `BLCRKODU` | bigint |  | Bağlı kaydın numarası (`CARI.BLKODU`) |
| `CARIKODU` | varchar | 30 | Cari kodu |
| `TICARI_UNVANI` | varchar | 250 | Ticari unvan |
| `ADI_SOYADI` | varchar | 101 | Ad ve soyad |
| `ACIKLAMA` | blob |  | Açıklama |
| `GIDIS_TARIHI` | timestamp |  | Gidiş tarihi |
| `GIDIS_EVRAKNO` | varchar | 30 | Gidiş evrak numarası |
| `DONUS_TARIHI` | timestamp |  | Dönüş tarihi |
| `DONUS_EVRAKNO` | varchar | 30 | Dönüş evrak numarası |
| `ISLEM_UCRETI_1` | double precision |  | İşlem ücreti 1 |
| `ISLEM_UCRETI_2` | double precision |  | İşlem ücreti 2 |
| `KAYDEDEN` | varchar | 20 | Kaydı açan kullanıcı |
| `DEGISTIREN` | varchar | 20 | Son değiştiren kullanıcı |
| `DEGISTIRME_TARIHI` | timestamp |  | Son değişiklik zamanı |
| `ISLEM_UCRETI_FARKI` | double precision |  | İşlem ücreti farkı |
| `OZEL_KODU_1` | varchar | 20 | Özel kod 1 |
| `OZEL_KODU_2` | varchar | 20 | Özel kod 2 |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLMASKODU` | [`SERVIS`](#servis) | BLKODU ile eşleşir * |
| `BLCRKODU` | [`CARI`](04-cari.md#cari) | BLKODU ile eşleşir |

## SERVIS_DISMODUL

Servis fişinin dış modül bağlantıları

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `MODUL` | varchar | 10 | Modül |
| `TARIHI` | timestamp |  | Tarih |
| `EVRAK_NO` | varchar | 30 | Evrak numarası |
| `MODUL_ADI` | varchar | 20 | Modül adı |
| `BLSRVKODU` | bigint |  | Bağlı kaydın numarası (`SERVIS.BLKODU`) |
| `BLDMKODU` | bigint |  | Dış modüldeki belgenin numarası, modül `MODUL` alanında yazar |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLSRVKODU` | [`SERVIS`](#servis) | BLKODU ile eşleşir * |

## SERVIS_KDV

Servis fişinin KDV oranına göre toplamları

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `BLMASKODU` | bigint |  | Bağlı olduğu üst kaydın numarası |
| `KDV_ORANI` | double precision |  | KDV oranı |
| `KDV_MATRAHI` | double precision |  | KDV matrahı |
| `KDV_TUTARI` | double precision |  | KDV tutarı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLMASKODU` | [`SERVIS`](#servis) | BLKODU ile eşleşir * |

## SERVIS_KUR

Servis fişinde kullanılan kurlar

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `BLMASKODU` | bigint |  | Bağlı olduğu üst kaydın numarası |
| `DOVIZ_BIRIMI` | varchar | 4 | Döviz birimi |
| `DOVIZ_ALIS` | double precision |  | Belge anındaki alış kuru |
| `DOVIZ_SATIS` | double precision |  | Belge anındaki satış kuru |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLMASKODU` | [`SERVIS`](#servis) | BLKODU ile eşleşir * |

## SERVIS_SERINO

Servis satırının seri numaraları

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `BLMASKODU` | bigint |  | Bağlı olduğu üst kaydın numarası |
| `BLSTKODU` | bigint |  | Bağlı kaydın numarası (`STOK.BLKODU`) |
| `TUTAR_TURU` | smallint |  | Hareketin yönü (1 giriş, 0 çıkış) |
| `SERINO` | varchar | 100 | Seri numarası |
| `ANA_SERINO` | varchar | 100 | Ana seri numarası |
| `TARIHI` | timestamp |  | Tarih |
| `OZEL_KODU` | varchar | 20 | Özel kod |
| `ACIKLAMA` | varchar | 60 | Açıklama |
| `GARANTI_TARIHI` | timestamp |  | Garanti tarihi |
| `MIKTARI` | double precision |  | Miktar |
| `BLSRKODU` | bigint |  | Bağlı kaydın numarası (`SERVIS.BLKODU`) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLMASKODU` | [`SERVIS`](#servis) | BLKODU ile eşleşir * |
| `BLSTKODU` | [`STOK`](01-stok-kart.md#stok) | BLKODU ile eşleşir |
| `BLSRKODU` | [`SERVIS`](#servis) | BLKODU ile eşleşir * |

## TEKNIKDESTEK

Teknik destek kayıtları

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `BLCRKODU` | bigint |  | Bağlı kaydın numarası (`CARI.BLKODU`) |
| `BLSTKODU` | bigint |  | Bağlı kaydın numarası (`STOK.BLKODU`) |
| `ADI` | varchar | 50 | Ad |
| `SOYADI` | varchar | 50 | Soyad |
| `TICARI_UNVANI` | varchar | 250 | Ticari unvan |
| `IL` | varchar | 25 | İl |
| `ILCE` | varchar | 25 | İlçe |
| `ULKE` | varchar | 25 | Ülke |
| `TEL1` | varchar | 20 | Telefon 1 |
| `TEL2` | varchar | 20 | Telefon 2 |
| `CEP_TEL` | varchar | 20 | Cep telefonu |
| `EV_TEL` | varchar | 20 | Ev telefonu |
| `EMAIL` | varchar | 60 | E-posta |
| `OZEL_KODU1` | varchar | 20 | Özel kod 1 |
| `OZEL_KODU2` | varchar | 20 | Özel kod 2 |
| `DURUMU` | smallint |  | Durum |
| `ONCELIK` | smallint |  | Öncelik |
| `KATEGORI` | smallint |  | Kategori |
| `TIPI` | smallint |  | Tip |
| `ACIKLAMA` | blob |  | Açıklama |
| `KAYITTARIHI` | timestamp |  | Kayıt zamanı |
| `SORUMLU` | varchar | 20 | Sorumlu |
| `KAYDEDEN` | varchar | 20 | Kaydı açan kullanıcı |
| `DEGISTIREN` | varchar | 20 | Son değiştiren kullanıcı |
| `DEGISTIRME_TARIHI` | timestamp |  | Son değişiklik zamanı |
| `KONU` | varchar | 100 | Konu |
| `KODU` | varchar | 30 | Kod |
| `ENTEGRASYON` | varchar | 30 | Hareketi oluşturan modülün bağlantı bilgisi |
| `ADRESI` | varchar | 250 | Adres |
| `BILDIRIMSEKLI` | smallint |  | Bildirim şekli |
| `BLCRSRKODU` | bigint |  | Bağlı kaydın numarası (`CARI_SERVIS.BLKODU`) |
| `DESTEK_SURESI` | smallint |  | Destek süresi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLCRKODU` | [`CARI`](04-cari.md#cari) | BLKODU ile eşleşir |
| `BLSTKODU` | [`STOK`](01-stok-kart.md#stok) | BLKODU ile eşleşir |
| `BLCRSRKODU` | [`CARI_SERVIS`](04-cari.md#cari_servis) | BLKODU ile eşleşir * |
