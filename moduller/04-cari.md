# Cari Hesaplar Modülü

[← Ana sayfa](../README.md) · 15 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`CARI`](#cari) | Cari kartlar (müşteri ve tedarikçi) | 176 |
| [`CARIHR`](#carihr) | Cari hareketler (borç ve alacak) | 61 |
| [`CARI_ADRES`](#cari_adres) | Cari adresleri | 20 |
| [`CARI_YETKILI`](#cari_yetkili) | Carinin yetkili kişileri | 18 |
| [`CARI_NOTLAR`](#cari_notlar) | Cari notları | 11 |
| [`CARI_DOVIZ`](#cari_doviz) | Carinin çalıştığı dövizler | 15 |
| [`CARI_YASL_DONEM`](#cari_yasl_donem) | Cari yaşlandırma dönemleri | 27 |
| [`CARI_MANUEL_YASLANDIRMA`](#cari_manuel_yaslandirma) | Elle yapılan borç alacak eşleştirmeleri | 7 |
| [`CARIHR_VALOR`](#carihr_valor) | Cari hareketlerin valör bilgileri | 10 |
| [`CARI_PAZ_HEDEF`](#cari_paz_hedef) | Pazarlama (satış) hedefleri | 58 |
| [`CARI_EK_KESINTILER`](#cari_ek_kesintiler) | Cariye özel ek kesintiler | 5 |
| [`CARI_SERVIS`](#cari_servis) | Carinin servis bilgileri | 8 |
| [`CARI_ZINCIR_PAZARLAMA`](#cari_zincir_pazarlama) | Zincir pazarlama kayıtları | 4 |
| [`TAKSITHR`](#taksithr) | Taksit hareketleri | 14 |
| [`TASIYICI`](#tasiyici) | Taşıyıcı firmalar | 6 |

## CARI

Cari kartlar (müşteri ve tedarikçi)

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `CARIKODU` | varchar | 30 | Cari kodu |
| `GRUBU` | varchar | 35 | Ana grup |
| `ARA_GRUBU` | varchar | 35 | Ara grup |
| `ALT_GRUBU` | varchar | 35 | Alt grup |
| `OZEL_KODU1` | varchar | 20 | Özel kod 1 |
| `OZEL_KODU2` | varchar | 20 | Özel kod 2 |
| `OZEL_KODU3` | varchar | 20 | Özel kod 3 |
| `KAYIT_TARIHI` | timestamp |  | Kayıt zamanı |
| `ADI` | varchar | 50 | Ad |
| `SOYADI` | varchar | 50 | Soyad |
| `TICARI_UNVANI` | varchar | 250 | Ticari unvan |
| `VERGI_DAIRESI` | varchar | 250 | Vergi dairesi |
| `VERGI_NO` | varchar | 20 | Vergi numarası |
| `ISKONTO` | smallint |  | İskonto |
| `ISKONTO_ORAN` | double precision |  | İskonto oranı |
| `TEL1` | varchar | 20 | Telefon 1 |
| `TEL2` | varchar | 20 | Telefon 2 |
| `EV_TEL` | varchar | 20 | Ev telefonu |
| `CEP_TEL` | varchar | 20 | Cep telefonu |
| `FAKS` | varchar | 20 | Faks |
| `E_MAIL` | varchar | 60 | E-posta |
| `WEB` | varchar | 100 | Web adresi |
| `DOVIZ_KULLAN` | smallint |  | Döviz kullanılıyor mu? |
| `DOVIZ_BIRIMI` | varchar | 6 | Döviz birimi |
| `KREDI_LIMIT_UYARI` | smallint |  | Kredi limiti uyarısı |
| `KREDI_LIMITI_CEKSENET` | smallint |  | Çek ve senet kredi limiti |
| `VADE_KULLAN` | smallint |  | Vade kullanılıyor mu? |
| `VADE_GUN` | smallint |  | Vade gün sayısı |
| `VADE_AY` | smallint |  | Vade, ay olarak |
| `VADE_ORANI` | double precision |  | Vade oranı |
| `PAZARLAMA_KULLAN` | smallint |  | Satış primi kullanılıyor mu? |
| `PAZARLAMA_ORAN_URUN` | double precision |  | Ürün satış primi oranı |
| `PAZARLAMA_ORAN_ISCILIK` | double precision |  | İşçilik primi oranı |
| `MUHKODU_ALIS` | varchar | 30 | Alış muhasebe hesap kodu |
| `MUHKODU_SATIS` | varchar | 30 | Satış muhasebe hesap kodu |
| `ADRESI_1` | varchar | 250 | Adres 1 |
| `ILI_1` | varchar | 25 | İl 1 |
| `ILCESI_1` | varchar | 25 | İlçe 1 |
| `KEFIL_ADISOYADI` | varchar | 101 | Kefilin adı ve soyadı |
| `KEFIL_TEL1` | varchar | 20 | Kefil telefonu 1 |
| `KEFIL_TEL2` | varchar | 20 | Kefil telefonu 2 |
| `KEFIL_ADRES` | varchar | 250 | Kefil adresi |
| `ADRESI_2` | varchar | 250 | Adres 2 |
| `ILI_2` | varchar | 25 | İl 2 |
| `ILCESI_2` | varchar | 25 | İlçe 2 |
| `STOK_FIYATI` | smallint |  | Carinin kullandığı satış fiyatı numarası |
| `YASLANDIRMA_GRUBU` | smallint |  | Yaşlandırma grubu |
| `RISKLI_MUSTERI` | smallint |  | Riskli müşteri mi? |
| `RISK_NOTU` | varchar | 300 | Risk notu |
| `BABA_ADI` | varchar | 20 | Baba adı |
| `ANA_ADI` | varchar | 20 | Ana adı |
| `DOGUM_YERI` | varchar | 25 | Doğum yeri |
| `DOGUM_TARIHI` | timestamp |  | Doğum tarihi |
| `TC_KIMLIK_NO` | varchar | 11 | T.C. kimlik numarası |
| `MEDENI_HALI` | varchar | 15 | Medeni hâl |
| `ILI` | varchar | 25 | İl |
| `ILCESI` | varchar | 25 | İlçe |
| `SERI_NO` | varchar | 10 | Seri numarası |
| `SIRA_NO` | varchar | 10 | Sıra numarası |
| `UYRUGU` | varchar | 20 | Uyruk |
| `CINSIYETI` | smallint |  | Cinsiyet |
| `KAYDEDEN` | varchar | 20 | Kaydı açan kullanıcı |
| `DEGISTIREN` | varchar | 20 | Son değiştiren kullanıcı |
| `DEGISTIRME_TARIHI` | timestamp |  | Son değişiklik zamanı |
| `SILINDI` | smallint |  | Silindi mi? Raporda `SILINDI = 0` süzün |
| `BANKA_ADI_1` | varchar | 25 | Banka adı 1 |
| `BANKA_HESNO_1` | varchar | 25 | Banka hesap numarası 1 |
| `BANKA_ADI_2` | varchar | 25 | Banka adı 2 |
| `BANKA_HESNO_2` | varchar | 25 | Banka hesap numarası 2 |
| `NOT_1` | varchar | 60 | Not 1 |
| `NOT_2` | varchar | 60 | Not 2 |
| `NOT_3` | varchar | 60 | Not 3 |
| `BONUS_TANIMI` | varchar | 20 | Bonus tanımı |
| `OZEL_TARIH` | timestamp |  | Özel tarih |
| `AKTIF` | smallint |  | Aktif mi? (1 aktif, 0 pasif) |
| `SEKTOR` | varchar | 50 | Sektör |
| `BLKAMPANYAKODU` | bigint |  | Bağlı kaydın numarası (`KAMPANYA.BLKODU`) |
| `TOPLAMALISVERIS` | double precision |  | Toplam alışveriş |
| `TOPLAMPUAN` | double precision |  | Toplam puan |
| `ROTAKODU` | varchar | 50 | Rota kodu |
| `SUBE_KODU` | varchar | 30 | Şube kodu |
| `ULKESI_1` | varchar | 25 | Ülke 1 |
| `ULKESI_2` | varchar | 25 | Ülke 2 |
| `BANKA_1_SUBE_ADI` | varchar | 25 | Banka 1 şube adı |
| `BANKA_1_SUBE_KODU` | varchar | 10 | Banka 1 şube kodu |
| `BANKA_1_IBAN` | varchar | 40 | Banka 1 IBAN |
| `BANKA_1_SWIFT` | varchar | 25 | Banka 1 SWIFT kodu |
| `BANKA_2_SUBE_ADI` | varchar | 25 | Banka 2 şube adı |
| `BANKA_2_SUBE_KODU` | varchar | 10 | Banka 2 şube kodu |
| `BANKA_2_IBAN` | varchar | 40 | Banka 2 IBAN |
| `BANKA_2_SWIFT` | varchar | 25 | Banka 2 SWIFT kodu |
| `ISK1_KULLAN` | smallint |  | İskonto 1 kullanılıyor mu? |
| `ISK1_ORAN` | double precision |  | İskonto 1 oranı |
| `ISK2_KULLAN` | smallint |  | İskonto 2 kullanılıyor mu? |
| `ISK2_ORAN` | double precision |  | İskonto 2 oranı |
| `ISK3_KULLAN` | smallint |  | İskonto 3 kullanılıyor mu? |
| `ISK3_ORAN` | double precision |  | İskonto 3 oranı |
| `ADRESI_FATURA` | varchar | 250 | Fatura adresi |
| `ILI_FATURA` | varchar | 25 | Fatura ili |
| `ILCESI_FATURA` | varchar | 25 | Fatura ilçesi |
| `ULKESI_FATURA` | varchar | 25 | Fatura ülkesi |
| `ADI_SOYADI` | varchar | 101 | Ad ve soyad |
| `EFATURA_KULLAN` | smallint |  | e-Fatura kullanılıyor mu? |
| `ROTA_GRUBU` | varchar | 20 | Rota grubu |
| `ROTA_SIRASI` | integer |  | Rota sırası |
| `OFFLINE_DURUM` | smallint |  | Çevrimdışı eşitleme durumu |
| `SOURCE_APP` | varchar | 20 | Kaydı oluşturan uygulama |
| `EFATURA_SENARYO` | smallint |  | e-Fatura senaryosu (1 temel, 2 ticari) |
| `UYARI_METNI` | blob |  | Uyarı metni |
| `EFATURA_ADR_CADDE` | varchar | 30 | e-Fatura adresi, cadde |
| `EFATURA_ADR_KOY` | varchar | 30 | e-Fatura adresi, köy |
| `EFATURA_ADR_BINAADI` | varchar | 30 | e-Fatura adresi, bina adı |
| `EFATURA_ADR_DISNO` | varchar | 10 | e-Fatura adresi, dış kapı numarası |
| `EFATURA_ADR_ICNO` | varchar | 10 | e-Fatura adresi, iç kapı numarası |
| `EFATURA_ADR_PKODU` | varchar | 10 | e-Fatura adresi, posta kodu |
| `TAKSITLI_MUSTERI` | smallint |  | Taksitli müşteri mi? |
| `EFATURA_ADR_MAHALLE` | varchar | 30 | e-Fatura adresi, mahalle |
| `EFATURA_ADR_BLOKADI` | varchar | 30 | e-Fatura adresi, blok adı |
| `EFATURA_GONDTIPI` | smallint |  | e-Fatura gönderim tipi |
| `EFATURA_HESAP` | smallint |  | e-Fatura hesabı |
| `OFFLINE_GUID` | varchar | 40 | Çevrimdışı eşitleme kimliği |
| `EFATURA_POSTA_KUTUSU` | varchar | 100 | e-Fatura posta kutusu etiketi |
| `EIRSALIYE_POSTA_KUTUSU` | varchar | 100 | e-İrsaliye posta kutusu etiketi |
| `EIRSALIYE_KULLAN` | smallint |  | e-İrsaliye kullanılıyor mu? |
| `EMUSTAHSIL_KULLAN` | smallint |  | e-Müstahsil kullanılıyor mu? |
| `KAMU_KURUMU` | smallint |  | Kamu kurumu mu? |
| `PASIFLIK_TARIHI` | timestamp |  | Pasife alındığı tarih |
| `POSTA_KODU_FATURA` | varchar | 10 | Fatura adresinin posta kodu |
| `POSTA_KODU_1` | varchar | 10 | Posta kodu 1 |
| `POSTA_KODU_2` | varchar | 10 | Posta kodu 2 |
| `ICQ` | varchar | 20 | ICQ numarası |
| `K_KARTI1` | varchar | 40 | Birinci kredi kartı bilgisi |
| `K_KARTI2` | varchar | 40 | İkinci kredi kartı bilgisi |
| `HUVIYET_NO` | varchar | 20 | Kimlik belgesi numarası |
| `HUVIYET_TURU` | varchar | 20 | Kimlik belgesi türü |
| `DINI` | varchar | 15 | Dini |
| `CILTNO` | varchar | 10 | Nüfus cilt numarası |
| `AILE_SIRA_NO` | varchar | 10 | Nüfus aile sıra numarası |
| `NUFUS_DAIRESI` | varchar | 20 | Kimliği veren nüfus dairesi |
| `VERILIS_NEDENI` | varchar | 20 | Kimliğin veriliş nedeni |
| `MAHKOY` | varchar | 20 | Mahalle veya köy |
| `GARSON` | smallint |  | Garson olma seçeneği |
| `PDASIFRE` | varchar | 10 | El terminali şifresi |
| `WEB_USER_NAME` | varchar | 50 | Web kullanıcı adı |
| `WEB_USER_PASSW` | varchar | 32 | Web kullanıcı şifresi |
| `PDA_ENTEGRASYON` | varchar | 50 | El terminali entegrasyon bilgisi |
| `PAZ_BLCRKODU` | bigint |  | Pazarlamacının cari kayıt numarası |
| `SERVIS_PERSONELI` | smallint |  | Servis personeli olma seçeneği |
| `POTANSIYELMUSTERIDURUMU` | smallint |  | Potansiyel müşteri durumu |
| `POTANSIYELMUSTERIKAYNAGI` | smallint |  | Potansiyel müşterinin kaynağı |
| `YILLIKKAZANC` | double precision |  | Yıllık kazanç |
| `CALISANSAYISI` | smallint |  | Çalışan sayısı |
| `RATING` | smallint |  | Değerlendirme derecesi |
| `USTPAZ_BLKODU` | bigint |  | Üst pazarlamacının cari kayıt numarası |
| `USTPAZ_BAGTARIHI` | timestamp |  | Üst pazarlamacıya bağlanma tarihi |
| `KAN_GRUBU` | varchar | 10 | Kan grubu |
| `ZP_UYE_PRIMI_VERILDI` | smallint |  | Zincir pazarlama üye priminin verilme durumu |
| `OFFLINEBLCRKODU` | bigint |  | Çevrim dışı çalışmadaki kayıt numarası |
| `KAREKOD_TRSALAN` | varchar | 32 | Karekod transfer alanı |
| `ALICI_GRUBU` | smallint |  | Alıcı grubu |
| `KONUM1_LAT` | varchar | 20 | Konumun enlemi |
| `KONUM1_LNG` | varchar | 20 | Konumun boylamı |
| `EFATURA_ADR_ID` | varchar | 10 | e-Fatura adres numarası |
| `ROTA_ARALIK` | integer |  | Rota aralığı |
| `PAZARLAMACI_USER` | varchar | 20 | Pazarlamacının kullanıcı adı |
| `KEFIL_TCNO` | varchar | 11 | Kefilin T.C. kimlik numarası |
| `RAPOR_RENGI` | integer |  | Rapordaki rengi |
| `EFATURA_GERCEK_KISI` | smallint |  | e-Fatura için gerçek kişi seçeneği |
| `AFT_EK_KESINTI_KULLAN` | smallint |  | Alış faturasında ek kesinti kullanma seçeneği |
| `PAZ_HEDEF_TIPI` | smallint |  | Pazarlamacı hedef tipi |
| `SEVK_ADRESI_FATURADAN_AL` | smallint |  | Sevk adresini faturadan alma seçeneği |
| `FINCLOUDY_ID` | integer |  | FinCloudy kayıt numarası |
| `ZODEME_YONTEMI` | smallint |  | Açıklaması bilinmiyor |
| `ZODEME_TURU` | smallint |  | Açıklaması bilinmiyor |
| `ZODEME_KISMI_ORANI` | double precision |  | Açıklaması bilinmiyor |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLKAMPANYAKODU` | [`KAMPANYA`](03-fiyat.md#kampanya) | BLKODU ile eşleşir |

## CARIHR

Cari hareketler (borç ve alacak)

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `BLCRKODU` | bigint |  | Bağlı kaydın numarası (`CARI.BLKODU`) |
| `OZEL_KODU` | varchar | 20 | Özel kod |
| `EVRAK_NO` | varchar | 20 | Evrak numarası |
| `TARIHI` | timestamp |  | Tarih |
| `VADESI` | timestamp |  | Vade tarihi |
| `MUH_DURUM` | smallint |  | Muhasebe durumu |
| `MUH_HESKODU` | varchar | 30 | Muhasebe hesap kodu |
| `DOVIZ_KULLAN` | smallint |  | Döviz kullanılıyor mu? |
| `DOVIZ_ALIS` | double precision |  | Belge anındaki alış kuru |
| `DOVIZ_SATIS` | double precision |  | Belge anındaki satış kuru |
| `KPBDVZ` | smallint |  | Belge yerel parayla mı dövizle mi işlendi |
| `DOVIZ_BIRIMI` | varchar | 4 | Döviz birimi |
| `DOVIZ_HES_ISLE` | smallint |  | Döviz hesabına işlensin mi? |
| `ACIKLAMA` | varchar | 100 | Açıklama |
| `KASA_ADI` | varchar | 20 | Kasa adı |
| `BANKA_ADI` | varchar | 70 | Banka adı |
| `KKARTI_DETAY` | varchar | 25 | Kredi kartı ayrıntısı |
| `ENTEGRASYON` | varchar | 30 | Hareketi oluşturan modülün bağlantı bilgisi |
| `KPB_BTUT` | double precision |  | Borç tutarı (yerel para) |
| `KPB_ATUT` | double precision |  | Alacak tutarı (yerel para) |
| `DVZ_BTUT` | double precision |  | Borç tutarı (döviz) |
| `DVZ_ATUT` | double precision |  | Alacak tutarı (döviz) |
| `SILINDI` | smallint |  | Silindi mi? Raporda `SILINDI = 0` süzün |
| `KAYDEDEN` | varchar | 20 | Kaydı açan kullanıcı |
| `DEGISTIREN` | varchar | 20 | Son değiştiren kullanıcı |
| `DEGISTIRME_TARIHI` | timestamp |  | Son değişiklik zamanı |
| `ISLEM_TURU` | smallint |  | Hareketin kaynağı (9 fatura, 3 banka, 7 ve 8 çek ve senet, 1 elle giriş veya açılış; kurulumunuzda kontrol edin) |
| `BLBNHSKODU` | bigint |  | Bağlı kaydın numarası (`BANKA_HESAP.BLKODU`) |
| `POS_DETAY` | varchar | 25 | POS ayrıntısı |
| `CEK_ODENDI` | smallint |  | Çek ödendi mi? |
| `GM_ENTEGRASYON` | smallint |  | Genel muhasebeye aktarım bilgisi |
| `PROVIZYON_TUTARI` | double precision |  | Provizyon tutarı |
| `MAKBUZNO` | varchar | 30 | Makbuz numarası |
| `FATURA_DURUMU` | smallint |  | Fatura durumu |
| `BONUS_MIKTARI` | smallint |  | Bonus miktarı |
| `BANKA_ISLEM_UCRETI` | double precision |  | Banka işlem ücreti |
| `DVZ_BTUT2` | double precision |  | Borç tutarı 2 (döviz) |
| `DVZ_ATUT2` | double precision |  | Alacak tutarı 2 (döviz) |
| `DOVIZ_SATIS2` | double precision |  | Belge anındaki satış kuru 2 |
| `DOVIZ_ALIS2` | double precision |  | Belge anındaki alış kuru 2 |
| `DOVIZ_BIRIMI2` | varchar | 4 | Döviz birimi 2 |
| `POS_VADE_TARIHI` | timestamp |  | POS vade tarihi |
| `KP_DEVIR` | smallint |  | Devir kaydı mı? |
| `SUBE_KODU` | varchar | 30 | Şube kodu |
| `TAKSIT_SAYISI` | smallint |  | Taksit sayısı |
| `OFFLINE_DURUM` | smallint |  | Çevrimdışı eşitleme durumu |
| `SOURCE_APP` | varchar | 20 | Kaydı oluşturan uygulama |
| `KAYIT_TARIHI` | timestamp |  | Kayıt zamanı |
| `OZEL_KODU2` | varchar | 20 | Özel kod 2 |
| `EDF_BELGE_TURU` | varchar | 30 | e-Defter belge türü |
| `EDF_BELGE_TURU_DIG` | varchar | 30 | e-Defter diğer belge türü açıklaması |
| `OFFLINE_GUID` | varchar | 40 | Çevrimdışı eşitleme kimliği |
| `BLITHALATKODU` | bigint |  | Bağlı kaydın numarası (`ITHALAT.BLKODU`) |
| `BLTRANSFERKODU` | bigint |  | Transferdeki karşı hareketin numarası |
| `TEMINAT_BLKODU` | bigint |  | Teminat kaydının numarası |
| `KK_VADE_ERTELEME` | smallint |  | Kredi kartı vade erteleme |
| `ENT_GRUBU` | varchar | 35 | Entegrasyon grubu |
| `ENT_ARA_GRUBU` | varchar | 35 | Entegrasyon ara grubu |
| `ENT_ALT_GRUBU` | varchar | 35 | Entegrasyon alt grubu |
| `FIN_TRANSEFER_BLKODU` | bigint |  | Finans transferi kaydının numarası |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLCRKODU` | [`CARI`](#cari) | BLKODU ile eşleşir |
| `BLBNHSKODU` | [`BANKA_HESAP`](10-kasa-banka.md#banka_hesap) | BLKODU ile eşleşir |
| `BLITHALATKODU` | [`ITHALAT`](14-ithalat.md#ithalat) | BLKODU ile eşleşir |

## CARI_ADRES

Cari adresleri

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `BLMASKODU` | bigint |  | Bağlı olduğu üst kaydın numarası |
| `TANIMI` | varchar | 30 | Tanım |
| `YETKILI` | varchar | 101 | Yetkili kişi |
| `ADRESI` | varchar | 250 | Adres |
| `ULKESI` | varchar | 25 | Ülke |
| `ILI` | varchar | 25 | İl |
| `ILCESI` | varchar | 25 | İlçe |
| `TEL` | varchar | 20 | Telefon |
| `ACIKLAMA` | varchar | 250 | Açıklama |
| `EFATURA_POSTA_KUTUSU` | varchar | 100 | e-Fatura posta kutusu etiketi |
| `KAYDEDEN` | varchar | 20 | Kaydı açan kullanıcı |
| `DEGISTIREN` | varchar | 20 | Son değiştiren kullanıcı |
| `KAYIT_TARIHI` | timestamp |  | Kayıt zamanı |
| `DEGISTIRME_TARIHI` | timestamp |  | Son değişiklik zamanı |
| `OZEL_KODU1` | varchar | 20 | Özel kod 1 |
| `EIRSALIYE_POSTA_KUTUSU` | varchar | 100 | e-İrsaliye posta kutusu etiketi |
| `POSTA_KODU` | varchar | 10 | Posta kodu |
| `OFFLINE_GUID` | varchar | 40 | Çevrimdışı eşitleme kimliği |
| `OFFLINE_DURUM` | smallint |  | Çevrimdışı eşitleme durumu |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLMASKODU` | [`CARI`](#cari) | BLKODU ile eşleşir * |

## CARI_YETKILI

Carinin yetkili kişileri

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `BLMASKODU` | bigint |  | Bağlı olduğu üst kaydın numarası |
| `KODU` | varchar | 30 | Kod |
| `ADI` | varchar | 50 | Ad |
| `SOYADI` | varchar | 50 | Soyad |
| `GOREVI` | varchar | 30 | Görev |
| `DAHILI_NO` | varchar | 20 | Dahili numara |
| `E_MAIL` | varchar | 60 | E-posta |
| `DOGUM_TARIHI` | timestamp |  | Doğum tarihi |
| `DEPARTMANI` | varchar | 30 | Departman |
| `OFFLINE_GUID` | varchar | 40 | Çevrimdışı eşitleme kimliği |
| `OFFLINE_DURUM` | smallint |  | Çevrimdışı eşitleme durumu |
| `AKTIF` | smallint |  | Aktif mi? (1 aktif, 0 pasif) |
| `CINSIYET` | smallint |  | Cinsiyet |
| `CEP_TELEFONU` | varchar | 20 | Cep telefonu |
| `SMS_GONDER` | smallint |  | SMS gönderme seçeneği |
| `WEB_USER_NAME` | varchar | 50 | Web kullanıcı adı |
| `WEB_USER_PASSW` | varchar | 32 | Web kullanıcı şifresi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLMASKODU` | [`CARI`](#cari) | BLKODU ile eşleşir * |

## CARI_NOTLAR

Cari notları

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `BLMASKODU` | bigint |  | Bağlı olduğu üst kaydın numarası |
| `TARIHI` | timestamp |  | Tarih |
| `KODU` | varchar | 15 | Kod |
| `ACIKLAMA` | varchar | 1000 | Açıklama |
| `KAYDEDEN` | varchar | 20 | Kaydı açan kullanıcı |
| `DEGISTIREN` | varchar | 20 | Son değiştiren kullanıcı |
| `DEGISTIRME_TARIHI` | timestamp |  | Son değişiklik zamanı |
| `KAYIT_TARIHI` | timestamp |  | Kayıt zamanı |
| `OFFLINE_GUID` | varchar | 40 | Çevrimdışı eşitleme kimliği |
| `OFFLINE_DURUM` | smallint |  | Çevrimdışı eşitleme durumu |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLMASKODU` | [`CARI`](#cari) | BLKODU ile eşleşir * |

## CARI_DOVIZ

Carinin çalıştığı dövizler

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `BLCRKODU` | bigint |  | Bağlı kaydın numarası (`CARI.BLKODU`) |
| `KREDI_LIMITI` | double precision |  | Kredi limiti |
| `DOVIZ_BIRIMI` | varchar | 4 | Döviz birimi |
| `LIMIT_CEK_CIRO` | double precision |  | Ciro çeki limiti |
| `LIMIT_SENET_CIRO` | double precision |  | Ciro senedi limiti |
| `LIMIT_IRSALIYE` | double precision |  | İrsaliye limiti |
| `LIMIT_SIPARIS` | double precision |  | Sipariş limiti |
| `OFFLINE_GUID` | varchar | 40 | Çevrimdışı eşitleme kimliği |
| `OFFLINE_DURUM` | smallint |  | Çevrimdışı eşitleme durumu |
| `LIMIT_ACIK_HESAP` | double precision |  | Açık hesap limiti |
| `LIMIT_CEK_KENDI` | double precision |  | Kendi çeki için limit |
| `LIMIT_SENET_KENDI` | double precision |  | Kendi senedi için limit |
| `LIMIT_YASLANDIRMA` | double precision |  | Yaşlandırma limiti |
| `EK_GUN_YASLANDIRMA` | integer |  | Yaşlandırmada ek gün |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLCRKODU` | [`CARI`](#cari) | BLKODU ile eşleşir |

## CARI_YASL_DONEM

Cari yaşlandırma dönemleri

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BTS_TARIHI1` | timestamp |  | Bitiş tarihi 1 |
| `BSL_TARIHI2` | timestamp |  | Başlangıç tarihi 2 |
| `BTS_TARIHI2` | timestamp |  | Bitiş tarihi 2 |
| `BSL_TARIHI3` | timestamp |  | Başlangıç tarihi 3 |
| `BTS_TARIHI3` | timestamp |  | Bitiş tarihi 3 |
| `BSL_TARIHI4` | timestamp |  | Başlangıç tarihi 4 |
| `BTS_TARIHI4` | timestamp |  | Bitiş tarihi 4 |
| `BSL_TARIHI5` | timestamp |  | Başlangıç tarihi 5 |
| `BTS_TARIHI5` | timestamp |  | Bitiş tarihi 5 |
| `BSL_TARIHI6` | timestamp |  | Başlangıç tarihi 6 |
| `BTS_TARIHI6` | timestamp |  | Bitiş tarihi 6 |
| `BSL_TARIHI7` | timestamp |  | Başlangıç tarihi 7 |
| `BTS_TARIHI7` | timestamp |  | Bitiş tarihi 7 |
| `BSL_TARIHI8` | timestamp |  | Başlangıç tarihi 8 |
| `BTS_TARIHI8` | timestamp |  | Bitiş tarihi 8 |
| `BSL_TARIHI9` | timestamp |  | Başlangıç tarihi 9 |
| `BTS_TARIHI9` | timestamp |  | Bitiş tarihi 9 |
| `BSL_TARIHI10` | timestamp |  | Başlangıç tarihi 10 |
| `BTS_TARIHI10` | timestamp |  | Bitiş tarihi 10 |
| `USERID` | bigint |  | Kullanıcının numarası |
| `BSL_TARIHI11` | timestamp |  | 11. dönemin başlangıcı |
| `BTS_TARIHI11` | timestamp |  | 11. dönemin bitişi |
| `BSL_TARIHI12` | timestamp |  | 12. dönemin başlangıcı |
| `BTS_TARIHI12` | timestamp |  | 12. dönemin bitişi |
| `BSL_TARIHI13` | timestamp |  | 13. dönemin başlangıcı |
| `BTS_TARIHI13` | timestamp |  | 13. dönemin bitişi |
| `BSL_TARIHI14` | timestamp |  | 14. dönemin başlangıcı |

## CARI_MANUEL_YASLANDIRMA

Elle yapılan borç alacak eşleştirmeleri

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `BLCRKODU` | bigint |  | Bağlı kaydın numarası (`CARI.BLKODU`) |
| `TUTAR` | double precision |  | Tutar |
| `KAYDEDEN` | varchar | 20 | Kaydı açan kullanıcı |
| `BLBRCKODU` | bigint |  | Bağlı kaydın numarası (`CARIHR.BLKODU`) |
| `BLALCKODU` | bigint |  | Bağlı kaydın numarası (`CARIHR.BLKODU`) |
| `KAPATMA_TARIHI` | timestamp |  | Kapatma tarihi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLCRKODU` | [`CARI`](#cari) | BLKODU ile eşleşir |
| `BLBRCKODU` | [`CARIHR`](#carihr) | BLKODU ile eşleşir * |
| `BLALCKODU` | [`CARIHR`](#carihr) | BLKODU ile eşleşir * |

## CARIHR_VALOR

Cari hareketlerin valör bilgileri

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `BLCRKODU` | bigint |  | Bağlı kaydın numarası (`CARI.BLKODU`) |
| `KPBDVZ` | smallint |  | Belge yerel parayla mı dövizle mi işlendi |
| `DOVIZ_BIRIMI` | varchar | 4 | Döviz birimi |
| `BRC_TUTARI` | double precision |  | Borç tutarı |
| `ALC_TUTARI` | double precision |  | Alacak tutarı |
| `BRC_ISLEM_TARIHI` | timestamp |  | Borcun işlem tarihi |
| `BRC_VADE_TARIHI` | timestamp |  | Borcun vade tarihi |
| `ALC_ISLEM_TARIHI` | timestamp |  | Alacağın işlem tarihi |
| `ALC_VADE_TARIHI` | timestamp |  | Alacağın vade tarihi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLCRKODU` | [`CARI`](#cari) | BLKODU ile eşleşir |

## CARI_PAZ_HEDEF

Pazarlama (satış) hedefleri

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `BLCRKODU` | bigint |  | Bağlı kaydın numarası (`CARI.BLKODU`) |
| `HESAP` | varchar | 6 | Hesap |
| `VALUE_1` | double precision |  | 1. hedef değeri |
| `VALUE_2` | double precision |  | 2. hedef değeri |
| `VALUE_3` | double precision |  | 3. hedef değeri |
| `VALUE_4` | double precision |  | 4. hedef değeri |
| `VALUE_5` | double precision |  | 5. hedef değeri |
| `VALUE_6` | double precision |  | 6. hedef değeri |
| `VALUE_7` | double precision |  | 7. hedef değeri |
| `VALUE_8` | double precision |  | 8. hedef değeri |
| `VALUE_9` | double precision |  | 9. hedef değeri |
| `VALUE_10` | double precision |  | 10. hedef değeri |
| `VALUE_11` | double precision |  | 11. hedef değeri |
| `VALUE_12` | double precision |  | 12. hedef değeri |
| `VALUE_13` | double precision |  | 13. hedef değeri |
| `VALUE_14` | double precision |  | 14. hedef değeri |
| `VALUE_15` | double precision |  | 15. hedef değeri |
| `VALUE_16` | double precision |  | 16. hedef değeri |
| `VALUE_17` | double precision |  | 17. hedef değeri |
| `VALUE_18` | double precision |  | 18. hedef değeri |
| `VALUE_19` | double precision |  | 19. hedef değeri |
| `VALUE_20` | double precision |  | 20. hedef değeri |
| `VALUE_21` | double precision |  | 21. hedef değeri |
| `VALUE_22` | double precision |  | 22. hedef değeri |
| `VALUE_23` | double precision |  | 23. hedef değeri |
| `VALUE_24` | double precision |  | 24. hedef değeri |
| `VALUE_25` | double precision |  | 25. hedef değeri |
| `VALUE_26` | double precision |  | 26. hedef değeri |
| `VALUE_27` | double precision |  | 27. hedef değeri |
| `VALUE_28` | double precision |  | 28. hedef değeri |
| `VALUE_29` | double precision |  | 29. hedef değeri |
| `VALUE_30` | double precision |  | 30. hedef değeri |
| `VALUE_31` | double precision |  | 31. hedef değeri |
| `VALUE_32` | double precision |  | 32. hedef değeri |
| `VALUE_33` | double precision |  | 33. hedef değeri |
| `VALUE_34` | double precision |  | 34. hedef değeri |
| `VALUE_35` | double precision |  | 35. hedef değeri |
| `VALUE_36` | double precision |  | 36. hedef değeri |
| `VALUE_37` | double precision |  | 37. hedef değeri |
| `VALUE_38` | double precision |  | 38. hedef değeri |
| `VALUE_39` | double precision |  | 39. hedef değeri |
| `VALUE_40` | double precision |  | 40. hedef değeri |
| `VALUE_41` | double precision |  | 41. hedef değeri |
| `VALUE_42` | double precision |  | 42. hedef değeri |
| `VALUE_43` | double precision |  | 43. hedef değeri |
| `VALUE_44` | double precision |  | 44. hedef değeri |
| `VALUE_45` | double precision |  | 45. hedef değeri |
| `VALUE_46` | double precision |  | 46. hedef değeri |
| `VALUE_47` | double precision |  | 47. hedef değeri |
| `VALUE_48` | double precision |  | 48. hedef değeri |
| `VALUE_49` | double precision |  | 49. hedef değeri |
| `VALUE_50` | double precision |  | 50. hedef değeri |
| `VALUE_51` | double precision |  | 51. hedef değeri |
| `VALUE_52` | double precision |  | 52. hedef değeri |
| `VALUE_53` | double precision |  | 53. hedef değeri |
| `VALUE_54` | double precision |  | 54. hedef değeri |
| `VALUE_55` | double precision |  | 55. hedef değeri |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLCRKODU` | [`CARI`](#cari) | BLKODU ile eşleşir |

## CARI_EK_KESINTILER

Cariye özel ek kesintiler

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `BLMASKODU` | bigint |  | Bağlı olduğu üst kaydın numarası |
| `KESINTI_ORANI` | double precision |  | Kesinti oranı |
| `KESINTI_SABIT_TUTAR` | double precision |  | Sabit kesinti tutarı |
| `BLTNMKODU` | bigint |  | Bağlı kaydın numarası (`FATURA_KESINTI_TANIM.BLKODU`) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLMASKODU` | [`CARI`](#cari) | BLKODU ile eşleşir * |
| `BLTNMKODU` | [`FATURA_KESINTI_TANIM`](06-fatura.md#fatura_kesinti_tanim) | BLKODU ile eşleşir * |

## CARI_SERVIS

Carinin servis bilgileri

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `BLCRKODU` | bigint |  | Bağlı kaydın numarası (`CARI.BLKODU`) |
| `AKTIF` | smallint |  | Aktif mi? (1 aktif, 0 pasif) |
| `URUN_ADI` | varchar | 250 | Ürün adı |
| `MARKASI` | varchar | 50 | Marka |
| `MODELI` | varchar | 50 | Model |
| `SERI_NO` | varchar | 100 | Seri numarası |
| `BLSTKODU` | bigint |  | Bağlı kaydın numarası (`STOK.BLKODU`) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLCRKODU` | [`CARI`](#cari) | BLKODU ile eşleşir |
| `BLSTKODU` | [`STOK`](01-stok-kart.md#stok) | BLKODU ile eşleşir |

## CARI_ZINCIR_PAZARLAMA

Zincir pazarlama kayıtları

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `SIRA_NO` | integer |  | Sıra numarası |
| `PRIM_ORANI` | double precision |  | Prim oranı |
| `UYELIK_UCRETI` | double precision |  | Üyelik ücreti |

## TAKSITHR

Taksit hareketleri

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `TARIH` | timestamp |  | Tarih |
| `VADE` | timestamp |  | Vade |
| `DOVIZ_BIRIMI` | varchar | 4 | Döviz birimi |
| `TUTAR` | double precision |  | Tutar |
| `ACIKLAMA` | varchar | 100 | Açıklama |
| `BAGKODU` | bigint |  | Bağlantı kodu |
| `BLCRKODU` | bigint |  | Bağlı kaydın numarası (`CARI.BLKODU`) |
| `ISLEMTURU` | smallint |  | İşlem türü |
| `IPTAL` | smallint |  | İptal edildi mi? |
| `FAIZISLET` | smallint |  | Faiz işletme seçeneği |
| `ODEDI` | smallint |  | Ödenme durumu |
| `BLCRHRKODU` | bigint |  | Bağlı kaydın numarası (`CARIHR.BLKODU`) |
| `ODEMETARIHI` | timestamp |  | Ödeme tarihi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLCRKODU` | [`CARI`](#cari) | BLKODU ile eşleşir |
| `BLCRHRKODU` | [`CARIHR`](#carihr) | BLKODU ile eşleşir * |

## TASIYICI

Taşıyıcı firmalar

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `TICARI_UNVANI` | varchar | 250 | Ticari unvan |
| `VERGI_NO` | varchar | 20 | Vergi numarası |
| `VARSAYILAN` | smallint |  | Varsayılan mı? |
| `OFFLINE_GUID` | varchar | 40 | Çevrimdışı eşitleme kimliği |
| `OFFLINE_DURUM` | smallint |  | Çevrimdışı eşitleme durumu |
