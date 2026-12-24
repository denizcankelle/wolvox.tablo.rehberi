# Cari Hesaplar Modülü

[← Ana sayfa](../README.md) · 15 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`CARI`](#cari) | Cari kartlar (müşteri ve tedarikçi) | 131 |
| [`CARIHR`](#carihr) | Cari hareketler (borç ve alacak) | 54 |
| [`CARI_ADRES`](#cari_adres) | Cari adresleri * | 20 |
| [`CARI_YETKILI`](#cari_yetkili) | Carinin yetkili kişileri * | 14 |
| [`CARI_NOTLAR`](#cari_notlar) | Cari notları * | 11 |
| [`CARI_DOVIZ`](#cari_doviz) | Carinin çalıştığı dövizler | 10 |
| [`CARI_YASL_DONEM`](#cari_yasl_donem) | Cari yaşlandırma dönemleri | 19 |
| [`CARI_MANUEL_YASLANDIRMA`](#cari_manuel_yaslandirma) | Elle yapılan borç alacak eşleştirmeleri * | 4 |
| [`CARIHR_VALOR`](#carihr_valor) | Cari hareketlerin valör bilgileri * | 4 |
| [`CARI_PAZ_HEDEF`](#cari_paz_hedef) | Pazarlama (satış) hedefleri * | 3 |
| [`CARI_EK_KESINTILER`](#cari_ek_kesintiler) | Cariye özel ek kesintiler * | 4 |
| [`CARI_SERVIS`](#cari_servis) | Carinin servis bilgileri * | 8 |
| [`CARI_ZINCIR_PAZARLAMA`](#cari_zincir_pazarlama) | Zincir pazarlama kayıtları * | 4 |
| [`TAKSITHR`](#taksithr) | Taksit hareketleri * | 10 |
| [`TASIYICI`](#tasiyici) | Taşıyıcı firmalar * | 6 |

## CARI

Cari kartlar (müşteri ve tedarikçi)

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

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
| `ADI_SOYADI` | varchar |  | Ad ve soyad |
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

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLKAMPANYAKODU` | [`KAMPANYA`](03-fiyat.md#kampanya) | BLKODU ile eşleşir |

## CARIHR

Cari hareketler (borç ve alacak)

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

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

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLCRKODU` | [`CARI`](#cari) | BLKODU ile eşleşir |
| `BLBNHSKODU` | [`BANKA_HESAP`](10-kasa-banka.md#banka_hesap) | BLKODU ile eşleşir |
| `BLITHALATKODU` | [`ITHALAT`](14-ithalat.md#ithalat) | BLKODU ile eşleşir |

## CARI_ADRES

Cari adresleri *

> Bu tablo tek kaynakta görüldü; adı ve alanları kendi kurulumunuzda kontrol edin.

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

Carinin yetkili kişileri *

> Bu tablo tek kaynakta görüldü; adı ve alanları kendi kurulumunuzda kontrol edin.

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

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

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLMASKODU` | [`CARI`](#cari) | BLKODU ile eşleşir * |

## CARI_NOTLAR

Cari notları *

> Bu tablo tek kaynakta görüldü; adı ve alanları kendi kurulumunuzda kontrol edin.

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

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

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

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLCRKODU` | [`CARI`](#cari) | BLKODU ile eşleşir |

## CARI_YASL_DONEM

Cari yaşlandırma dönemleri

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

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

## CARI_MANUEL_YASLANDIRMA

Elle yapılan borç alacak eşleştirmeleri *

> Bu tablo tek kaynakta görüldü; adı ve alanları kendi kurulumunuzda kontrol edin.

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `BLCRKODU` | bigint |  | Bağlı kaydın numarası (`CARI.BLKODU`) |
| `TUTAR` | double precision |  | Tutar |
| `KAYDEDEN` | varchar | 20 | Kaydı açan kullanıcı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLCRKODU` | [`CARI`](#cari) | BLKODU ile eşleşir |

## CARIHR_VALOR

Cari hareketlerin valör bilgileri *

> Bu tablo tek kaynakta görüldü; adı ve alanları kendi kurulumunuzda kontrol edin.

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `BLCRKODU` | bigint |  | Bağlı kaydın numarası (`CARI.BLKODU`) |
| `KPBDVZ` | smallint |  | Belge yerel parayla mı dövizle mi işlendi |
| `DOVIZ_BIRIMI` | varchar | 4 | Döviz birimi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLCRKODU` | [`CARI`](#cari) | BLKODU ile eşleşir |

## CARI_PAZ_HEDEF

Pazarlama (satış) hedefleri *

> Bu tablo tek kaynakta görüldü; adı ve alanları kendi kurulumunuzda kontrol edin.

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `BLCRKODU` | bigint |  | Bağlı kaydın numarası (`CARI.BLKODU`) |
| `HESAP` | varchar | 6 | Hesap |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLCRKODU` | [`CARI`](#cari) | BLKODU ile eşleşir |

## CARI_EK_KESINTILER

Cariye özel ek kesintiler *

> Bu tablo tek kaynakta görüldü; adı ve alanları kendi kurulumunuzda kontrol edin.

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `BLMASKODU` | bigint |  | Bağlı olduğu üst kaydın numarası |
| `KESINTI_ORANI` | double precision |  | Kesinti oranı |
| `KESINTI_SABIT_TUTAR` | double precision |  | Sabit kesinti tutarı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLMASKODU` | [`CARI`](#cari) | BLKODU ile eşleşir * |

## CARI_SERVIS

Carinin servis bilgileri *

> Bu tablo tek kaynakta görüldü; adı ve alanları kendi kurulumunuzda kontrol edin.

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

Zincir pazarlama kayıtları *

> Bu tablo tek kaynakta görüldü; adı ve alanları kendi kurulumunuzda kontrol edin.

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `SIRA_NO` | integer |  | Sıra numarası |
| `PRIM_ORANI` | double precision |  | Prim oranı |
| `UYELIK_UCRETI` | double precision |  | Üyelik ücreti |

## TAKSITHR

Taksit hareketleri *

> Bu tablo tek kaynakta görüldü; adı ve alanları kendi kurulumunuzda kontrol edin.

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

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

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLCRKODU` | [`CARI`](#cari) | BLKODU ile eşleşir |

## TASIYICI

Taşıyıcı firmalar *

> Bu tablo tek kaynakta görüldü; adı ve alanları kendi kurulumunuzda kontrol edin.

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
