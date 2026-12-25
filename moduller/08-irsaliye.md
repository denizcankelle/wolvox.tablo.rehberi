# İrsaliye ve Sevkiyat Modülü

[← Ana sayfa](../README.md) · 10 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`IRSALIYE`](#irsaliye) | İrsaliye başlıkları | 177 |
| [`IRSALIYEHR`](#irsaliyehr) | İrsaliye satırları | 105 |
| [`IRSALIYE_KDV`](#irsaliye_kdv) | İrsaliyenin KDV oranına göre toplamları | 10 |
| [`IRSALIYE_KUR`](#irsaliye_kur) | İrsaliyede kullanılan kurlar | 6 |
| [`IRSALIYE_SERINO`](#irsaliye_serino) | İrsaliye satırının seri numaraları | 16 |
| [`IRSALIYE_DISMODUL`](#irsaliye_dismodul) | İrsaliyenin dış modül bağlantıları | 7 |
| [`SEVKIYAT`](#sevkiyat) | Sevkiyat kayıtları | 20 |
| [`SEVKIYAT_DETAY`](#sevkiyat_detay) | Sevkiyatın satırları | 18 |
| [`SEVKIYAT_SAYIM`](#sevkiyat_sayim) | Sevkiyat sayım kayıtları | 14 |
| [`CEKI_LISTESI`](#ceki_listesi) | Çeki listesi (koli ve ağırlık) | 18 |

## IRSALIYE

İrsaliye başlıkları

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `IRSALIYE_DURUMU` | smallint |  | İrsaliye durumu |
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
| `KUL_STOK_FIYATI` | smallint |  | Kullanılacak stok fiyatı |
| `IRSALIYE_NO` | varchar | 30 | İrsaliye numarası |
| `TARIHI` | timestamp |  | Tarih |
| `VADESI` | timestamp |  | Vade tarihi |
| `FATURA_TARIHI` | timestamp |  | Fatura tarihi |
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
| `CARIHRK_ISLE` | smallint |  | Cari hareketi oluşsun mu? (1 evet, 0 hayır) |
| `STOKHRK_ISLE` | smallint |  | Stok hareketi oluşsun mu? (1 evet, 0 hayır) |
| `DOVIZ_KULLAN` | smallint |  | Döviz kullanılıyor mu? |
| `DOVIZ_BIRIMI` | varchar | 4 | Döviz birimi |
| `KPBDVZ_CARI` | smallint |  | Cari hareket yerel parayla mı dövizle mi işlensin |
| `DVZ_HSISLE_STOK` | smallint |  | Stok hesabına işlenecek tutar (döviz) |
| `DVZ_HSISLE_CARI` | smallint |  | Cari hesaba işlenecek tutar (döviz) |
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
| `IRSALIYE_KESILDI` | smallint |  | İrsaliye kesildi mi? |
| `TOPLAM_ISK_STOK` | double precision |  | Stok iskontoları toplamı |
| `TOPLAM_ISK_FAT` | double precision |  | Faturanın alt iskonto toplamı |
| `TOPLAM_ISK_YUZDESI` | double precision |  | Toplam iskonto yüzdesi |
| `DEGISTIRME_TARIHI` | timestamp |  | Son değişiklik zamanı |
| `KAYDEDEN` | varchar | 20 | Kaydı açan kullanıcı |
| `DEGISTIREN` | varchar | 20 | Son değiştiren kullanıcı |
| `VADE_DURUMU` | smallint |  | Vade durumu |
| `ORTALAMA_VADE` | smallint |  | Ortalama vade |
| `FATURALANDI` | smallint |  | Faturalandı mı? |
| `IPTAL` | smallint |  | İptal edildi mi? |
| `SILINDI` | smallint |  | Silindi mi? Raporda `SILINDI = 0` süzün |
| `FATURA_NO` | varchar | 30 | Fatura numarası |
| `BLFIRSATKODU` | bigint |  | Bağlı kaydın numarası (`FIRSAT.BLKODU`) |
| `ACIKLAMA_2` | blob |  | Açıklama 2 |
| `SUBE_KODU` | varchar | 30 | Şube kodu |
| `ULKESI` | varchar | 25 | Ülke |
| `SEVK_ULKESI` | varchar | 25 | Sevk ülkesi |
| `TRS_KAYNAK_SUBE` | varchar | 30 | Transferin çıkış şubesi |
| `TRS_KAYNAK_DEPO` | varchar | 30 | Transferin çıkış deposu |
| `TRS_HEDEF_SUBE` | varchar | 30 | Transferin giriş şubesi |
| `TRS_HEDEF_DEPO` | varchar | 30 | Transferin giriş deposu |
| `TRS_HEDEF_DURUMU` | smallint |  | Transferin karşı depodaki durumu |
| `TRS_HEDEF_TARIHI` | timestamp |  | Transferin karşı depoya giriş tarihi |
| `GM_ENTEGRASYON` | smallint |  | Genel muhasebeye aktarım bilgisi |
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
| `SOURCE_APP` | varchar | 20 | Kaydı oluşturan uygulama |
| `YUVARLAMA_KULLAN` | smallint |  | Yuvarlama kullanılıyor mu? |
| `CEP_TEL` | varchar | 20 | Cep telefonu |
| `KAYIT_TARIHI` | timestamp |  | Kayıt zamanı |
| `KARGO_FIRMASI` | varchar | 20 | Kargo firması |
| `KARGO_NO` | varchar | 20 | Kargo numarası |
| `SEVK_TANIMI` | varchar | 30 | Sevk tanımı |
| `SEVK_YETKILISI` | varchar | 101 | Sevk yetkilisi |
| `SEVK_TEL` | varchar | 20 | Sevk telefonu |
| `FATURALANACAK` | smallint |  | Faturalanacak mı? |
| `EFATURA_ETICARET` | smallint |  | İnternet satışı mı? |
| `EFATURA_SITE_ADI` | varchar | 100 | Satışın yapıldığı internet sitesi |
| `EFATURA_TFIRMA_VKN` | varchar | 11 | Taşıyıcı firmanın vergi numarası |
| `EFATURA_TFIRMA_ADI` | varchar | 250 | Taşıyıcı firmanın adı |
| `OFFLINE_GUID` | varchar | 40 | Çevrimdışı eşitleme kimliği |
| `IRSALIYE_SERI` | varchar | 10 | İrsaliye seri numarası |
| `KARGO_TARIHI` | timestamp |  | Kargo tarihi |
| `IRSALIYE_TIPI` | smallint |  | İrsaliye tipi |
| `EK_MALIYET_KPB` | double precision |  | Ek maliyet (yerel para) |
| `EK_MALIYET_DVZ` | double precision |  | Ek maliyet (döviz) |
| `EIRSALIYE_DURUM` | smallint |  | e-İrsaliye gönderim durumu |
| `EIRSALIYE_GIB_DURUM` | smallint |  | e-İrsaliye GİB yanıt kodu |
| `EIRSALIYE_IRSALIYENO` | varchar | 16 | e-İrsaliye numarası |
| `EIRSALIYE_GOND_TARIHI` | timestamp |  | e-İrsaliye gönderim tarihi |
| `EIRSALIYE_GUID` | varchar | 60 | e-İrsaliye benzersiz kimliği |
| `EIRSALIYE_KULLAN` | smallint |  | e-İrsaliye kullanılıyor mu? |
| `EIRSALIYE_SENARYO` | smallint |  | e-İrsaliye senaryosu |
| `EIRSALIYE_TIPI` | varchar | 15 | e-İrsaliye tipi |
| `EIRSALIYE_POSTA_KUTUSU` | varchar | 100 | e-İrsaliye posta kutusu etiketi |
| `EIRSALIYE_ACIKLAMA` | varchar | 100 | e-İrsaliye açıklaması |
| `EFATURA_ODEME_TURU` | varchar | 4 | İnternet satışının ödeme türü |
| `EFATURA_ODEME_TURU_DIGER` | varchar | 50 | Diğer ödeme türü açıklaması |
| `EFATURA_ARACI_FIRMA` | varchar | 75 | Ödemeye aracı firma |
| `E_MAIL` | varchar | 60 | E-posta |
| `KARGO_TICARI_UNVANI` | varchar | 250 | Kargo firmasının unvanı |
| `KARGO_VERGI_NO` | varchar | 20 | Kargo firmasının vergi numarası |
| `SOFOR_ADI_SOYADI` | varchar | 101 | Şoförün adı ve soyadı |
| `SOFOR_TC_KIMLIK_NO` | varchar | 11 | Şoförün T.C. kimlik numarası |
| `SOFOR_ARAC_PLAKA` | varchar | 10 | Araç plakası |
| `DORSE_PLAKA` | varchar | 10 | Dorse plakası |
| `SEVK_POSTA_KODU` | varchar | 10 | Sevk posta kodu |
| `OTO_GONDERIM_HATA` | varchar | 500 | Otomatik gönderim hatası |
| `TEVKIFAT_TUTARI_DVZ` | double precision |  | Tevkifat tutarı (döviz) |
| `TEVKIFAT_TUTARI_KPB` | double precision |  | Tevkifat tutarı (yerel para) |
| `TEVKIFAT_LIMIT_KULLAN` | smallint |  | Tevkifat alt sınırı uygulansın mı? |
| `HESAPLANAN_KDV_KPB` | double precision |  | Hesaplanan KDV (yerel para) |
| `HESAPLANAN_KDV_DVZ` | double precision |  | Hesaplanan KDV (döviz) |
| `ENTEGRATOR` | smallint |  | e-Belge entegratörü |
| `TRS_KAYNAK_PERSONEL` | varchar | 40 | Transferi veren personel |
| `TRS_HEDEF_PERSONEL` | varchar | 40 | Transferi alan personel |
| `SEVK_BLKODU` | bigint |  | Bağlı kaydın numarası, hedef tablosu kesin değil |
| `IRSALIYE_NO_ERP` | varchar | 30 | Programdaki irsaliye numarası |
| `EIRSALIYE_MAPCODE` | varchar | 30 | e-İrsaliye eşleme kodu |
| `EIRSALIYE_SABLONKODU` | varchar | 20 | e-İrsaliye şablon kodu |
| `EIRSALIYE_TFIRMA_VKN` | varchar | 11 | Taşıyıcı firmanın vergi numarası |
| `EIRSALIYE_TFIRMA_TICARI_UNVANI` | varchar | 250 | Taşıyıcı firmanın ticari unvanı |
| `EIRSALIYE_MAILGOND` | smallint |  | e-İrsaliyeyi e-posta ile gönderme durumu |
| `VIRMAN_BLCRKODU` | bigint |  | Bağlı kaydın numarası (`CARI.BLKODU`) |
| `BLSAYACKODU` | bigint |  | Bağlı kaydın numarası (`FATURAFISSAYAC.BLKODU`) |
| `OZELALANTANIM_10` | varchar | 200 | 10. özel alan * |
| `OTO_EIRSALIYE_GONDERIMI` | smallint |  | e-İrsaliyeyi otomatik gönderme seçeneği |
| `EIRSALIYE_IDIS_SEVKIYATNO` | varchar | 10 | e-İrsaliyede İDİS sevkiyat numarası |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLCRKODU` | [`CARI`](04-cari.md#cari) | BLKODU ile eşleşir |
| `BLFIRSATKODU` | [`FIRSAT`](05-crm.md#firsat) | BLKODU ile eşleşir |
| `VIRMAN_BLCRKODU` | [`CARI`](04-cari.md#cari) | BLKODU ile eşleşir * |
| `BLSAYACKODU` | [`FATURAFISSAYAC`](06-fatura.md#faturafissayac) | BLKODU ile eşleşir * |

## IRSALIYEHR

İrsaliye satırları

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `BLIRKODU` | bigint |  | Bağlı kaydın numarası (`IRSALIYE.BLKODU`) |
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
| `DEPO_ADI` | varchar | 30 | Depo adı |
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
| `SIPTESLIM2` | smallint |  | Siparişten teslim bağlantısı |
| `ASORTI_HRK` | smallint |  | Asorti hareketi mi? |
| `ASORTI_MIKTARI` | double precision |  | Asorti miktarı |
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
| `PAZ_ISC_TUTARI_DVZ` | double precision |  | İşçilik prim tutarı (döviz) |
| `PAZ_URUN_TUTARI_DVZ` | double precision |  | Ürüne göre prim tutarı (döviz) |
| `EVRAK_NO` | varchar | 30 | Evrak numarası |
| `DOVIZ_ALIS` | double precision |  | Belge anındaki alış kuru |
| `DOVIZ_SATIS` | double precision |  | Belge anındaki satış kuru |
| `KPB_FIYATI_2` | double precision |  | Fiyat 2 (yerel para) |
| `SERINO_KULLAN` | smallint |  | Seri numarası kullanılıyor mu? |
| `DVZ_FIYATI_2` | double precision |  | Fiyat 2 (döviz) |
| `OFFLINE_GUID` | varchar | 40 | Çevrimdışı eşitleme kimliği |
| `STOK_ADI_YD` | varchar | 250 | Stok adının yabancı dildeki karşılığı |
| `GENEL_BLOB` | blob |  | Ek veriler (ikili) |
| `EK_MALIYET_KPB` | double precision |  | Ek maliyet (yerel para) |
| `EK_MALIYET_DVZ` | double precision |  | Ek maliyet (döviz) |
| `TEVKIFAT_ORANI_1` | smallint |  | Tevkifat oranının payı |
| `TEVKIFAT_ORANI_2` | smallint |  | Tevkifat oranının paydası |
| `TEVKIFAT_KODU` | varchar | 4 | Tevkifat kodu |
| `VARYANT_KODU` | varchar | 50 | Varyant kodu |
| `VARYANT_ACIKLAMA` | varchar | 200 | Varyant açıklaması |
| `PAZ_URUN_BF` | double precision |  | Pazarlamacının ürün birim fiyatı |
| `DEPOZITO_BLSTKODU` | bigint |  | Bağlı kaydın numarası (`STOK.BLKODU`) |
| `DEPOZITO_BLMASTERKODU` | bigint |  | Bağlı kaydın numarası, hedef tablosu kesin değil |
| `BLPAKETKODU` | bigint |  | Bağlı kaydın numarası (`STOK_PAKET.BLKODU`) |
| `BLTRSTLPKODU` | bigint |  | Bağlı kaydın numarası, hedef tablosu kesin değil |
| `EIRSALIYE_IDIS_ETIKETNO` | varchar | 9 | e-İrsaliyede İDİS etiket numarası |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLIRKODU` | [`IRSALIYE`](#irsaliye) | BLKODU ile eşleşir |
| `BLSTKODU` | [`STOK`](01-stok-kart.md#stok) | BLKODU ile eşleşir |
| `BLHZMKODU` | [`HIZMET`](01-stok-kart.md#hizmet) | BLKODU ile eşleşir |
| `DEPOZITO_BLSTKODU` | [`STOK`](01-stok-kart.md#stok) | BLKODU ile eşleşir * |
| `BLPAKETKODU` | [`STOK_PAKET`](01-stok-kart.md#stok_paket) | BLKODU ile eşleşir * |

## IRSALIYE_KDV

İrsaliyenin KDV oranına göre toplamları

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `BLIRKODU` | bigint |  | Bağlı kaydın numarası (`IRSALIYE.BLKODU`) |
| `KDV_ORANI` | double precision |  | KDV oranı |
| `KDV_MATRAHI` | double precision |  | KDV matrahı |
| `KDV_TUTARI` | double precision |  | KDV tutarı |
| `SON_KDV` | double precision |  | Son KDV |
| `TEVKIFAT_TUTARI` | double precision |  | Tevkifat tutarı |
| `TEVKIFAT_ORANI_1` | smallint |  | Tevkifat oranının payı |
| `TEVKIFAT_ORANI_2` | smallint |  | Tevkifat oranının paydası |
| `OFFLINE_GUID` | varchar | 40 | Çevrimdışı eşitleme kimliği |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLIRKODU` | [`IRSALIYE`](#irsaliye) | BLKODU ile eşleşir |

## IRSALIYE_KUR

İrsaliyede kullanılan kurlar

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `BLIRKODU` | bigint |  | Bağlı kaydın numarası (`IRSALIYE.BLKODU`) |
| `DOVIZ_BIRIMI` | varchar | 4 | Döviz birimi |
| `DOVIZ_ALIS` | double precision |  | Belge anındaki alış kuru |
| `DOVIZ_SATIS` | double precision |  | Belge anındaki satış kuru |
| `OFFLINE_GUID` | varchar | 40 | Çevrimdışı eşitleme kimliği |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLIRKODU` | [`IRSALIYE`](#irsaliye) | BLKODU ile eşleşir |

## IRSALIYE_SERINO

İrsaliye satırının seri numaraları

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `BLIRKODU` | bigint |  | Bağlı kaydın numarası (`IRSALIYE.BLKODU`) |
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
| `OFFLINE_GUID` | varchar | 40 | Çevrimdışı eşitleme kimliği |
| `URETIM_TARIHI` | timestamp |  | Üretim tarihi |
| `BLIHKODU` | bigint |  | Bağlı kaydın numarası (`IRSALIYEHR.BLKODU`) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLIRKODU` | [`IRSALIYE`](#irsaliye) | BLKODU ile eşleşir |
| `BLSTKODU` | [`STOK`](01-stok-kart.md#stok) | BLKODU ile eşleşir |
| `BLIHKODU` | [`IRSALIYEHR`](#irsaliyehr) | BLKODU ile eşleşir * |

## IRSALIYE_DISMODUL

İrsaliyenin dış modül bağlantıları

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `MODUL` | varchar | 10 | Modül |
| `TARIHI` | timestamp |  | Tarih |
| `EVRAK_NO` | varchar | 30 | Evrak numarası |
| `BLIRKODU` | bigint |  | Bağlı kaydın numarası (`IRSALIYE.BLKODU`) |
| `MODUL_ADI` | varchar | 20 | Modül adı |
| `BLDMKODU` | bigint |  | Bağlı kaydın numarası, hedef tablosu kesin değil |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLIRKODU` | [`IRSALIYE`](#irsaliye) | BLKODU ile eşleşir |

## SEVKIYAT

Sevkiyat kayıtları

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `TARIHI` | timestamp |  | Tarih |
| `SORUMLU` | varchar | 40 | Sorumlu |
| `ARAC_PLAKA` | varchar | 10 | Araç plakası |
| `ARAC_SOFOR` | varchar | 40 | Aracın şoförü |
| `ARAC_HACIM` | double precision |  | Araç hacmi |
| `ROTA_ULKE` | varchar | 150 | Rota ülkesi |
| `ROTA_IL` | varchar | 500 | Rota ili |
| `DURUMU` | smallint |  | Durum |
| `OZEL_KODU` | varchar | 20 | Özel kod |
| `ACIKLAMA` | varchar | 200 | Açıklama |
| `KAYDEDEN` | varchar | 20 | Kaydı açan kullanıcı |
| `KAYIT_TARIHI` | timestamp |  | Kayıt zamanı |
| `DEGISTIREN` | varchar | 20 | Son değiştiren kullanıcı |
| `DEGISTIRME_TARIHI` | timestamp |  | Son değişiklik zamanı |
| `YUKLENEN_HACIM` | double precision |  | Yüklenen hacim |
| `ARAC_SOFOR_TEL` | varchar | 20 | Araç şoförünün telefonu |
| `MODUL` | varchar | 30 | Modül |
| `ARAC_TONAJ` | double precision |  | Aracın tonajı |
| `YUKLENEN_TONAJ` | double precision |  | Yüklenen tonaj |

## SEVKIYAT_DETAY

Sevkiyatın satırları

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `BLMASKODU` | bigint |  | Bağlı olduğu üst kaydın numarası |
| `BLCRKODU` | bigint |  | Bağlı kaydın numarası (`CARI.BLKODU`) |
| `TICARI_UNVANI` | varchar | 250 | Ticari unvan |
| `BLSTKODU` | bigint |  | Bağlı kaydın numarası (`STOK.BLKODU`) |
| `STOK_ADI` | varchar | 250 | Stok adı |
| `MODUL` | varchar | 10 | Modül |
| `EVRAK_NO` | varchar | 30 | Evrak numarası |
| `MIKTARI` | double precision |  | Miktar |
| `BLIRSKODU` | bigint |  | Bağlı kaydın numarası (`IRSALIYE.BLKODU`) |
| `CARIKODU` | varchar | 30 | Cari kodu |
| `STOKKODU` | varchar | 30 | Stok kodu |
| `BIRIMI` | varchar | 15 | Birim |
| `VARYANT_KODU` | varchar | 50 | Varyant kodu |
| `VARYANT_ACIKLAMA` | varchar | 200 | Varyant açıklaması |
| `BLMODULKODU` | bigint |  | Bağlı kaydın numarası, hedef tablosu kesin değil |
| `BLMODULHRKODU` | bigint |  | Bağlı kaydın numarası, hedef tablosu kesin değil |
| `YM_MIKTARI` | double precision |  | Yarı mamul miktarı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLMASKODU` | [`SEVKIYAT`](#sevkiyat) | BLKODU ile eşleşir * |
| `BLCRKODU` | [`CARI`](04-cari.md#cari) | BLKODU ile eşleşir |
| `BLSTKODU` | [`STOK`](01-stok-kart.md#stok) | BLKODU ile eşleşir |
| `BLIRSKODU` | [`IRSALIYE`](#irsaliye) | BLKODU ile eşleşir |

## SEVKIYAT_SAYIM

Sevkiyat sayım kayıtları

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `BLMASKODU` | bigint |  | Bağlı olduğu üst kaydın numarası |
| `BLSTKODU` | bigint |  | Bağlı kaydın numarası (`STOK.BLKODU`) |
| `YUKLENEN_MIKTARI` | double precision |  | Yüklenen miktar |
| `YUKLENEN_AGIRLIK` | double precision |  | Yüklenen ağırlık |
| `YUKLENEN_HACIM` | double precision |  | Yüklenen hacim |
| `SERINO` | varchar | 100 | Seri numarası |
| `KAYNAK_MIKTAR` | double precision |  | Kaynak miktarı |
| `VARYANT_KODU` | varchar | 50 | Varyant kodu |
| `BLDTKODU` | bigint |  | Bağlı detay satırının numarası |
| `ALTURUN_KAYNAK` | varchar | 10 | Alt ürünün kaynağı |
| `ALTURUN_BLKODU` | bigint |  | Bağlı kaydın numarası, hedef tablosu kesin değil |
| `ALTURUN_BLSTKODU` | bigint |  | Bağlı kaydın numarası (`STOK.BLKODU`) |
| `YM_MIKTARI` | double precision |  | Yarı mamul miktarı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLMASKODU` | [`SEVKIYAT`](#sevkiyat) | BLKODU ile eşleşir * |
| `BLSTKODU` | [`STOK`](01-stok-kart.md#stok) | BLKODU ile eşleşir |
| `ALTURUN_BLSTKODU` | [`STOK`](01-stok-kart.md#stok) | BLKODU ile eşleşir * |

## CEKI_LISTESI

Çeki listesi (koli ve ağırlık)

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `BLMASKODU` | varchar | 30 | Bağlı olduğu üst kaydın numarası |
| `BLFHKODU` | bigint |  | Bağlı kaydın numarası (`FATURAHR.BLKODU`) |
| `BLSTKODU` | bigint |  | Bağlı kaydın numarası (`STOK.BLKODU`) |
| `PALET_NO` | integer |  | Palet numarası |
| `BIRIM_AGIRLIK` | double precision |  | Birim ağırlığı |
| `NET_AGIRLIK` | double precision |  | Net ağırlık |
| `BRUT_AGIRLIK` | double precision |  | Brüt ağırlık |
| `STOKKODU` | varchar | 30 | Stok kodu |
| `STOK_ADI` | varchar | 250 | Stok adı |
| `MIKTARI` | double precision |  | Miktar |
| `PALET_ICI_KOLI` | integer |  | Paletteki koli sayısı |
| `KOLI_ICI_KUTU` | integer |  | Kolideki kutu sayısı |
| `KUTU_ICI_ADET` | double precision |  | Kutudaki adet |
| `BIRIM_AGIRLIK_BRUT` | double precision |  | Brüt birim ağırlığı |
| `HACIM_TOPLAMI` | double precision |  | Hacim toplamı |
| `STOK_ADI_YD` | varchar | 250 | Stok adının yabancı dildeki karşılığı |
| `KUTU_TOPLAMI` | integer |  | Toplam kutu sayısı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLFHKODU` | [`FATURAHR`](06-fatura.md#faturahr) | BLKODU ile eşleşir |
| `BLSTKODU` | [`STOK`](01-stok-kart.md#stok) | BLKODU ile eşleşir |
