# e-Belge Modülü

[← Ana sayfa](../README.md) · 7 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`EFATURA_AYAR`](#efatura_ayar) | e-Belge (e-Fatura, e-Arşiv, e-İrsaliye) ayarları | 72 |
| [`EFATURA_FIRMA`](#efatura_firma) | e-Fatura kayıtlı kullanıcı listesi | 5 |
| [`EIRSALIYE_FIRMA`](#eirsaliye_firma) | e-İrsaliye kayıtlı kullanıcı listesi | 5 |
| [`EFATURA_ESLESTIRME`](#efatura_eslestirme) | Gelen e-Fatura eşleştirme tanımları | 12 |
| [`EFATURA_ESL_DETAY1`](#efatura_esl_detay1) | e-Fatura eşleştirmesinin birinci düzey ayrıntıları | 5 |
| [`EFATURA_ESL_DETAY2`](#efatura_esl_detay2) | e-Fatura eşleştirmesinin ikinci düzey ayrıntıları | 8 |
| [`EFATURA_OPSALAN`](#efatura_opsalan) | e-Faturaya eklenen isteğe bağlı alanlar | 5 |

## EFATURA_AYAR

e-Belge (e-Fatura, e-Arşiv, e-İrsaliye) ayarları

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `FIRMA_KODU` | varchar | 25 | Firma kodu |
| `MAIL_KONU` | varchar | 100 | Konu e-postası |
| `MAIL_CARI_MAIL` | smallint |  | Carinin e-posta adresi |
| `CARI_SENARYO` | smallint |  | Carinin senaryosu |
| `CARI_HESAP` | smallint |  | Cari hesap |
| `ENTEGRATOR` | smallint |  | e-Belge entegratörü |
| `VERGIKODU_OTV` | varchar | 5 | ÖTV vergi kodu |
| `GUNCELLEME_TARIHI` | timestamp |  | Güncelleme tarihi |
| `PORTAL_USER` | varchar | 50 | Portal kullanıcı adı |
| `PORTAL_PWD` | varchar | 25 | Portal şifresi |
| `WS_USER` | varchar | 50 | Web servis kullanıcı adı |
| `WS_PWD` | varchar | 25 | Web servis şifresi |
| `EKLE_ACIKLAMA_2` | smallint |  | İkinci açıklamayı ekleme seçeneği |
| `EKLE_SAHISFRM_UNVAN` | smallint |  | Şahıs firmasının unvanını ekleme seçeneği |
| `EKLE_ACIK_ADRES` | smallint |  | Açık adresi ekleme seçeneği |
| `FATURA_NO_GUNCELLE` | smallint |  | Fatura numarasını güncelleme seçeneği |
| `MAIL_SABLON` | blob |  | E-posta şablonu |
| `MAIL_CARI_YETKDEP` | varchar | 30 | E-posta gidecek yetkilinin bölümü |
| `CARI_GOND_TIPI` | smallint |  | Cariye gönderim tipi |
| `DOSYA_OLARAK_EKLE` | smallint |  | Dosya olarak ekleme seçeneği |
| `OTMGONDER_EFATURA` | smallint |  | e-Faturayı otomatik gönderme seçeneği |
| `OTMGONDER_EARSIV` | smallint |  | e-Arşivi otomatik gönderme seçeneği |
| `CARIKYT_MAILKNT` | smallint |  | Cari kaydında e-posta kontrolü seçeneği |
| `CARIKYT_VERGINOKNT` | smallint |  | Cari kaydında vergi numarası kontrolü seçeneği |
| `OPS_YAZI_ILE` | smallint |  | Tutarı yazıyla ekleme seçeneği |
| `HRK_SERINO` | smallint |  | Satırda seri numarası seçeneği |
| `HRK_ACIKLAMA` | smallint |  | Satırda açıklama seçeneği |
| `DISMODUL_BILG_GONDER` | smallint |  | Dış modül bilgisini gönderme seçeneği |
| `EKLE_CARI_BAKIYE` | smallint |  | Cari bakiyeyi ekleme seçeneği |
| `VADE_EKLE` | smallint |  | Vadeyi ekleme seçeneği |
| `IMPORT_ORJ_STOK_ADI` | smallint |  | İçe aktarmada özgün stok adını kullanma seçeneği |
| `TASLAK_DURUMU` | smallint |  | Taslak durumu |
| `GUNCELLEME_TARIHI_IRS` | timestamp |  | İrsaliye güncelleme tarihi |
| `TEDARIKCI_STKKODU_EKLE` | smallint |  | Tedarikçi stok kodunu ekleme seçeneği |
| `FATURADAN_BILGI_AL` | smallint |  | Bilgiyi faturadan alma seçeneği |
| `KAPALI_FATURA_BILGILERI` | smallint |  | Kapalı fatura bilgileri seçeneği |
| `GONDERICI_POSTA_KUTUSU` | varchar | 250 | Gönderici posta kutusu |
| `EMAIL_GONDERILSIN` | smallint |  | E-posta gönderme seçeneği |
| `DOVIZ_KUR_AKTAR` | smallint |  | Döviz kurunu aktarma seçeneği |
| `IRS_EKLE_ACIKLAMA_2` | smallint |  | İrsaliyede ikinci açıklamayı ekleme seçeneği |
| `IRS_DISMODUL_BILG_GONDER` | smallint |  | İrsaliyede dış modül bilgisini gönderme seçeneği |
| `IRS_VADE_EKLE` | smallint |  | İrsaliyede vadeyi ekleme seçeneği |
| `IRS_OPS_YAZI_ILE` | smallint |  | İrsaliyede tutarı yazıyla ekleme seçeneği |
| `IRS_EKLE_CARI_BAKIYE` | smallint |  | İrsaliyede cari bakiyeyi ekleme seçeneği |
| `IRS_TEDARIKCI_STKKODU_EKLE` | smallint |  | İrsaliyede tedarikçi stok kodunu ekleme seçeneği |
| `IRS_HRK_ACIKLAMA` | smallint |  | İrsaliye satırında açıklama seçeneği |
| `IRS_HRK_SERINO` | smallint |  | İrsaliye satırında seri numarası seçeneği |
| `IRS_DOSYA_OLARAK_EKLE` | smallint |  | İrsaliyeyi dosya olarak ekleme seçeneği |
| `IRS_FATURA_NO_GUNCELLE` | smallint |  | İrsaliyede belge numarasını güncelleme seçeneği |
| `IRS_TASLAK_DURUMU` | smallint |  | İrsaliyenin taslak durumu |
| `IRS_OPS_SEVK_TARIHI` | smallint |  | İrsaliyede sevk tarihi seçeneği |
| `FATURA_HAREKET_FIYAT_YUVARLA` | smallint |  | Fatura satır fiyatını yuvarlama seçeneği |
| `HRK_SERINO_GTARIHI` | smallint |  | Satırda seri numarasının garanti tarihi seçeneği |
| `AUTO_GIB_MUKELLEF_SORGULAMA` | smallint |  | GİB mükellef sorgusunu otomatik yapma seçeneği |
| `FATURAHRSORT` | varchar | 40 | Fatura satırlarının sıralama alanı |
| `FATURAHRSORT_DESC` | smallint |  | Fatura satırlarını azalan sıralama seçeneği |
| `IRSALIYEHRSORT` | varchar | 40 | İrsaliye satırlarının sıralama alanı |
| `IRSALIYEHRSORT_DESC` | smallint |  | İrsaliye satırlarını azalan sıralama seçeneği |
| `IRSALIYEDEN_BILGI_AL` | smallint |  | Bilgiyi irsaliyeden alma seçeneği |
| `DISMODUL_IRS_DESPATCH` | smallint |  | Dış modüldeki irsaliyeyi e-belgeye yazma seçeneği |
| `IRSALIYE_FIYAT_SIFIR` | smallint |  | İrsaliye fiyatını sıfır gönderme seçeneği |
| `ADIS_DOSYA_OLARAK_EKLE` | smallint |  | Adisyonu dosya olarak ekleme seçeneği |
| `ADIS_OPS_YAZI_ILE` | smallint |  | Adisyonda tutarı yazıyla ekleme seçeneği |
| `ADIS_HRK_ACIKLAMA` | smallint |  | Adisyon satırında açıklama seçeneği |
| `ADISYON_NO_GUNCELLE` | smallint |  | Adisyon numarasını güncelleme seçeneği |
| `EMUH_GVSTOPAJ_BOS` | smallint |  | e-Müstahsilde gelir vergisi stopajını boş bırakma seçeneği |
| `ADIS_ODEME_ACIKLAMA` | smallint |  | Adisyonda ödeme açıklaması seçeneği |
| `EARS_TEKNOLOJIK_SERI` | smallint |  | e-Arşivde teknolojik cihaz seri numarası seçeneği |
| `EFAT_TIBBICIHAZ_SERI` | smallint |  | e-Faturada tıbbi cihaz seri numarası seçeneği |
| `IRS_MAIL_BOS` | smallint |  | İrsaliyede e-postayı boş bırakma seçeneği |
| `EKLE_MUSTAHSIL_ADVEUNVAN` | smallint |  | Müstahsilde ad ve unvanı ekleme seçeneği |

## EFATURA_FIRMA

e-Fatura kayıtlı kullanıcı listesi

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `VERGI_NO` | varchar | 11 | Vergi numarası |
| `TICARI_UNVANI` | varchar | 250 | Ticari unvan |
| `POSTA_KUTUSU` | varchar | 100 | e-Belge posta kutusu etiketi |
| `SURUM` | bigint |  | Sürüm |

## EIRSALIYE_FIRMA

e-İrsaliye kayıtlı kullanıcı listesi

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `VERGI_NO` | varchar | 11 | Vergi numarası |
| `TICARI_UNVANI` | varchar | 250 | Ticari unvan |
| `POSTA_KUTUSU` | varchar | 100 | e-Belge posta kutusu etiketi |
| `SURUM` | bigint |  | Sürüm |

## EFATURA_ESLESTIRME

Gelen e-Fatura eşleştirme tanımları

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `BLCRKODU` | bigint |  | Bağlı kaydın numarası (`CARI.BLKODU`) |
| `FATURA_TIPI` | smallint |  | Fatura tipi |
| `KDV_ORANI` | double precision |  | KDV oranı |
| `OIV_ORANI` | double precision |  | ÖİV oranı |
| `VERGI_NO` | varchar | 11 | Vergi numarası |
| `EARSIV` | smallint |  | e-Arşiv |
| `BLSTKODU` | bigint |  | Bağlı kaydın numarası (`STOK.BLKODU`) |
| `BLHZMKODU` | bigint |  | Bağlı kaydın numarası (`HIZMET.BLKODU`) |
| `TICARI_UNVANI` | varchar | 250 | Ticari unvan |
| `HAREKET_ESLESTIRME` | smallint |  | Satır eşleştirme seçeneği |
| `TEK_SATIRA_BIRLESTIR` | smallint |  | Tek satırda birleştirme seçeneği |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLCRKODU` | [`CARI`](04-cari.md#cari) | BLKODU ile eşleşir |
| `BLSTKODU` | [`STOK`](01-stok-kart.md#stok) | BLKODU ile eşleşir |
| `BLHZMKODU` | [`HIZMET`](01-stok-kart.md#hizmet) | BLKODU ile eşleşir |

## EFATURA_ESL_DETAY1

e-Fatura eşleştirmesinin birinci düzey ayrıntıları

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `BLMASKODU` | bigint |  | Bağlı olduğu üst kaydın numarası |
| `ADRES_KARSILASTIRMA` | varchar | 200 | Adres karşılaştırma bilgisi |
| `XML_NODE` | varchar | 200 | XML düğümü |
| `XML_KARSILASTIRMA` | varchar | 200 | XML karşılaştırma değeri |

## EFATURA_ESL_DETAY2

e-Fatura eşleştirmesinin ikinci düzey ayrıntıları

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `BLMASKODU` | bigint |  | Bağlı olduğu üst kaydın numarası |
| `KDV_ORANI` | double precision |  | KDV oranı |
| `BLHZMKODU` | bigint |  | Bağlı kaydın numarası (`HIZMET.BLKODU`) |
| `MODUL_KODU` | smallint |  | Modül kodu |
| `VERGI_KODU` | varchar | 10 | Vergi kodu |
| `HIZMET_ADI` | varchar | 250 | Hizmet adı |
| `BLESLKODU` | bigint |  | Bağlı kaydın numarası (`EFATURA_ESLESTIRME.BLKODU`) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLHZMKODU` | [`HIZMET`](01-stok-kart.md#hizmet) | BLKODU ile eşleşir |
| `BLESLKODU` | [`EFATURA_ESLESTIRME`](#efatura_eslestirme) | BLKODU ile eşleşir * |

## EFATURA_OPSALAN

e-Faturaya eklenen isteğe bağlı alanlar

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `ALAN_ADI` | varchar | 64 | Alan adı |
| `ALAN_ADI_XML` | varchar | 64 | XML alan adı |
| `MODUL_KODU` | varchar | 10 | Modül kodu |
| `HASSASIYET` | smallint |  | Ondalık basamak sayısı |
