# Sipariş ve Teklif Modülü

[← Ana sayfa](../README.md) · 15 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`SIPARIS`](#siparis) | Sipariş başlıkları | 142 |
| [`SIPARISHR`](#siparishr) | Sipariş satırları | 109 |
| [`SIPARIS_TESLIM_DETAY`](#siparis_teslim_detay) | Siparişin fatura ve irsaliyeyle teslim bağlantıları | 11 |
| [`SIPARIS_DURUM_TANIM`](#siparis_durum_tanim) | Sipariş durum tanımları | 20 |
| [`SIPARIS_KDV`](#siparis_kdv) | Siparişin KDV oranına göre toplamları | 9 |
| [`SIPARIS_KUR`](#siparis_kur) | Siparişte kullanılan kurlar | 5 |
| [`SIPARIS_SERINO`](#siparis_serino) | Sipariş satırının seri numaraları | 14 |
| [`SIPARISHR_URETIM_DETAY`](#siparishr_uretim_detay) | Sipariş satırının üretim ayrıntıları | 6 |
| [`TEKLIF`](#teklif) | Teklif başlıkları | 125 |
| [`TEKLIFHR`](#teklifhr) | Teklif satırları | 105 |
| [`TEKLIF_BILGI`](#teklif_bilgi) | Teklifin ek bilgileri | 3 |
| [`TEKLIF_DURUM_TANIM`](#teklif_durum_tanim) | Teklif durum tanımları | 17 |
| [`TEKLIF_KDV`](#teklif_kdv) | Teklifin KDV oranına göre toplamları | 9 |
| [`TEKLIF_KUR`](#teklif_kur) | Teklifte kullanılan kurlar | 5 |
| [`TEKLIF_ODEME`](#teklif_odeme) | Teklifin ödeme planı | 7 |

## SIPARIS

Sipariş başlıkları

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `SIPARIS_TURU` | smallint |  | Sipariş türü (1 satış, 2 alış) |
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
| `SIPARIS_NO` | varchar | 30 | Sipariş numarası |
| `TARIHI` | timestamp |  | Tarih |
| `VADESI` | timestamp |  | Vade tarihi |
| `MUH_EVRAK_NO` | varchar | 30 | Muhasebe evrak numarası |
| `GRUBU` | varchar | 35 | Ana grup |
| `ACIKLAMA` | varchar | 100 | Açıklama |
| `KDV_DURUMU` | smallint |  | KDV durumu (dahil veya hariç) |
| `KDV_ORANI` | double precision |  | KDV oranı |
| `EKBILGI_1` | varchar | 50 | Ek bilgi 1 |
| `EKBILGI_2` | varchar | 50 | Ek bilgi 2 |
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
| `DOVIZ_KULLAN` | smallint |  | Döviz kullanılıyor mu? |
| `DOVIZ_BIRIMI` | varchar | 4 | Döviz birimi |
| `KPBDVZ` | smallint |  | Belge yerel parayla mı dövizle mi işlendi |
| `PAZ_DURUMU` | smallint |  | Satış primi durumu |
| `PAZ_PERSONEL` | varchar | 40 | Satış elemanı |
| `PAZ_PERS_BLKODU` | bigint |  | Satış elemanının kayıt numarası |
| `PAZ_URUN_TUTARI` | double precision |  | Ürüne göre prim tutarı |
| `PAZ_URUN_ORANI` | double precision |  | Ürüne göre prim oranı |
| `PAZ_ISC_ORANI` | double precision |  | İşçilik prim oranı |
| `PAZ_ISC_TUTARI` | double precision |  | İşçilik prim tutarı |
| `SEVK_ADRESI` | varchar | 250 | Sevk adresi |
| `SEVK_ILI` | varchar | 25 | Sevk ili |
| `SEVK_ILCESI` | varchar | 25 | Sevk ilçesi |
| `SEVK_TARIHI` | timestamp |  | Sevk tarihi |
| `TOPLAM_ALT_KPB` | double precision |  | Alt toplam (yerel para) |
| `TOPLAM_ISK_KPB` | double precision |  | Toplam iskonto (yerel para) |
| `TOPLAM_ARA_KPB` | double precision |  | Ara toplam (yerel para) |
| `YUVARLAMA_KPB` | double precision |  | Yuvarlama (yerel para) |
| `TOPLAM_KDV_KPB` | double precision |  | Toplam KDV (yerel para) |
| `TOPLAM_GENEL_KPB` | double precision |  | Genel toplam (yerel para) |
| `MIKTAR1_TOPLAM` | double precision |  | Miktar 1 toplamı |
| `MIKTAR2_TOPLAM` | double precision |  | İkinci birimle miktar toplamı |
| `TOPLAM_ALT_DVZ` | double precision |  | Alt toplam (döviz) |
| `TOPLAM_ISK_DVZ` | double precision |  | Toplam iskonto (döviz) |
| `TOPLAM_ARA_DVZ` | double precision |  | Ara toplam (döviz) |
| `YUVARLAMA_DVZ` | double precision |  | Yuvarlama (döviz) |
| `TOPLAM_KDV_DVZ` | double precision |  | Toplam KDV (döviz) |
| `TOPLAM_GENEL_DVZ` | double precision |  | Genel toplam (döviz) |
| `TOPLAM_ISK_STOK` | double precision |  | Stok iskontoları toplamı |
| `TOPLAM_ISK_FAT` | double precision |  | Faturanın alt iskonto toplamı |
| `TOPLAM_ISK_YUZDESI` | double precision |  | Toplam iskonto yüzdesi |
| `DEGISTIRME_TARIHI` | timestamp |  | Son değişiklik zamanı |
| `KAYDEDEN` | varchar | 20 | Kaydı açan kullanıcı |
| `DEGISTIREN` | varchar | 20 | Son değiştiren kullanıcı |
| `VADE_DURUMU` | smallint |  | Vade durumu |
| `ORTALAMA_VADE` | smallint |  | Ortalama vade |
| `SILINDI` | smallint |  | Silindi mi? Raporda `SILINDI = 0` süzün |
| `SIPARIS_DURUMU` | smallint |  | Sipariş durumu |
| `TESLIM_TARIHI` | timestamp |  | Teslim tarihi |
| `TEKLIF_NO` | varchar | 30 | Teklif numarası |
| `STOK_BLOKE` | smallint |  | Stok bloke edilsin mi? |
| `BLFIRSATKODU` | double precision |  | Bağlı kaydın numarası (`FIRSAT.BLKODU`) |
| `ACIKLAMA_2` | blob |  | Açıklama 2 |
| `SUBE_KODU` | varchar | 30 | Şube kodu |
| `ULKESI` | varchar | 25 | Ülke |
| `SEVK_ULKESI` | varchar | 25 | Sevk ülkesi |
| `ADRESI_FATURA` | varchar | 250 | Fatura adresi |
| `ILI_FATURA` | varchar | 25 | Fatura ili |
| `ILCESI_FATURA` | varchar | 25 | Fatura ilçesi |
| `ULKESI_FATURA` | varchar | 25 | Fatura ülkesi |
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
| `PAZ_URUN_TUTARI_DVZ` | double precision |  | Ürüne göre prim tutarı (döviz) |
| `PAZ_ISC_TUTARI_DVZ` | double precision |  | İşçilik prim tutarı (döviz) |
| `YAZDIRILDI` | smallint |  | Yazdırıldı mı? |
| `OFFLINE_DURUM` | smallint |  | Çevrimdışı eşitleme durumu |
| `BLSERVISARACKODU` | bigint |  | Bağlı kaydın numarası (`SERVIS_ARAC.BLKODU`) |
| `SOURCE_APP` | varchar | 20 | Kaydı oluşturan uygulama |
| `YUVARLAMA_KULLAN` | smallint |  | Yuvarlama kullanılıyor mu? |
| `CEP_TEL` | varchar | 20 | Cep telefonu |
| `KAYIT_TARIHI` | timestamp |  | Kayıt zamanı |
| `BLKAMPANYAKODU` | bigint |  | Bağlı kaydın numarası (`KAMPANYA.BLKODU`) |
| `KARGO_FIRMASI` | varchar | 20 | Kargo firması |
| `KARGO_NO` | varchar | 20 | Kargo numarası |
| `SEVK_TANIMI` | varchar | 30 | Sevk tanımı |
| `SEVK_YETKILISI` | varchar | 101 | Sevk yetkilisi |
| `SEVK_TEL` | varchar | 20 | Sevk telefonu |
| `EFATURA_ETICARET` | smallint |  | İnternet satışı mı? |
| `EFATURA_SITE_ADI` | varchar | 100 | Satışın yapıldığı internet sitesi |
| `EFATURA_TFIRMA_VKN` | varchar | 11 | Taşıyıcı firmanın vergi numarası |
| `EFATURA_TFIRMA_ADI` | varchar | 250 | Taşıyıcı firmanın adı |
| `OFFLINE_GUID` | varchar | 40 | Çevrimdışı eşitleme kimliği |
| `EFATURA_ODEME_TURU` | varchar | 4 | İnternet satışının ödeme türü |
| `EFATURA_ODEME_TURU_DIGER` | varchar | 50 | Diğer ödeme türü açıklaması |
| `EFATURA_ARACI_FIRMA` | varchar | 75 | Ödemeye aracı firma |
| `BLITHALATKODU` | bigint |  | Bağlı kaydın numarası (`ITHALAT.BLKODU`) |
| `KARGO_TARIHI` | timestamp |  | Kargo tarihi |
| `BELGE_ONAY_DURUMU` | smallint |  | Belge onay durumu |
| `BELGE_ONAY_KULLANICI` | varchar | 200 | Belgeyi onaylayan kullanıcı |
| `E_MAIL` | varchar | 60 | E-posta |
| `TEVKIFAT_TUTARI_DVZ` | double precision |  | Tevkifat tutarı (döviz) |
| `TEVKIFAT_TUTARI_KPB` | double precision |  | Tevkifat tutarı (yerel para) |
| `TEVKIFAT_LIMIT_KULLAN` | smallint |  | Tevkifat alt sınırı uygulansın mı? |
| `HESAPLANAN_KDV_KPB` | double precision |  | Hesaplanan KDV (yerel para) |
| `HESAPLANAN_KDV_DVZ` | double precision |  | Hesaplanan KDV (döviz) |
| `MUH_EVRAK_TARIHI` | timestamp |  | Muhasebe evrak tarihi |
| `ONODEMELI_SATIS` | smallint |  | Ön ödemeli satış seçeneği |
| `SEVK_BLKODU` | bigint |  | Sevk bilgisinin bağlı olduğu kaydın numarası |
| `VIRMAN_BLCRKODU` | bigint |  | Bağlı kaydın numarası (`CARI.BLKODU`) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLCRKODU` | [`CARI`](04-cari.md#cari) | BLKODU ile eşleşir |
| `BLFIRSATKODU` | [`FIRSAT`](05-crm.md#firsat) | BLKODU ile eşleşir |
| `BLSERVISARACKODU` | [`SERVIS_ARAC`](15-servis.md#servis_arac) | BLKODU ile eşleşir |
| `BLKAMPANYAKODU` | [`KAMPANYA`](03-fiyat.md#kampanya) | BLKODU ile eşleşir |
| `BLITHALATKODU` | [`ITHALAT`](14-ithalat.md#ithalat) | BLKODU ile eşleşir |
| `VIRMAN_BLCRKODU` | [`CARI`](04-cari.md#cari) | BLKODU ile eşleşir * |

## SIPARISHR

Sipariş satırları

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
| `KPB_IND_FIYAT` | double precision |  | İndirimli fiyat (yerel para) |
| `KPB_ARA_TUTAR` | double precision |  | Ara tutar (yerel para) |
| `KPB_IND_TUTAR` | double precision |  | İndirimli tutar (yerel para) |
| `DVZ_FIYATI` | double precision |  | Fiyat (döviz) |
| `DVZ_KDV_HARICFY` | double precision |  | KDV hariç fiyat (döviz) |
| `DVZ_IND_FIYAT` | double precision |  | İndirimli fiyat (döviz) |
| `DVZ_ARA_TUTAR` | double precision |  | Ara tutar (döviz) |
| `DVZ_IND_TUTAR` | double precision |  | İndirimli tutar (döviz) |
| `DOVIZ_BIRIMI` | varchar | 4 | Döviz birimi |
| `BIRIM_CARPANI` | double precision |  | Birim çevrim çarpanı |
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
| `ISK_OZEL` | double precision |  | Özel iskonto |
| `ISK_SNTUTAR_OZEL` | double precision |  | Özel iskontodan sonraki tutar |
| `ISK_ARATUTAR` | double precision |  | İskontolu ara tutar |
| `KDV_ORANI` | double precision |  | KDV oranı |
| `KDV_TUTARI` | double precision |  | KDV tutarı |
| `KPB_TOPLAM_TUTAR` | double precision |  | Toplam tutar (yerel para) |
| `KPB_KDVLI_TUTAR` | double precision |  | KDV dahil tutar (yerel para) |
| `DVZ_TOPLAM_TUTAR` | double precision |  | Toplam tutar (döviz) |
| `DVZ_KDVLI_TUTAR` | double precision |  | KDV dahil tutar (döviz) |
| `MUH_KODU_GENEL` | varchar | 30 | Muhasebe hesap kodu |
| `OZEL_KODU` | varchar | 20 | Özel kod |
| `EKBILGI_1` | varchar | 30 | Ek bilgi 1 |
| `EKBILGI_2` | varchar | 30 | Ek bilgi 2 |
| `EKBILGI_3` | varchar | 30 | Ek bilgi 3 |
| `EKBILGI_4` | varchar | 30 | Ek bilgi 4 |
| `ISK_SNTUTAR_STOK` | double precision |  | Stok iskontosundan sonraki tutar |
| `PAZ_PERSONEL` | varchar | 40 | Satış elemanı |
| `PAZ_PERS_BLKODU` | bigint |  | Satış elemanının kayıt numarası |
| `PAZ_URUN_TUTARI` | double precision |  | Ürüne göre prim tutarı |
| `PAZ_URUN_ORANI` | double precision |  | Ürüne göre prim oranı |
| `PAZ_ISC_ORANI` | double precision |  | İşçilik prim oranı |
| `PAZ_ISC_TUTARI` | double precision |  | İşçilik prim tutarı |
| `BARKODU` | varchar | 100 | Barkod |
| `VADE_GUNU` | smallint |  | Vade günü |
| `BLHZMKODU` | bigint |  | Bağlı kaydın numarası (`HIZMET.BLKODU`) |
| `BIRIMLER` | blob |  | Birim bilgileri |
| `KPBDVZ` | smallint |  | Belge yerel parayla mı dövizle mi işlendi |
| `ANA_STOKKODU` | varchar | 30 | Ana stokun kodu |
| `ISK_TUTAR_CARI_DVZ` | double precision |  | Cari iskontosu tutarı (döviz) |
| `ISK_SNTUTAR_CARI_DVZ` | double precision |  | Cari iskontosundan sonraki tutar (döviz) |
| `ISK_TUTAR_1_DVZ` | double precision |  | İskonto tutarı 1 (döviz) |
| `ISK_SNTUTAR_1_DVZ` | double precision |  | İskontodan sonraki tutar 1 (döviz) |
| `ISK_TUTAR_2_DVZ` | double precision |  | İskonto tutarı 2 (döviz) |
| `ISK_SNTUTAR_2_DVZ` | double precision |  | İskontodan sonraki tutar 2 (döviz) |
| `ISK_TUTAR_3_DVZ` | double precision |  | İskonto tutarı 3 (döviz) |
| `ISK_SNTUTAR_3_DVZ` | double precision |  | İskontodan sonraki tutar 3 (döviz) |
| `ISK_TUTAR_STOK_DVZ` | double precision |  | Stok iskontosu tutarı (döviz) |
| `ISK_OZEL_DVZ` | double precision |  | Özel iskonto (döviz) |
| `ISK_SNTUTAR_OZEL_DVZ` | double precision |  | Özel iskontodan sonraki tutar (döviz) |
| `ISK_SNTUTAR_STOK_DVZ` | double precision |  | Stok iskontosundan sonraki tutar (döviz) |
| `DEPO_ADI` | varchar | 30 | Depo adı |
| `MIKTARI_TESLIM` | double precision |  | Teslim edilen miktar |
| `MIKTARI_IPTAL` | double precision |  | İptal edilen miktar |
| `MIKTARI_KALAN` | double precision |  | Kalan miktar |
| `ASORTI_HRK` | smallint |  | Asorti hareketi mi? |
| `ASORTI_MIKTARI` | double precision |  | Asorti miktarı |
| `KDV_DURUMU` | smallint |  | KDV durumu (dahil veya hariç) |
| `SIRA_NO` | smallint |  | Sıra numarası |
| `BLMRPEMIRKODU` | bigint |  | Bağlı kaydın numarası (`MRP_EMIRLERI.BLKODU`) |
| `PAZ_ISC_TUTARI_DVZ` | double precision |  | İşçilik prim tutarı (döviz) |
| `PAZ_URUN_TUTARI_DVZ` | double precision |  | Ürüne göre prim tutarı (döviz) |
| `DOVIZ_ALIS` | double precision |  | Belge anındaki alış kuru |
| `DOVIZ_SATIS` | double precision |  | Belge anındaki satış kuru |
| `KPB_FIYATI_2` | double precision |  | Fiyat 2 (yerel para) |
| `SERINO_KULLAN` | smallint |  | Seri numarası kullanılıyor mu? |
| `STOK_ADI_YD` | varchar | 250 | Stok adının yabancı dildeki karşılığı |
| `EK_DETAY_TUTARI` | double precision |  | Ek ayrıntı tutarı |
| `EK_DETAY_HESABI` | varchar | 4 | Ek ayrıntı hesabı |
| `DVZ_FIYATI_2` | double precision |  | Fiyat 2 (döviz) |
| `OFFLINE_GUID` | varchar | 40 | Çevrimdışı eşitleme kimliği |
| `STOK_BLOKE` | smallint |  | Stok bloke edilsin mi? |
| `BLITHALATKODU` | bigint |  | Bağlı kaydın numarası (`ITHALAT.BLKODU`) |
| `GENEL_BLOB` | blob |  | Ek veriler (ikili) |
| `TEVKIFAT_ORANI_1` | smallint |  | Tevkifat oranının payı |
| `TEVKIFAT_ORANI_2` | smallint |  | Tevkifat oranının paydası |
| `TEVKIFAT_KODU` | varchar | 4 | Tevkifat kodu |
| `VARYANT_KODU` | varchar | 50 | Varyant kodu |
| `VARYANT_ACIKLAMA` | varchar | 200 | Varyant açıklaması |
| `PAZ_URUN_BF` | double precision |  | Pazarlamacının ürün birim fiyatı |
| `BLEKOZELLIK_KODU` | bigint |  | Ek özellik kaydının numarası |
| `BLBURTKODU` | bigint |  | Bağlı kaydın numarası (`BASIT_URETIM.BLKODU`) |
| `DEPOZITO_BLSTKODU` | bigint |  | Bağlı kaydın numarası (`STOK.BLKODU`) |
| `DEPOZITO_BLMASTERKODU` | bigint |  | Depozitonun ait olduğu ana satırın numarası |
| `BLPAKETKODU` | bigint |  | Bağlı kaydın numarası (`STOK_PAKET.BLKODU`) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLMASKODU` | [`SIPARIS`](#siparis) | BLKODU ile eşleşir |
| `BLSTKODU` | [`STOK`](01-stok-kart.md#stok) | BLKODU ile eşleşir |
| `BLHZMKODU` | [`HIZMET`](01-stok-kart.md#hizmet) | BLKODU ile eşleşir |
| `BLMRPEMIRKODU` | [`MRP_EMIRLERI`](12-uretim.md#mrp_emirleri) | BLKODU ile eşleşir |
| `BLITHALATKODU` | [`ITHALAT`](14-ithalat.md#ithalat) | BLKODU ile eşleşir |
| `DEPOZITO_BLSTKODU` | [`STOK`](01-stok-kart.md#stok) | BLKODU ile eşleşir * |
| `BLPAKETKODU` | [`STOK_PAKET`](01-stok-kart.md#stok_paket) | BLKODU ile eşleşir * |
| `BLBURTKODU` | [`BASIT_URETIM`](12-uretim.md#basit_uretim) | BLKODU ile eşleşir * |

## SIPARIS_TESLIM_DETAY

Siparişin fatura ve irsaliyeyle teslim bağlantıları

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `MODUL` | varchar | 10 | Modül |
| `BLMASKODU` | bigint |  | Bağlı olduğu üst kaydın numarası |
| `SIPHRBLKODU` | bigint |  | Sipariş satırının numarası |
| `BLSPKODU` | bigint |  | Bağlı kaydın numarası (`SIPARIS.BLKODU`) |
| `MIKTARI` | double precision |  | Miktar |
| `AKTIF` | smallint |  | Aktif mi? (1 aktif, 0 pasif) |
| `BLSTKODU` | bigint |  | Bağlı kaydın numarası (`STOK.BLKODU`) |
| `EK_MODUL` | varchar | 10 | Ek modül |
| `OFFLINE_GUID` | varchar | 40 | Çevrimdışı eşitleme kimliği |
| `BLHRKODU` | bigint |  | Bağlı hareket satırının numarası |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLMASKODU` | [`SIPARIS`](#siparis) | BLKODU ile eşleşir * |
| `BLSPKODU` | [`SIPARIS`](#siparis) | BLKODU ile eşleşir |
| `BLSTKODU` | [`STOK`](01-stok-kart.md#stok) | BLKODU ile eşleşir |

## SIPARIS_DURUM_TANIM

Sipariş durum tanımları

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `KODU` | smallint |  | Kod |
| `TANIMI` | varchar | 30 | Tanım |
| `VARSAYILAN` | smallint |  | Varsayılan mı? |
| `RENK_KODU` | integer |  | Renk kodu |
| `ACIKLAMA` | varchar | 100 | Açıklama |
| `SIRALAMA` | smallint |  | Sıralama |
| `BLOKE` | smallint |  | Bloke mi? |
| `TERMIN` | smallint |  | Termin |
| `ONAY_TARIHI_KONTROL` | smallint |  | Onay tarihi kontrolü |
| `YETKI_KULLANIM_ALINAN` | blob |  | Alınan belgede kullanma yetkisi |
| `YETKI_KULLANIM_VERILEN` | blob |  | Verilen belgede kullanma yetkisi |
| `NOTIFY_ALINAN` | smallint |  | Alınan belgede bildirim seçeneği |
| `NOTIFY_VERILEN` | smallint |  | Verilen belgede bildirim seçeneği |
| `YETKI_NOTIFY_ALINAN` | blob |  | Alınan belgede bildirim gidecekler |
| `YETKI_NOTIFY_VERILEN` | blob |  | Verilen belgede bildirim gidecekler |
| `TESLIM_RAPORU_ALINAN` | smallint |  | Alınan siparişte teslim raporu seçeneği |
| `TESLIM_RAPORU_VERILEN` | smallint |  | Verilen siparişte teslim raporu seçeneği |
| `MUHASEBE_ALINAN` | smallint |  | Alınan belgede muhasebe seçeneği |
| `MUHASEBE_VERILEN` | smallint |  | Verilen belgede muhasebe seçeneği |

## SIPARIS_KDV

Siparişin KDV oranına göre toplamları

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `BLMASKODU` | bigint |  | Bağlı olduğu üst kaydın numarası |
| `KDV_ORANI` | double precision |  | KDV oranı |
| `KDV_MATRAHI` | double precision |  | KDV matrahı |
| `KDV_TUTARI` | double precision |  | KDV tutarı |
| `SON_KDV` | double precision |  | Son KDV |
| `TEVKIFAT_TUTARI` | double precision |  | Tevkifat tutarı |
| `TEVKIFAT_ORANI_1` | smallint |  | Tevkifat oranının payı |
| `TEVKIFAT_ORANI_2` | smallint |  | Tevkifat oranının paydası |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLMASKODU` | [`SIPARIS`](#siparis) | BLKODU ile eşleşir * |

## SIPARIS_KUR

Siparişte kullanılan kurlar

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
| `BLMASKODU` | [`SIPARIS`](#siparis) | BLKODU ile eşleşir * |

## SIPARIS_SERINO

Sipariş satırının seri numaraları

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
| `BLSPKODU` | bigint |  | Bağlı kaydın numarası (`SIPARIS.BLKODU`) |
| `MIKTARI` | double precision |  | Miktar |
| `SON_KULLANMA_TARIHI` | timestamp |  | Son kullanma tarihi |
| `URETIM_TARIHI` | timestamp |  | Üretim tarihi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLMASKODU` | [`SIPARIS`](#siparis) | BLKODU ile eşleşir * |
| `BLSTKODU` | [`STOK`](01-stok-kart.md#stok) | BLKODU ile eşleşir |
| `BLSPKODU` | [`SIPARIS`](#siparis) | BLKODU ile eşleşir |

## SIPARISHR_URETIM_DETAY

Sipariş satırının üretim ayrıntıları

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `BLSPKODU` | bigint |  | Bağlı kaydın numarası (`SIPARIS.BLKODU`) |
| `BLSHKODU` | bigint |  | Bağlı kaydın numarası (`STOKHR.BLKODU`) |
| `URETIM_MODUL` | varchar | 30 | Üretim modülü |
| `MIKTARI` | double precision |  | Miktar |
| `BLURTKODU` | bigint |  | Üretim kaydının numarası |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLSPKODU` | [`SIPARIS`](#siparis) | BLKODU ile eşleşir |
| `BLSHKODU` | [`STOKHR`](02-stok-hareket.md#stokhr) | BLKODU ile eşleşir |

## TEKLIF

Teklif başlıkları

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `TEKLIF_TURU` | smallint |  | Teklif türü |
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
| `TEKLIF_NO` | varchar | 30 | Teklif numarası |
| `TARIHI` | timestamp |  | Tarih |
| `GRUBU` | varchar | 35 | Ana grup |
| `ACIKLAMA` | varchar | 100 | Açıklama |
| `KDV_DURUMU` | smallint |  | KDV durumu (dahil veya hariç) |
| `KDV_ORANI` | double precision |  | KDV oranı |
| `EKBILGI_1` | varchar | 50 | Ek bilgi 1 |
| `EKBILGI_2` | varchar | 50 | Ek bilgi 2 |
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
| `DOVIZ_KULLAN` | smallint |  | Döviz kullanılıyor mu? |
| `DOVIZ_BIRIMI` | varchar | 4 | Döviz birimi |
| `PAZ_DURUMU` | smallint |  | Satış primi durumu |
| `PAZ_PERSONEL` | varchar | 40 | Satış elemanı |
| `PAZ_PERS_BLKODU` | double precision |  | Satış elemanının kayıt numarası |
| `PAZ_URUN_TUTARI` | double precision |  | Ürüne göre prim tutarı |
| `PAZ_URUN_ORANI` | double precision |  | Ürüne göre prim oranı |
| `PAZ_ISC_ORANI` | double precision |  | İşçilik prim oranı |
| `PAZ_ISC_TUTARI` | double precision |  | İşçilik prim tutarı |
| `TOPLAM_ALT_KPB` | double precision |  | Alt toplam (yerel para) |
| `TOPLAM_ISK_KPB` | double precision |  | Toplam iskonto (yerel para) |
| `TOPLAM_ARA_KPB` | double precision |  | Ara toplam (yerel para) |
| `YUVARLAMA_KPB` | double precision |  | Yuvarlama (yerel para) |
| `TOPLAM_KDV_KPB` | double precision |  | Toplam KDV (yerel para) |
| `TOPLAM_GENEL_KPB` | double precision |  | Genel toplam (yerel para) |
| `MIKTAR1_TOPLAM` | double precision |  | Miktar 1 toplamı |
| `MIKTAR2_TOPLAM` | double precision |  | İkinci birimle miktar toplamı |
| `TOPLAM_ALT_DVZ` | double precision |  | Alt toplam (döviz) |
| `TOPLAM_ISK_DVZ` | double precision |  | Toplam iskonto (döviz) |
| `TOPLAM_ARA_DVZ` | double precision |  | Ara toplam (döviz) |
| `YUVARLAMA_DVZ` | double precision |  | Yuvarlama (döviz) |
| `TOPLAM_KDV_DVZ` | double precision |  | Toplam KDV (döviz) |
| `TOPLAM_GENEL_DVZ` | double precision |  | Genel toplam (döviz) |
| `TOPLAM_ISK_STOK` | double precision |  | Stok iskontoları toplamı |
| `TOPLAM_ISK_FAT` | double precision |  | Faturanın alt iskonto toplamı |
| `TOPLAM_ISK_YUZDESI` | double precision |  | Toplam iskonto yüzdesi |
| `DEGISTIRME_TARIHI` | timestamp |  | Son değişiklik zamanı |
| `KAYDEDEN` | varchar | 20 | Kaydı açan kullanıcı |
| `DEGISTIREN` | varchar | 20 | Son değiştiren kullanıcı |
| `SILINDI` | smallint |  | Silindi mi? Raporda `SILINDI = 0` süzün |
| `TEKLIF_DURUMU` | smallint |  | Teklif durumu |
| `TEKLIF_SURESI` | smallint |  | Teklif süresi |
| `GECERLILIK_TARIHI` | timestamp |  | Geçerlilik tarihi |
| `ONAY_TARIHI` | timestamp |  | Onay tarihi |
| `KPBDVZ` | smallint |  | Belge yerel parayla mı dövizle mi işlendi |
| `MUH_EVRAK_NO` | varchar | 30 | Muhasebe evrak numarası |
| `SEVK_ADRESI` | varchar | 250 | Sevk adresi |
| `SEVK_ILI` | varchar | 25 | Sevk ili |
| `SEVK_ILCESI` | varchar | 25 | Sevk ilçesi |
| `STOK_BLOKE` | smallint |  | Stok bloke edilsin mi? |
| `BLFIRSATKODU` | double precision |  | Bağlı kaydın numarası (`FIRSAT.BLKODU`) |
| `ACIKLAMA_2` | blob |  | Açıklama 2 |
| `SUBE_KODU` | varchar | 30 | Şube kodu |
| `ULKESI` | varchar | 25 | Ülke |
| `SEVK_ULKESI` | varchar | 25 | Sevk ülkesi |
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
| `PAZ_URUN_TUTARI_DVZ` | double precision |  | Ürüne göre prim tutarı (döviz) |
| `PAZ_ISC_TUTARI_DVZ` | double precision |  | İşçilik prim tutarı (döviz) |
| `OFFLINE_DURUM` | smallint |  | Çevrimdışı eşitleme durumu |
| `YUVARLAMA_KULLAN` | smallint |  | Yuvarlama kullanılıyor mu? |
| `CEP_TEL` | varchar | 20 | Cep telefonu |
| `KAYIT_TARIHI` | timestamp |  | Kayıt zamanı |
| `VADE_GUNU` | integer |  | Vade günü |
| `OFFLINE_GUID` | varchar | 40 | Çevrimdışı eşitleme kimliği |
| `SEVK_TANIMI` | varchar | 30 | Sevk tanımı |
| `SEVK_YETKILISI` | varchar | 101 | Sevk yetkilisi |
| `SEVK_TEL` | varchar | 20 | Sevk telefonu |
| `BELGE_ONAY_DURUMU` | smallint |  | Belge onay durumu |
| `BELGE_ONAY_KULLANICI` | varchar | 200 | Belgeyi onaylayan kullanıcı |
| `TEVKIFAT_TUTARI_DVZ` | double precision |  | Tevkifat tutarı (döviz) |
| `TEVKIFAT_TUTARI_KPB` | double precision |  | Tevkifat tutarı (yerel para) |
| `TEVKIFAT_LIMIT_KULLAN` | smallint |  | Tevkifat alt sınırı uygulansın mı? |
| `HESAPLANAN_KDV_KPB` | double precision |  | Hesaplanan KDV (yerel para) |
| `HESAPLANAN_KDV_DVZ` | double precision |  | Hesaplanan KDV (döviz) |
| `MUH_EVRAK_TARIHI` | timestamp |  | Muhasebe evrak tarihi |
| `TEKLIF_BILGISI` | blob |  | Teklif bilgisi |
| `E_ID` | varchar | 32 | Elektronik teklif kimliği |
| `E_CEVAP_TARIHI` | timestamp |  | Elektronik cevabın tarihi |
| `E_CEVAP_HAZIRLAYAN` | varchar | 40 | Elektronik cevabı hazırlayan |
| `SEVK_BLKODU` | bigint |  | Sevk bilgisinin bağlı olduğu kaydın numarası |
| `OZELALANTANIM_4` | varchar | 40 | 4. özel alan * |
| `OZELALANTANIM_6` | varchar | 40 | 6. özel alan * |
| `OZELALANTANIM_8` | varchar | 40 | 8. özel alan * |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLCRKODU` | [`CARI`](04-cari.md#cari) | BLKODU ile eşleşir |
| `BLFIRSATKODU` | [`FIRSAT`](05-crm.md#firsat) | BLKODU ile eşleşir |

## TEKLIFHR

Teklif satırları

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `BLTKKODU` | bigint |  | Bağlı kaydın numarası (`TEKLIF.BLKODU`) |
| `BLSTKODU` | bigint |  | Bağlı kaydın numarası (`STOK.BLKODU`) |
| `STOKKODU` | varchar | 30 | Stok kodu |
| `STOK_ADI` | varchar | 250 | Stok adı |
| `BIRIMI` | varchar | 15 | Birim |
| `BIRIMI_2` | varchar | 15 | İkinci birim |
| `MIKTARI` | double precision |  | Miktar |
| `MIKTARI_2` | double precision |  | İkinci birimle miktar |
| `KPB_FIYATI` | double precision |  | Fiyat (yerel para) |
| `KPB_KDV_HARICFY` | double precision |  | KDV hariç fiyat (yerel para) |
| `KPB_IND_FIYAT` | double precision |  | İndirimli fiyat (yerel para) |
| `KPB_ARA_TUTAR` | double precision |  | Ara tutar (yerel para) |
| `KPB_IND_TUTAR` | double precision |  | İndirimli tutar (yerel para) |
| `DVZ_FIYATI` | double precision |  | Fiyat (döviz) |
| `DVZ_KDV_HARICFY` | double precision |  | KDV hariç fiyat (döviz) |
| `DVZ_IND_FIYAT` | double precision |  | İndirimli fiyat (döviz) |
| `DVZ_ARA_TUTAR` | double precision |  | Ara tutar (döviz) |
| `DVZ_IND_TUTAR` | double precision |  | İndirimli tutar (döviz) |
| `DOVIZ_BIRIMI` | varchar | 4 | Döviz birimi |
| `BIRIM_CARPANI` | double precision |  | Birim çevrim çarpanı |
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
| `ISK_OZEL` | double precision |  | Özel iskonto |
| `ISK_SNTUTAR_OZEL` | double precision |  | Özel iskontodan sonraki tutar |
| `ISK_ARATUTAR` | double precision |  | İskontolu ara tutar |
| `KDV_ORANI` | double precision |  | KDV oranı |
| `KDV_TUTARI` | double precision |  | KDV tutarı |
| `KPB_TOPLAM_TUTAR` | double precision |  | Toplam tutar (yerel para) |
| `KPB_KDVLI_TUTAR` | double precision |  | KDV dahil tutar (yerel para) |
| `DVZ_TOPLAM_TUTAR` | double precision |  | Toplam tutar (döviz) |
| `DVZ_KDVLI_TUTAR` | double precision |  | KDV dahil tutar (döviz) |
| `OZEL_KODU` | varchar | 20 | Özel kod |
| `EKBILGI_1` | varchar | 30 | Ek bilgi 1 |
| `EKBILGI_2` | varchar | 30 | Ek bilgi 2 |
| `EKBILGI_3` | varchar | 30 | Ek bilgi 3 |
| `EKBILGI_4` | varchar | 30 | Ek bilgi 4 |
| `ISK_SNTUTAR_STOK` | double precision |  | Stok iskontosundan sonraki tutar |
| `PAZ_PERSONEL` | varchar | 40 | Satış elemanı |
| `PAZ_PERS_BLKODU` | bigint |  | Satış elemanının kayıt numarası |
| `PAZ_URUN_TUTARI` | double precision |  | Ürüne göre prim tutarı |
| `PAZ_URUN_ORANI` | double precision |  | Ürüne göre prim oranı |
| `PAZ_ISC_ORANI` | double precision |  | İşçilik prim oranı |
| `PAZ_ISC_TUTARI` | double precision |  | İşçilik prim tutarı |
| `BARKODU` | varchar | 100 | Barkod |
| `BLHZMKODU` | bigint |  | Bağlı kaydın numarası (`HIZMET.BLKODU`) |
| `MUH_KODU_GENEL` | varchar | 30 | Muhasebe hesap kodu |
| `BIRIMLER` | blob |  | Birim bilgileri |
| `KPBDVZ` | smallint |  | Belge yerel parayla mı dövizle mi işlendi |
| `ANA_STOKKODU` | varchar | 30 | Ana stokun kodu |
| `ISK_TUTAR_CARI_DVZ` | double precision |  | Cari iskontosu tutarı (döviz) |
| `ISK_SNTUTAR_CARI_DVZ` | double precision |  | Cari iskontosundan sonraki tutar (döviz) |
| `ISK_TUTAR_1_DVZ` | double precision |  | İskonto tutarı 1 (döviz) |
| `ISK_SNTUTAR_1_DVZ` | double precision |  | İskontodan sonraki tutar 1 (döviz) |
| `ISK_TUTAR_2_DVZ` | double precision |  | İskonto tutarı 2 (döviz) |
| `ISK_SNTUTAR_2_DVZ` | double precision |  | İskontodan sonraki tutar 2 (döviz) |
| `ISK_TUTAR_3_DVZ` | double precision |  | İskonto tutarı 3 (döviz) |
| `ISK_SNTUTAR_3_DVZ` | double precision |  | İskontodan sonraki tutar 3 (döviz) |
| `ISK_TUTAR_STOK_DVZ` | double precision |  | Stok iskontosu tutarı (döviz) |
| `ISK_OZEL_DVZ` | double precision |  | Özel iskonto (döviz) |
| `ISK_SNTUTAR_OZEL_DVZ` | double precision |  | Özel iskontodan sonraki tutar (döviz) |
| `ISK_SNTUTAR_STOK_DVZ` | double precision |  | Stok iskontosundan sonraki tutar (döviz) |
| `DEPO_ADI` | varchar | 30 | Depo adı |
| `ASORTI_HRK` | smallint |  | Asorti hareketi mi? |
| `ASORTI_MIKTARI` | double precision |  | Asorti miktarı |
| `KDV_DURUMU` | smallint |  | KDV durumu (dahil veya hariç) |
| `SIRA_NO` | smallint |  | Sıra numarası |
| `PAZ_ISC_TUTARI_DVZ` | double precision |  | İşçilik prim tutarı (döviz) |
| `PAZ_URUN_TUTARI_DVZ` | double precision |  | Ürüne göre prim tutarı (döviz) |
| `DOVIZ_ALIS` | double precision |  | Belge anındaki alış kuru |
| `DOVIZ_SATIS` | double precision |  | Belge anındaki satış kuru |
| `KPB_FIYATI_2` | double precision |  | Fiyat 2 (yerel para) |
| `STOK_ADI_YD` | varchar | 250 | Stok adının yabancı dildeki karşılığı |
| `EK_DETAY_TUTARI` | double precision |  | Ek ayrıntı tutarı |
| `EK_DETAY_HESABI` | varchar | 4 | Ek ayrıntı hesabı |
| `DVZ_FIYATI_2` | double precision |  | Fiyat 2 (döviz) |
| `GENEL_BLOB` | blob |  | Ek veriler (ikili) |
| `TEVKIFAT_ORANI_1` | smallint |  | Tevkifat oranının payı |
| `TEVKIFAT_ORANI_2` | smallint |  | Tevkifat oranının paydası |
| `TEVKIFAT_KODU` | varchar | 4 | Tevkifat kodu |
| `VARYANT_KODU` | varchar | 50 | Varyant kodu |
| `VARYANT_ACIKLAMA` | varchar | 200 | Varyant açıklaması |
| `PAZ_URUN_BF` | double precision |  | Pazarlamacının ürün birim fiyatı |
| `BLEKOZELLIK_KODU` | bigint |  | Ek özellik kaydının numarası |
| `ETK_TESLIM_SURESI` | integer |  | Teslim süresi |
| `ETK_VADE_GUNU` | integer |  | Vade günü |
| `ETK_BLSPKODU` | bigint |  | Bağlı kaydın numarası (`SIPARIS.BLKODU`) |
| `DEPOZITO_BLSTKODU` | bigint |  | Bağlı kaydın numarası (`STOK.BLKODU`) |
| `DEPOZITO_BLMASTERKODU` | bigint |  | Depozitonun ait olduğu ana satırın numarası |
| `BLPAKETKODU` | bigint |  | Bağlı kaydın numarası (`STOK_PAKET.BLKODU`) |
| `OZELALANTANIM_13` | integer |  | 13. özel alan * |
| `OZELALANTANIM_14` | integer |  | 14. özel alan * |
| `OZELALANTANIM_15` | integer |  | 15. özel alan * |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLTKKODU` | [`TEKLIF`](#teklif) | BLKODU ile eşleşir |
| `BLSTKODU` | [`STOK`](01-stok-kart.md#stok) | BLKODU ile eşleşir |
| `BLHZMKODU` | [`HIZMET`](01-stok-kart.md#hizmet) | BLKODU ile eşleşir |
| `ETK_BLSPKODU` | [`SIPARIS`](#siparis) | BLKODU ile eşleşir * |
| `DEPOZITO_BLSTKODU` | [`STOK`](01-stok-kart.md#stok) | BLKODU ile eşleşir * |
| `BLPAKETKODU` | [`STOK_PAKET`](01-stok-kart.md#stok_paket) | BLKODU ile eşleşir * |

## TEKLIF_BILGI

Teklifin ek bilgileri

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | double precision |  | Kaydın numarası (birincil anahtar) |
| `BLTKKODU` | double precision |  | Bağlı kaydın numarası (`TEKLIF.BLKODU`) |
| `BILGI` | varchar | 100 | Bilgi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLTKKODU` | [`TEKLIF`](#teklif) | BLKODU ile eşleşir |

## TEKLIF_DURUM_TANIM

Teklif durum tanımları

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `KODU` | smallint |  | Kod |
| `TANIMI` | varchar | 30 | Tanım |
| `VARSAYILAN` | smallint |  | Varsayılan mı? |
| `RENK_KODU` | integer |  | Renk kodu |
| `ACIKLAMA` | varchar | 100 | Açıklama |
| `SIRALAMA` | smallint |  | Sıralama |
| `BLOKE` | smallint |  | Bloke mi? |
| `ONAY_TARIHI_KONTROL` | smallint |  | Onay tarihi kontrolü |
| `YETKI_KULLANIM_ALINAN` | blob |  | Alınan belgede kullanma yetkisi |
| `YETKI_KULLANIM_VERILEN` | blob |  | Verilen belgede kullanma yetkisi |
| `NOTIFY_ALINAN` | smallint |  | Alınan belgede bildirim seçeneği |
| `NOTIFY_VERILEN` | smallint |  | Verilen belgede bildirim seçeneği |
| `YETKI_NOTIFY_ALINAN` | blob |  | Alınan belgede bildirim gidecekler |
| `YETKI_NOTIFY_VERILEN` | blob |  | Verilen belgede bildirim gidecekler |
| `MUHASEBE_ALINAN` | smallint |  | Alınan belgede muhasebe seçeneği |
| `MUHASEBE_VERILEN` | smallint |  | Verilen belgede muhasebe seçeneği |

## TEKLIF_KDV

Teklifin KDV oranına göre toplamları

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | double precision |  | Kaydın numarası (birincil anahtar) |
| `BLTKKODU` | double precision |  | Bağlı kaydın numarası (`TEKLIF.BLKODU`) |
| `KDV_ORANI` | double precision |  | KDV oranı |
| `KDV_MATRAHI` | double precision |  | KDV matrahı |
| `KDV_TUTARI` | double precision |  | KDV tutarı |
| `SON_KDV` | double precision |  | Son KDV |
| `TEVKIFAT_TUTARI` | double precision |  | Tevkifat tutarı |
| `TEVKIFAT_ORANI_1` | smallint |  | Tevkifat oranının payı |
| `TEVKIFAT_ORANI_2` | smallint |  | Tevkifat oranının paydası |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLTKKODU` | [`TEKLIF`](#teklif) | BLKODU ile eşleşir |

## TEKLIF_KUR

Teklifte kullanılan kurlar

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | double precision |  | Kaydın numarası (birincil anahtar) |
| `BLTKKODU` | double precision |  | Bağlı kaydın numarası (`TEKLIF.BLKODU`) |
| `DOVIZ_BIRIMI` | varchar | 4 | Döviz birimi |
| `DOVIZ_ALIS` | double precision |  | Belge anındaki alış kuru |
| `DOVIZ_SATIS` | double precision |  | Belge anındaki satış kuru |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLTKKODU` | [`TEKLIF`](#teklif) | BLKODU ile eşleşir |

## TEKLIF_ODEME

Teklifin ödeme planı

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | double precision |  | Kaydın numarası (birincil anahtar) |
| `BLTKKODU` | double precision |  | Bağlı kaydın numarası (`TEKLIF.BLKODU`) |
| `VADESI` | timestamp |  | Vade tarihi |
| `TURU` | varchar | 15 | Tür |
| `KPB_FIYATI` | double precision |  | Fiyat (yerel para) |
| `DVZ_FIYATI` | double precision |  | Fiyat (döviz) |
| `DOVIZ_BIRIMI` | varchar | 4 | Döviz birimi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLTKKODU` | [`TEKLIF`](#teklif) | BLKODU ile eşleşir |
