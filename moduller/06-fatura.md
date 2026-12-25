# Fatura Modülü

[← Ana sayfa](../README.md) · 17 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`FATURA`](#fatura) | Fatura başlıkları | 229 |
| [`FATURAHR`](#faturahr) | Fatura satırları | 152 |
| [`FATURA_KDV`](#fatura_kdv) | Faturanın KDV oranına göre toplamları | 10 |
| [`FATURA_KUR`](#fatura_kur) | Faturada kullanılan kurlar | 5 |
| [`FATURA_SERINO`](#fatura_serino) | Fatura satırının seri numaraları | 15 |
| [`FATURA_ASORTI`](#fatura_asorti) | Fatura satırının asorti dağılımı | 11 |
| [`FATURA_IMEI`](#fatura_imei) | Fatura satırının IMEI numaraları | 4 |
| [`FATURA_DISMODUL`](#fatura_dismodul) | Faturanın dış modül bağlantıları | 7 |
| [`FATURA_KESINTI_TANIM`](#fatura_kesinti_tanim) | Fatura kesinti tanımları | 17 |
| [`FATURA_TEVKIFAT_IADE`](#fatura_tevkifat_iade) | Tevkifatlı fatura iade kayıtları | 4 |
| [`FATURA_TIBBICIHAZ`](#fatura_tibbicihaz) | Fatura satırının tıbbi cihaz bilgileri | 7 |
| [`FATURAFISSAYAC`](#faturafissayac) | Fatura ve fiş numara sayaçları | 19 |
| [`BEKLEME_LISTESI`](#bekleme_listesi) | Beklemeye alınan belgeler | 22 |
| [`BELGE_ONAY_TANIM`](#belge_onay_tanim) | Belge onay tanımları | 9 |
| [`BELGE_ONAY_TANIM_DETAY`](#belge_onay_tanim_detay) | Belge onay tanımının adımları | 14 |
| [`BELGE_ONAY_HRK`](#belge_onay_hrk) | Belge onay hareketleri | 13 |
| [`SATINALMA_ENTEGRASYON`](#satinalma_entegrasyon) | Satınalma aktarım kayıtları | 7 |

## FATURA

Fatura başlıkları

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `FATURA_DURUMU` | smallint |  | Faturanın yönü ve durumu; satış raporlarında 1 satış faturası olarak süzülür, diğer kodları kendi kurulumunuzda kontrol edin |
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
| `FATURA_NO` | varchar | 30 | Fatura numarası |
| `TARIHI` | timestamp |  | Tarih |
| `VADESI` | timestamp |  | Vade tarihi |
| `GRUBU` | varchar | 35 | Ana grup |
| `ACIKLAMA` | varchar | 100 | Açıklama |
| `KDV_DURUMU` | smallint |  | KDV durumu (dahil veya hariç) |
| `KDV_ORANI` | double precision |  | KDV oranı |
| `EKBILGI_1` | varchar | 50 | Ek bilgi 1 |
| `EKBILGI_2` | varchar | 50 | Ek bilgi 2 |
| `OTV_KULLAN` | smallint |  | ÖTV kullanılıyor mu? |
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
| `TOPLAM_ALT_KPB` | double precision |  | Alt toplam (yerel para) |
| `TOPLAM_ISK_KPB` | double precision |  | Toplam iskonto (yerel para) |
| `TOPLAM_ARA_KPB` | double precision |  | Ara toplam (yerel para) |
| `YUVARLAMA_KPB` | double precision |  | Yuvarlama (yerel para) |
| `TOPLAM_KDV_KPB` | double precision |  | Toplam KDV (yerel para) |
| `TOPLAM_OTV_KPB` | double precision |  | Toplam ÖTV (yerel para) |
| `TOPLAM_GENEL_KPB` | double precision |  | Genel toplam (yerel para) |
| `MIKTAR1_TOPLAM` | double precision |  | Miktar 1 toplamı |
| `MIKTAR2_TOPLAM` | double precision |  | İkinci birimle miktar toplamı |
| `TOPLAM_ALT_DVZ` | double precision |  | Alt toplam (döviz) |
| `TOPLAM_ISK_DVZ` | double precision |  | Toplam iskonto (döviz) |
| `TOPLAM_ARA_DVZ` | double precision |  | Ara toplam (döviz) |
| `YUVARLAMA_DVZ` | double precision |  | Yuvarlama (döviz) |
| `TOPLAM_KDV_DVZ` | double precision |  | Toplam KDV (döviz) |
| `TOPLAM_OTV_DVZ` | double precision |  | Toplam ÖTV (döviz) |
| `TOPLAM_GENEL_DVZ` | double precision |  | Genel toplam (döviz) |
| `FATURA_KESILDI` | smallint |  | Fatura kesildi mi? |
| `TOPLAM_ISK_STOK` | double precision |  | Stok iskontoları toplamı |
| `TOPLAM_ISK_FAT` | double precision |  | Faturanın alt iskonto toplamı |
| `TOPLAM_ISK_YUZDESI` | double precision |  | Toplam iskonto yüzdesi |
| `DEGISTIRME_TARIHI` | timestamp |  | Son değişiklik zamanı |
| `KAYDEDEN` | varchar | 20 | Kaydı açan kullanıcı |
| `DEGISTIREN` | varchar | 20 | Son değiştiren kullanıcı |
| `VADE_DURUMU` | smallint |  | Vade durumu |
| `ORTALAMA_VADE` | smallint |  | Ortalama vade |
| `IPTAL` | smallint |  | İptal edildi mi? |
| `SILINDI` | smallint |  | Silindi mi? Raporda `SILINDI = 0` süzün |
| `HESAPLANAN_KDV_DVZ` | double precision |  | Hesaplanan KDV (döviz) |
| `HESAPLANAN_KDV_KPB` | double precision |  | Hesaplanan KDV (yerel para) |
| `TEVKIFAT_ORANI_1` | smallint |  | Tevkifat oranının payı |
| `TEVKIFAT_ORANI_2` | smallint |  | Tevkifat oranının paydası |
| `TEVKIFAT_TUTARI_DVZ` | double precision |  | Tevkifat tutarı (döviz) |
| `TEVKIFAT_TUTARI_KPB` | double precision |  | Tevkifat tutarı (yerel para) |
| `FATURA_TIPI` | smallint |  | Fatura tipi; bazı kurulumlarda hep aynı değerdedir |
| `GM_ENTEGRASYON` | smallint |  | Genel muhasebeye aktarım bilgisi |
| `TOPLAM_OIV_KPB` | double precision |  | Toplam ÖİV (yerel para) |
| `TOPLAM_OIV_DVZ` | double precision |  | Toplam ÖİV (döviz) |
| `OIV_KULLAN` | smallint |  | ÖİV kullanılıyor mu? |
| `ACIKLAMA_2` | blob |  | Açıklama 2 |
| `BLFIRSATKODU` | bigint |  | Bağlı kaydın numarası (`FIRSAT.BLKODU`) |
| `SUBE_KODU` | varchar | 30 | Şube kodu |
| `IHRAC_KAYDI` | smallint |  | İhraç kayıtlı mı? |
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
| `EFATURA_KULLAN` | smallint |  | e-Fatura kullanılıyor mu? |
| `EFATURA_DURUM` | smallint |  | e-Fatura gönderim durumu (1 bekliyor, 2 gönderildi) |
| `EFATURA_GUID` | varchar | 60 | e-Fatura benzersiz kimliği (ETTN) |
| `EFATURA_FATURANO` | varchar | 16 | e-Fatura numarası |
| `TOPLAM_KDV_85_KPB` | double precision |  | Eski 8/5 kuralıyla toplam KDV (yerel para) |
| `TOPLAM_KDV_85_DVZ` | double precision |  | Eski 8/5 kuralıyla toplam KDV (döviz) |
| `KDV85_MATRAHI_KPB` | double precision |  | KDV 85 matrahı (yerel para) |
| `EK_MALIYET_KPB` | double precision |  | Ek maliyet (yerel para) |
| `KPB_EKKESINTILER` | double precision |  | Ek kesintiler (yerel para) |
| `DVZ_EKKESINTILER` | double precision |  | Ek kesintiler (döviz) |
| `OFFLINE_DURUM` | smallint |  | Çevrimdışı eşitleme durumu |
| `BLKAMPANYAKODU` | bigint |  | Bağlı kaydın numarası (`KAMPANYA.BLKODU`) |
| `SOURCE_APP` | varchar | 20 | Kaydı oluşturan uygulama |
| `FATURA_SERI` | varchar | 10 | Fatura seri numarası |
| `YUVARLAMA_KULLAN` | smallint |  | Yuvarlama kullanılıyor mu? |
| `CEP_TEL` | varchar | 20 | Cep telefonu |
| `KAYIT_TARIHI` | timestamp |  | Kayıt zamanı |
| `EFATURA_ACIKLAMA` | varchar | 100 | e-Fatura açıklaması |
| `EFATURA_GOND_TARIHI` | timestamp |  | e-Fatura gönderim tarihi |
| `EFATURA_GIB_DURUM` | smallint |  | GİB yanıt kodu |
| `EFATURA_SENARYO` | smallint |  | e-Fatura senaryosu (1 temel, 2 ticari) |
| `KARGO_NO` | varchar | 20 | Kargo numarası |
| `EDF_BELGE_TURU` | varchar | 30 | e-Defter belge türü |
| `EDF_BELGE_TURU_DIG` | varchar | 30 | e-Defter diğer belge türü açıklaması |
| `KARGO_FIRMASI` | varchar | 20 | Kargo firması |
| `SEVK_TANIMI` | varchar | 30 | Sevk tanımı |
| `SEVK_YETKILISI` | varchar | 101 | Sevk yetkilisi |
| `SEVK_TEL` | varchar | 20 | Sevk telefonu |
| `ISK_TUTAR_PRM` | double precision |  | Promosyon iskontosu tutarı |
| `ISK_TUTAR_PRM_DVZ` | double precision |  | Promosyon iskontosu tutarı (döviz) |
| `EFATURA_HESAP` | smallint |  | e-Fatura hesabı |
| `EFATURA_GONDTIPI` | smallint |  | e-Fatura gönderim tipi |
| `EFATURA_TURU` | smallint |  | e-Fatura türü |
| `EFATURA_TIPI` | varchar | 15 | e-Fatura tipi |
| `BONUS_ODEME_TUTARI` | double precision |  | Bonus ödeme tutarı |
| `EFATURA_ETICARET` | smallint |  | İnternet satışı mı? |
| `EFATURA_ODEME_TURU` | varchar | 4 | İnternet satışının ödeme türü |
| `EFATURA_ODEME_TURU_DIGER` | varchar | 50 | Diğer ödeme türü açıklaması |
| `EFATURA_SITE_ADI` | varchar | 100 | Satışın yapıldığı internet sitesi |
| `EFATURA_TFIRMA_VKN` | varchar | 11 | Taşıyıcı firmanın vergi numarası |
| `EFATURA_TFIRMA_ADI` | varchar | 75 | Taşıyıcı firmanın adı |
| `OFFLINE_GUID` | varchar | 40 | Çevrimdışı eşitleme kimliği |
| `EFATURA_ARACI_FIRMA` | varchar | 75 | Ödemeye aracı firma |
| `BLITHALATKODU` | bigint |  | Bağlı kaydın numarası (`ITHALAT.BLKODU`) |
| `EFATURA_POSTA_KUTUSU` | varchar | 100 | e-Fatura posta kutusu etiketi |
| `KARGO_TARIHI` | timestamp |  | Kargo tarihi |
| `TEVKIFAT_LIMIT_KULLAN` | smallint |  | Tevkifat alt sınırı uygulansın mı? |
| `EK_MALIYET_DVZ` | double precision |  | Ek maliyet (döviz) |
| `EFATURA_BEDELSIZ` | smallint |  | Bedelsiz mi? |
| `E_MAIL` | varchar | 60 | E-posta |
| `OTO_GONDERIM_HATA` | varchar | 500 | Otomatik gönderim hatası |
| `ENTEGRATOR` | smallint |  | e-Belge entegratörü |
| `EFATURA_SARJ_PLAKA` | varchar | 10 | Şarj edilen aracın plakası |
| `OTEL_ENTEGRASYON` | varchar | 30 | Otel entegrasyon bilgisi |
| `YDF_BLBNHSKODU` | bigint |  | Bağlı kaydın numarası (`BANKA_HESAP.BLKODU`) |
| `YDF_KPB_EKUC_SIGORTA` | double precision |  | Yurt dışı faturada sigorta ücreti, ana para birimi |
| `YDF_KPB_EKUC_NAVLUN` | double precision |  | Yurt dışı faturada navlun ücreti, ana para birimi |
| `YDF_KPB_EKUC_GUMRUK` | double precision |  | Yurt dışı faturada gümrük ücreti, ana para birimi |
| `YDF_DVZ_EKUC_SIGORTA` | double precision |  | Yurt dışı faturada sigorta ücreti, döviz |
| `YDF_DVZ_EKUC_NAVLUN` | double precision |  | Yurt dışı faturada navlun ücreti, döviz |
| `YDF_DVZ_EKUC_GUMRUK` | double precision |  | Yurt dışı faturada gümrük ücreti, döviz |
| `YDF_TUTAR_TIPI` | smallint |  | Yurt dışı faturada tutar tipi |
| `YDF_TUTAR_TIPI_ACIKLAMA` | varchar | 25 | Yurt dışı faturada tutar tipinin açıklaması |
| `CARIHRKISLE_DISABLED` | smallint |  | Cari hareket işlemeyi kapatma seçeneği |
| `STOKHRKISLE_DISABLED` | smallint |  | Stok hareketi işlemeyi kapatma seçeneği |
| `BONUS_ISLE` | smallint |  | Bonus işleme seçeneği |
| `OFFLINE_BLKODU` | bigint |  | Çevrim dışı çalışmadaki kayıt numarası |
| `GM_GGB_TESCIL_NO` | varchar | 20 | Gümrük giriş beyannamesi tescil numarası |
| `GM_FAT_IND_DONEMI` | varchar | 6 | Faturanın indirim dönemi |
| `GM_ARACI_VRTC` | varchar | 11 | Aracının vergi veya T.C. numarası |
| `YEVMIYE_BELGETURU` | varchar | 10 | Yevmiye belge türü |
| `SEVK_BLKODU` | bigint |  | Sevk bilgisinin bağlı olduğu kaydın numarası |
| `EFATURA_SABLONKODU` | varchar | 20 | e-Fatura şablon kodu |
| `EFATURA_MAILGOND` | smallint |  | e-Faturayı e-posta ile gönderme durumu |
| `EFATURA_MAPCODE` | varchar | 30 | e-Fatura eşleme kodu |
| `EFATURA_PASAPORT_NO` | varchar | 20 | e-Faturada pasaport numarası |
| `EFATURA_PASAPORT_TARIHI` | timestamp |  | e-Faturada pasaport tarihi |
| `EFATURA_UYRUK` | varchar | 5 | e-Faturada uyruk |
| `EFATURA_ARCKRM_VERGINO` | varchar | 15 | e-Faturada aracı kurumun vergi numarası |
| `EFATURA_ARCKRM_UNVANI` | varchar | 250 | e-Faturada aracı kurumun unvanı |
| `FATURA_NO_ERP` | varchar | 30 | Programdaki fatura numarası |
| `EFATURA_SGK_FATURA_TIPI` | varchar | 20 | SGK faturasının tipi |
| `EFATURA_SGK_MKL_KODU` | varchar | 40 | SGK mükellef kodu |
| `EFATURA_SGK_MKL_ADI` | varchar | 100 | SGK mükellef adı |
| `EFATURA_SGK_DOSYA_NO` | varchar | 40 | SGK dosya numarası |
| `EFATURA_SGK_DONEM_BSL` | timestamp |  | SGK döneminin başlangıcı |
| `EFATURA_SGK_DONEM_BTS` | timestamp |  | SGK döneminin bitişi |
| `VIRMAN_BLCRKODU` | bigint |  | Bağlı kaydın numarası (`CARI.BLKODU`) |
| `TOPLAM_OTEL_KNKVR_KPB` | double precision |  | Toplam konaklama vergisi, ana para birimi |
| `TOPLAM_OTEL_KNKVR_DVZ` | double precision |  | Toplam konaklama vergisi, döviz |
| `BLSAYACKODU` | bigint |  | Bağlı kaydın numarası (`FATURAFISSAYAC.BLKODU`) |
| `OTO_EFATURA_GONDERIMI` | smallint |  | e-Faturayı otomatik gönderme seçeneği |
| `EFATURA_HBIRIMI_VERGINO` | varchar | 20 | e-Faturada harcama biriminin vergi numarası |
| `EBELGE` | smallint |  | e-Belge seçeneği |
| `SCR_KNVR_KULLAN` | smallint |  | Açıklaması bilinmiyor * |
| `SOURCE_APP_OTHER` | varchar | 100 | Kaynak uygulamanın diğer bilgisi |
| `EFATURA_PDF_URL` | varchar | 300 | e-Fatura PDF adresi |
| `EFATURA_SARJ_BASTARIHI` | timestamp |  | Araç şarjının başlangıç zamanı |
| `EFATURA_SARJ_BITTARIHI` | timestamp |  | Araç şarjının bitiş zamanı |
| `EFATURA_SARJ_ESURAPORID` | varchar | 50 | Araç şarjında ESÜ rapor numarası |
| `EFATURA_SARJ_ESUTARIHI` | timestamp |  | Araç şarjında ESÜ rapor tarihi |
| `EFATURA_SARJ_ARACKIMLIKNO` | varchar | 15 | Şarj edilen aracın kimlik numarası |
| `OKCANDROID_BELGE_BILGILERI` | blob |  | Android yazarkasa belge bilgileri |
| `PAVO_ORDERNO` | varchar | 100 | Pavo sipariş numarası |
| `EFATURA_YTB_BELGENO` | varchar | 30 | Yatırım teşvik belgesi numarası |
| `EFATURA_YTB_BELGE_TARIHI` | timestamp |  | Yatırım teşvik belgesi tarihi |
| `EFATURA_IDIS_SEVKIYATNO` | varchar | 10 | İDİS sevkiyat numarası |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLCRKODU` | [`CARI`](04-cari.md#cari) | BLKODU ile eşleşir |
| `BLFIRSATKODU` | [`FIRSAT`](05-crm.md#firsat) | BLKODU ile eşleşir |
| `BLKAMPANYAKODU` | [`KAMPANYA`](03-fiyat.md#kampanya) | BLKODU ile eşleşir |
| `BLITHALATKODU` | [`ITHALAT`](14-ithalat.md#ithalat) | BLKODU ile eşleşir |
| `YDF_BLBNHSKODU` | [`BANKA_HESAP`](10-kasa-banka.md#banka_hesap) | BLKODU ile eşleşir * |
| `VIRMAN_BLCRKODU` | [`CARI`](04-cari.md#cari) | BLKODU ile eşleşir * |
| `BLSAYACKODU` | [`FATURAFISSAYAC`](#faturafissayac) | BLKODU ile eşleşir * |

## FATURAHR

Fatura satırları

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `BLFTKODU` | bigint |  | Bağlı kaydın numarası (`FATURA.BLKODU`) |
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
| `OTV_ORANI` | double precision |  | ÖTV oranı |
| `OTV_TUTARI` | double precision |  | ÖTV tutarı |
| `OTVLI_TOPLAM` | double precision |  | ÖTV dahil toplam |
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
| `OTV_BIRIMI` | double precision |  | ÖTV birim tutarı |
| `OIV_ORANI` | double precision |  | ÖİV oranı |
| `OIV_TUTARI` | double precision |  | ÖİV tutarı |
| `BLHZMKODU` | bigint |  | Bağlı kaydın numarası (`HIZMET.BLKODU`) |
| `BIRIMLER` | blob |  | Birim bilgileri |
| `KPBDVZ` | smallint |  | Belge yerel parayla mı dövizle mi işlendi |
| `ANA_STOKKODU` | varchar | 30 | Ana stokun kodu |
| `KPB_FIYATI_2` | double precision |  | Fiyat 2 (yerel para) |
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
| `SIPTESLIM2` | smallint |  | Siparişten teslim bağlantısı |
| `ASORTI_HRK` | smallint |  | Asorti hareketi mi? |
| `ASORTI_MIKTARI` | double precision |  | Asorti miktarı |
| `KDV_DURUMU` | smallint |  | KDV durumu (dahil veya hariç) |
| `SIRA_NO` | smallint |  | Sıra numarası |
| `OTV_TUTARI_DVZ` | double precision |  | ÖTV tutarı (döviz) |
| `OTVLI_TOPLAM_DVZ` | double precision |  | ÖTV dahil toplam (döviz) |
| `PAZ_ISC_TUTARI_DVZ` | double precision |  | İşçilik prim tutarı (döviz) |
| `OTV_BIRIMI_DVZ` | double precision |  | ÖTV birim tutarı (döviz) |
| `OIV_TUTARI_DVZ` | double precision |  | ÖİV tutarı (döviz) |
| `PAZ_URUN_TUTARI_DVZ` | double precision |  | Ürüne göre prim tutarı (döviz) |
| `TEVKIFAT_ORANI_1` | smallint |  | Tevkifat oranının payı |
| `TEVKIFAT_ORANI_2` | smallint |  | Tevkifat oranının paydası |
| `EVRAK_NO` | varchar | 30 | Evrak numarası |
| `DOVIZ_ALIS` | double precision |  | Belge anındaki alış kuru |
| `DOVIZ_SATIS` | double precision |  | Belge anındaki satış kuru |
| `KDV_85_KULLAN` | smallint |  | Eski 8/5 KDV hesabı kullanılıyor mu? |
| `EK_MALIYET_KPB` | double precision |  | Ek maliyet (yerel para) |
| `SERINO_KULLAN` | smallint |  | Seri numarası kullanılıyor mu? |
| `BONUS_ORANI` | double precision |  | Bonus oranı |
| `BONUS_TUTARI` | double precision |  | Bonus tutarı |
| `STOK_ADI_YD` | varchar | 250 | Stok adının yabancı dildeki karşılığı |
| `MASRAF_MERKEZI` | varchar | 30 | Masraf merkezi |
| `DVZ_FIYATI_2` | double precision |  | Fiyat 2 (döviz) |
| `ISK_TUTAR_PRM` | double precision |  | Promosyon iskontosu tutarı |
| `ISK_SNTUTAR_PRM` | double precision |  | Promosyon iskontosundan sonraki tutar |
| `ISK_TUTAR_PRM_DVZ` | double precision |  | Promosyon iskontosu tutarı (döviz) |
| `ISK_SNTUTAR_PRM_DVZ` | double precision |  | Promosyon iskontosundan sonraki tutar (döviz) |
| `TEVKIFAT_KODU` | varchar | 4 | Tevkifat kodu |
| `ISTISNA_KODU` | varchar | 4 | KDV istisna kodu |
| `ISK_TUTAR_BONUS` | double precision |  | Bonus iskontosu tutarı |
| `ISK_SNTUTAR_BONUS` | double precision |  | Bonus iskontosundan sonraki tutar |
| `ISK_TUTAR_BONUS_DVZ` | double precision |  | Bonus iskontosu tutarı (döviz) |
| `ISK_SNTUTAR_BONUS_DVZ` | double precision |  | Bonus iskontosundan sonraki tutar (döviz) |
| `OFFLINE_GUID` | varchar | 40 | Çevrimdışı eşitleme kimliği |
| `EFATURA_TESLIM_SARTI` | varchar | 5 | İhracat teslim şartı |
| `EFATURA_TESLIM_ULKE` | varchar | 30 | Teslim ülkesi |
| `EFATURA_TESLIM_IL` | varchar | 30 | Teslim ili |
| `EFATURA_TESLIM_ILCE` | varchar | 30 | Teslim ilçesi |
| `EFATURA_TASIMA_KAP_CINSI` | varchar | 5 | Kap cinsi |
| `EFATURA_TASIMA_KAP_NOSU` | varchar | 20 | Kap numarası |
| `EFATURA_TASIMA_KAP_ADEDI` | double precision |  | Kap adedi |
| `EFATURA_TASIMA_SEKLI` | varchar | 5 | Taşıma şekli |
| `BLITHALATKODU` | bigint |  | Bağlı kaydın numarası (`ITHALAT.BLKODU`) |
| `GENEL_BLOB` | blob |  | Ek veriler (ikili) |
| `EK_MALIYET_DVZ` | double precision |  | Ek maliyet (döviz) |
| `EFATURA_OZEL_MATRAH_KODU` | smallint |  | Özel matrah kodu |
| `VARYANT_KODU` | varchar | 50 | Varyant kodu |
| `VARYANT_ACIKLAMA` | varchar | 200 | Varyant açıklaması |
| `EFATURA_SATIR_KODU` | varchar | 11 | e-Fatura satır kodu |
| `PAZ_URUN_BF` | double precision |  | Pazarlamacının ürün birim fiyatı |
| `BONUS_BRFYT` | double precision |  | Birim başına bonus tutarı |
| `DEPOZITO_BLSTKODU` | bigint |  | Bağlı kaydın numarası (`STOK.BLKODU`) |
| `DEPOZITO_BLMASTERKODU` | bigint |  | Depozitonun ait olduğu ana satırın numarası |
| `KAYNAKFH_BLKODU` | varchar | 25 | Kaynak fatura satırının numarası |
| `BLPAKETKODU` | bigint |  | Bağlı kaydın numarası (`STOK_PAKET.BLKODU`) |
| `BLDMHRKODU` | bigint |  | Dış modüldeki satırın numarası |
| `SCR_KNVR_ORANI` | double precision |  | Açıklaması bilinmiyor * |
| `SCR_KNVR_TUTARI` | double precision |  | Açıklaması bilinmiyor * |
| `SCR_KNVR_DURUMU` | smallint |  | Açıklaması bilinmiyor * |
| `TIADE_FATURA_MIKTARI` | double precision |  | Tevkifat iadesinde fatura miktarı |
| `EFATURA_TEKNOLOJIK_CIHAZTURU` | varchar | 20 | Teknolojik cihaz türü |
| `EFATURA_SARJ_UNITESERIAL` | varchar | 15 | Şarj ünitesinin seri numarası |
| `EFATURA_SATIR_KODU_SATICI` | varchar | 11 | Satırdaki satıcı kodu |
| `EFATURA_YTB_HARCAMA_TIPI` | varchar | 5 | Yatırım teşvikte harcama tipi |
| `EFATURA_YTB_MAKINE_ID` | varchar | 20 | Yatırım teşvikte makine numarası |
| `EFATURA_YTB_MAKINE_TECSNO` | varchar | 20 | Yatırım teşvikte makinenin teçhizat numarası |
| `EFATURA_YTB_MAKINEADI` | varchar | 250 | Yatırım teşvikte makine adı |
| `EFATURA_IDIS_ETIKETNO` | varchar | 9 | İDİS etiket numarası |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLFTKODU` | [`FATURA`](#fatura) | BLKODU ile eşleşir |
| `BLSTKODU` | [`STOK`](01-stok-kart.md#stok) | BLKODU ile eşleşir |
| `BLHZMKODU` | [`HIZMET`](01-stok-kart.md#hizmet) | BLKODU ile eşleşir |
| `BLITHALATKODU` | [`ITHALAT`](14-ithalat.md#ithalat) | BLKODU ile eşleşir |
| `DEPOZITO_BLSTKODU` | [`STOK`](01-stok-kart.md#stok) | BLKODU ile eşleşir * |
| `BLPAKETKODU` | [`STOK_PAKET`](01-stok-kart.md#stok_paket) | BLKODU ile eşleşir * |

## FATURA_KDV

Faturanın KDV oranına göre toplamları

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `BLFTKODU` | bigint |  | Bağlı kaydın numarası (`FATURA.BLKODU`) |
| `KDV_ORANI` | double precision |  | KDV oranı |
| `KDV_MATRAHI` | double precision |  | KDV matrahı |
| `KDV_TUTARI` | double precision |  | KDV tutarı |
| `TEVKIFAT_TUTARI` | double precision |  | Tevkifat tutarı |
| `SON_KDV` | double precision |  | Son KDV |
| `TEVKIFAT_ORANI_1` | smallint |  | Tevkifat oranının payı |
| `TEVKIFAT_ORANI_2` | smallint |  | Tevkifat oranının paydası |
| `KDV85` | smallint |  | Yüzde 8,5 KDV seçeneği |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLFTKODU` | [`FATURA`](#fatura) | BLKODU ile eşleşir |

## FATURA_KUR

Faturada kullanılan kurlar

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `BLFTKODU` | bigint |  | Bağlı kaydın numarası (`FATURA.BLKODU`) |
| `DOVIZ_BIRIMI` | varchar | 4 | Döviz birimi |
| `DOVIZ_ALIS` | double precision |  | Belge anındaki alış kuru |
| `DOVIZ_SATIS` | double precision |  | Belge anındaki satış kuru |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLFTKODU` | [`FATURA`](#fatura) | BLKODU ile eşleşir |

## FATURA_SERINO

Fatura satırının seri numaraları

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `BLFHKODU` | bigint |  | Bağlı kaydın numarası (`FATURAHR.BLKODU`) |
| `BLFTKODU` | bigint |  | Bağlı kaydın numarası (`FATURA.BLKODU`) |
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

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLFHKODU` | [`FATURAHR`](#faturahr) | BLKODU ile eşleşir |
| `BLFTKODU` | [`FATURA`](#fatura) | BLKODU ile eşleşir |
| `BLSTKODU` | [`STOK`](01-stok-kart.md#stok) | BLKODU ile eşleşir |

## FATURA_ASORTI

Fatura satırının asorti dağılımı

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `MODUL` | varchar | 10 | Modül |
| `BLMASKODU` | bigint |  | Bağlı olduğu üst kaydın numarası |
| `BLSTKODU` | bigint |  | Bağlı kaydın numarası (`STOK.BLKODU`) |
| `MIKTARI` | double precision |  | Miktar |
| `RENK` | varchar | 50 | Renk |
| `BEDEN` | varchar | 20 | Beden |
| `MIKTARI_TESLIM` | double precision |  | Teslim edilen miktar |
| `MIKTARI_IPTAL` | double precision |  | İptal edilen miktar |
| `MIKTARI_KALAN` | double precision |  | Kalan miktar |
| `BLHRKODU` | bigint |  | Bağlı hareket satırının numarası |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLMASKODU` | [`FATURA`](#fatura) | BLKODU ile eşleşir * |
| `BLSTKODU` | [`STOK`](01-stok-kart.md#stok) | BLKODU ile eşleşir |

## FATURA_IMEI

Fatura satırının IMEI numaraları

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `BLFTKODU` | bigint |  | Bağlı kaydın numarası (`FATURA.BLKODU`) |
| `BLFHKODU` | bigint |  | Bağlı kaydın numarası (`FATURAHR.BLKODU`) |
| `IMEI` | varchar | 20 | IMEI numarası |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLFTKODU` | [`FATURA`](#fatura) | BLKODU ile eşleşir |
| `BLFHKODU` | [`FATURAHR`](#faturahr) | BLKODU ile eşleşir |

## FATURA_DISMODUL

Faturanın dış modül bağlantıları

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `MODUL` | varchar | 10 | Modül |
| `TARIHI` | timestamp |  | Tarih |
| `EVRAK_NO` | varchar | 30 | Evrak numarası |
| `BLFTKODU` | bigint |  | Bağlı kaydın numarası (`FATURA.BLKODU`) |
| `MODUL_ADI` | varchar | 20 | Modül adı |
| `BLDMKODU` | bigint |  | Dış modüldeki belgenin numarası, modül `MODUL` alanında yazar |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLFTKODU` | [`FATURA`](#fatura) | BLKODU ile eşleşir |

## FATURA_KESINTI_TANIM

Fatura kesinti tanımları

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `TANIMI` | varchar | 30 | Tanım |
| `KESINTI_ORANI` | double precision |  | Kesinti oranı |
| `KESINTI_SABIT_TUTAR` | double precision |  | Sabit kesinti tutarı |
| `MUHKODU_ALIS` | varchar | 30 | Alış muhasebe hesap kodu |
| `MUHKODU_SATIS` | varchar | 30 | Satış muhasebe hesap kodu |
| `BLFORMULKODU` | bigint |  | Bağlı kaydın numarası (`ENBOY_FORMUL_TANIM.BLKODU`) |
| `KAYNAK_FIYAT_FIELD` | varchar | 30 | Kaynak fiyat alanı |
| `KAYNAK_FIYAT_FIELD_DISP` | varchar | 30 | Kaynak fiyat alanının görünen adı |
| `KAYNAK_FIYAT_FIELD_1` | varchar | 30 | 1. kaynak fiyat alanı |
| `KAYNAK_FIYAT_FIELD_2` | varchar | 30 | 2. kaynak fiyat alanı |
| `KAYNAK_FIYAT_FIELD_3` | varchar | 30 | 3. kaynak fiyat alanı |
| `INT_KESINTI_KODU` | varchar | 15 | Kesintinin iç kodu |
| `UST_SINIR` | double precision |  | Üst sınır |
| `BYN_TURU` | varchar | 15 | Beyanname türü |
| `BYN_ALANI` | smallint |  | Beyanname alanı |
| `BYN_ISLEM_TURU` | varchar | 10 | Beyanname işlem türü |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLFORMULKODU` | [`ENBOY_FORMUL_TANIM`](01-stok-kart.md#enboy_formul_tanim) | BLKODU ile eşleşir |

## FATURA_TEVKIFAT_IADE

Tevkifatlı fatura iade kayıtları

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `BLFTKODU` | bigint |  | Bağlı kaydın numarası (`FATURA.BLKODU`) |
| `TARIHI` | timestamp |  | Tarih |
| `EVRAK_NO` | varchar | 30 | Evrak numarası |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLFTKODU` | [`FATURA`](#fatura) | BLKODU ile eşleşir |

## FATURA_TIBBICIHAZ

Fatura satırının tıbbi cihaz bilgileri

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `BLFTKODU` | bigint |  | Bağlı kaydın numarası (`FATURA.BLKODU`) |
| `BLFHKODU` | bigint |  | Bağlı kaydın numarası (`FATURAHR.BLKODU`) |
| `PARTI_NO` | varchar | 20 | Parti numarası |
| `SERI_NO` | varchar | 20 | Seri numarası |
| `MIKTARI` | double precision |  | Miktar |
| `SKTARIHI` | timestamp |  | Son kullanma tarihi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLFTKODU` | [`FATURA`](#fatura) | BLKODU ile eşleşir |
| `BLFHKODU` | [`FATURAHR`](#faturahr) | BLKODU ile eşleşir |

## FATURAFISSAYAC

Fatura ve fiş numara sayaçları

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `ACIKLAMA` | varchar | 50 | Açıklama |
| `TERMINALLER` | blob |  | Kullanabilen terminaller |
| `KULLANICILAR` | blob |  | Kullanabilen kullanıcılar |
| `SUBE_KODU` | varchar | 30 | Şube kodu |
| `FATURA_SERI` | varchar | 10 | Fatura seri numarası |
| `BARKOD_TIPI` | smallint |  | Barkod tipi |
| `BARKOD_ULKE_KODU` | varchar | 10 | Barkod ülke kodu |
| `SAYACTIPI` | varchar | 20 | Sayaç tipi |
| `BASAMAK_SAYISI` | smallint |  | Basamak sayısı |
| `BASINA_EKLE` | varchar | 10 | Başına eklenecek metin |
| `SONUNA_EKLE` | varchar | 10 | Sonuna eklenecek metin |
| `SAYACKODU` | varchar | 20 | Sayaç kodu |
| `BARKOD_CHECKSUM` | smallint |  | Barkod denetim basamağı seçeneği |
| `EFATURA_MAPCODE` | varchar | 30 | e-Fatura eşleme kodu |
| `EIRSALIYE_MAPCODE` | varchar | 30 | e-İrsaliye eşleme kodu |
| `EFATURA_SABLON` | blob |  | e-Fatura şablonu |
| `EFATURA_XSLT_NAME` | varchar | 30 | e-Fatura XSLT dosyasının adı |
| `EADISYON_MAPCODE` | varchar | 30 | e-Adisyon eşleme kodu |

## BEKLEME_LISTESI

Beklemeye alınan belgeler

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `KAYDEDEN` | varchar | 20 | Kaydı açan kullanıcı |
| `CARIKODU` | varchar | 40 | Cari kodu |
| `FATURA_NO` | varchar | 30 | Fatura numarası |
| `UNVANI` | varchar | 250 | Unvan |
| `CARI_YETKILI` | varchar | 101 | Cari yetkilisi |
| `KDV_DURUMU` | smallint |  | KDV durumu (dahil veya hariç) |
| `TOPLAM` | double precision |  | Toplam |
| `OZEL_KODU` | varchar | 20 | Özel kod |
| `VADESI` | timestamp |  | Vade tarihi |
| `GENEL_BLOB` | blob |  | Ek veriler (ikili) |
| `SUBE_KODU` | varchar | 30 | Şube kodu |
| `OFFLINE_GUID` | varchar | 40 | Çevrimdışı eşitleme kimliği |
| `OFFLINE_DURUM` | smallint |  | Çevrimdışı eşitleme durumu |
| `ISLEM_TURU` | smallint |  | İşlem türü |
| `DOVIZ_BIRIMI` | varchar | 4 | Döviz birimi |
| `BEKLEME_ADI` | varchar | 100 | Bekleyen kaydın adı |
| `FIS_NOTU` | varchar | 500 | Fişin notu |
| `DATASET` | blob |  | Bekleyen belgenin verisi |
| `FAT_TARIHI` | timestamp |  | Fatura tarihi |
| `DEGISIM_DURUMU` | smallint |  | Değişim durumu |
| `ODEME_BLOB` | blob |  | Ödeme verisi |

## BELGE_ONAY_TANIM

Belge onay tanımları

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `KULLANICILAR` | varchar | 500 | Kullanabilen kullanıcılar |
| `AKTIF` | smallint |  | Aktif mi? (1 aktif, 0 pasif) |
| `ACIKLAMA` | varchar | 500 | Açıklama |
| `KAYDEDEN` | varchar | 20 | Kaydı açan kullanıcı |
| `KAYIT_TARIHI` | timestamp |  | Kayıt zamanı |
| `DEGISTIREN` | varchar | 20 | Son değiştiren kullanıcı |
| `DEGISTIRME_TARIHI` | timestamp |  | Son değişiklik zamanı |
| `MODULLER` | varchar | 30 | Geçerli olduğu modüller |

## BELGE_ONAY_TANIM_DETAY

Belge onay tanımının adımları

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `BLMASKODU` | bigint |  | Bağlı olduğu üst kaydın numarası |
| `TUTAR_BSL` | double precision |  | Başlangıç tutarı |
| `TUTAR_BTS` | double precision |  | Bitiş tutarı |
| `HESAP` | varchar | 6 | Hesap |
| `ONAY_KULLANICI_1_2` | varchar | 500 | Onay kullanıcı 1 2 |
| `ONAY_KULLANICI_2_1` | varchar | 500 | Onay kullanıcı 2 1 |
| `ONAY_KULLANICI_3_1` | varchar | 500 | Onay kullanıcı 3 1 |
| `ONAY_KULLANICI_3_2` | varchar | 500 | Onay kullanıcı 3 2 |
| `ONAY_SAYI_1` | integer |  | Onay sayısı 1 |
| `ONAY_SAYI_2` | integer |  | Onay sayısı 2 |
| `ONAY_SAYI_3` | integer |  | Onay sayısı 3 |
| `ONAY_KULLANICI_1_1` | varchar | 500 | Birinci onay adımının birinci kullanıcıları |
| `ONAY_KULLANICI_2_2` | varchar | 500 | İkinci onay adımının ikinci kullanıcıları |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLMASKODU` | [`BELGE_ONAY_TANIM`](#belge_onay_tanim) | BLKODU ile eşleşir * |

## BELGE_ONAY_HRK

Belge onay hareketleri

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `MODUL` | varchar | 30 | Modül |
| `BLMASKODU` | bigint |  | Bağlı olduğu üst kaydın numarası |
| `KAYIT_TARIHI` | timestamp |  | Kayıt zamanı |
| `KULLANICILAR` | varchar | 43 | Kullanabilen kullanıcılar |
| `DURUMU` | smallint |  | Durum |
| `DURUM_ACIKLAMA` | varchar | 200 | Durum açıklaması |
| `SEVIYE` | integer |  | Seviye |
| `ISLEMI_YAPAN` | varchar | 20 | İşlemi yapan |
| `DURUM_DEG_TARIHI` | timestamp |  | Durumun değiştiği tarih |
| `YETER_SAYISI` | integer |  | Yeterli onay sayısı |
| `MAIL_GONDERILDI` | smallint |  | E-postanın gönderilme durumu |
| `ARSIV` | smallint |  | Arşiv seçeneği |

## SATINALMA_ENTEGRASYON

Satınalma aktarım kayıtları

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `BLMASKODU` | bigint |  | Bağlı olduğu üst kaydın numarası |
| `MODUL_KODU` | varchar | 10 | Modül kodu |
| `KAYDEDEN` | varchar | 20 | Kaydı açan kullanıcı |
| `SILINDI` | smallint |  | Silindi mi? Raporda `SILINDI = 0` süzün |
| `BLSAKODU` | bigint |  | Bağlı kaydın numarası (`STOK_SIPARIS_LISTESI.BLKODU`) |
| `BLHRKODU` | bigint |  | Bağlı hareket satırının numarası |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLSAKODU` | [`STOK_SIPARIS_LISTESI`](02-stok-hareket.md#stok_siparis_listesi) | BLKODU ile eşleşir |
