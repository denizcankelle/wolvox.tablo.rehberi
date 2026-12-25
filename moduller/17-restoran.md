# Restoran (Adisyon) Modülü

[← Ana sayfa](../README.md) · 30 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`ADISYONFIS`](#adisyonfis) | Adisyon fişleri | 101 |
| [`ADISYONHAREKET`](#adisyonhareket) | Adisyonun ürün satırları | 61 |
| [`ADISYONODEME`](#adisyonodeme) | Adisyon ödemeleri | 14 |
| [`ADISYONODEMEHR`](#adisyonodemehr) | Adisyon ödemesinin satırları | 5 |
| [`ADISYONCARIHR`](#adisyoncarihr) | Adisyonun cari hareketleri | 20 |
| [`ADISYONSTOKDETAY`](#adisyonstokdetay) | Restoran ürünlerinin ayrıntıları | 23 |
| [`ADISYONBUTON`](#adisyonbuton) | Satış ekranı ürün düğmeleri | 22 |
| [`ADISYONHAREKETPRINT`](#adisyonhareketprint) | Adisyon satırlarının yazdırma kuyruğu | 11 |
| [`ADISYONMUTFAKPRINT`](#adisyonmutfakprint) | Mutfak yazıcı tanımları | 6 |
| [`ADISYON_MUTFAK`](#adisyon_mutfak) | Mutfak ekranı kayıtları | 9 |
| [`ADISYON_MUTFAK_MESAJ`](#adisyon_mutfak_mesaj) | Mutfağa gönderilen mesajlar | 8 |
| [`ADISYON_FISTIPI`](#adisyon_fistipi) | Adisyon fiş tipleri | 14 |
| [`ADISYON_BOLUM_ESLESME`](#adisyon_bolum_eslesme) | Bölüm eşleştirmeleri | 5 |
| [`ADISYON_DISKO_FIYAT`](#adisyon_disko_fiyat) | Saate veya güne göre özel fiyatlar | 55 |
| [`ADISYON_REZERVASYON`](#adisyon_rezervasyon) | Masa rezervasyonları | 24 |
| [`ADISYON_REZERVASYON_MASA`](#adisyon_rezervasyon_masa) | Rezervasyonun masaları | 4 |
| [`MASA`](#masa) | Masa tanımları | 18 |
| [`MASA_SURE_TARIFE`](#masa_sure_tarife) | Süreli masa tarifeleri | 69 |
| [`HHOURS_TANIM`](#hhours_tanim) | İndirimli saat (happy hour) tanımları | 46 |
| [`HHOURS_INDIRIM`](#hhours_indirim) | İndirimli saat indirimleri | 12 |
| [`HHOURS_FISKOSUL`](#hhours_fiskosul) | İndirimli saatin fiş koşulları | 13 |
| [`HHOURS_KAMPKOSUL`](#hhours_kampkosul) | İndirimli saatin kampanya koşulları | 11 |
| [`HHOURS_HAREKET`](#hhours_hareket) | İndirimli saat hareketleri | 9 |
| [`EADISYONHR`](#eadisyonhr) | e-Adisyon hareketleri | 22 |
| [`KURYEHAKEDIS`](#kuryehakedis) | Kurye hakedişleri | 27 |
| [`KURYEPARATESLIM`](#kuryeparateslim) | Kuryenin teslim ettiği paralar | 5 |
| [`YSURUN`](#ysurun) | Yemek sitesi ürünleri | 18 |
| [`YSURUNDETAY`](#ysurundetay) | Yemek sitesi ürün ayrıntıları | 10 |
| [`YSURUNESLESME`](#ysuruneslesme) | Yemek sitesi ürün eşleştirmeleri | 13 |
| [`TSMLOG`](#tsmlog) | Yazarkasa (TSM) işlem günlüğü | 10 |

## ADISYONFIS

Adisyon fişleri

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `MASAADI` | varchar | 20 | Masa adı |
| `ADISYONNO` | integer |  | Adisyon numarası |
| `BLCRKODU` | bigint |  | Bağlı kaydın numarası (`CARI.BLKODU`) |
| `DURUMU` | integer |  | Durum |
| `ACILISTARIHI` | timestamp |  | Açılış zamanı |
| `KAPANISTARIHI` | timestamp |  | Kapanış zamanı |
| `OZELKODU` | varchar | 100 | Özel kod |
| `ADI` | varchar | 50 | Ad |
| `SOYADI` | varchar | 50 | Soyad |
| `TICARI_UNVANI` | varchar | 250 | Ticari unvan |
| `ACIKLAMA` | varchar | 400 | Açıklama |
| `GARSONADI` | varchar | 50 | Garsonun adı |
| `GARSONSOYADI` | varchar | 50 | Garsonun soyadı |
| `ADRES` | varchar | 250 | Adres |
| `KISISAYISI` | integer |  | Kişi sayısı |
| `ARATUTAR` | double precision |  | Ara tutar |
| `INDIRIM` | double precision |  | İndirim |
| `TOPLAMTUTAR` | double precision |  | Toplam tutar |
| `BLFTKODU` | bigint |  | Bağlı kaydın numarası (`FATURA.BLKODU`) |
| `BLRZVKODU` | bigint |  | Bağlı kaydın numarası (`ADISYON_REZERVASYON.BLKODU`) |
| `INDIRIMORANI` | double precision |  | İndirim oranı |
| `SUBE_KODU` | varchar | 30 | Şube kodu |
| `OFFLINE_DURUM` | smallint |  | Çevrimdışı eşitleme durumu |
| `TESLIM_DURUM` | smallint |  | Teslim durumu |
| `CIKIS_ZAMANI` | timestamp |  | Çıkış zamanı |
| `DONUS_ZAMANI` | timestamp |  | Dönüş zamanı |
| `DOVIZ_BIRIMI` | varchar | 6 | Döviz birimi |
| `TELEFON` | varchar | 20 | Telefon |
| `BARKODU` | varchar | 100 | Barkod |
| `MUHASEBELENDI` | smallint |  | Muhasebeleşti mi? |
| `OFFLINE_GUID` | varchar | 40 | Çevrimdışı eşitleme kimliği |
| `YAZDIRILDI` | smallint |  | Yazdırıldı mı? |
| `ONLINE_ID` | varchar | 520 | Çevrimiçi sistemdeki kimliği |
| `ARATUTAR_DVZ` | double precision |  | Ara tutar (döviz) |
| `INDIRIM_DVZ` | double precision |  | İndirim (döviz) |
| `TOPLAMTUTAR_DVZ` | double precision |  | Toplam tutar (döviz) |
| `DEGISTIRME_TARIHI` | timestamp |  | Son değişiklik zamanı |
| `MASATIPI` | smallint |  | Masa tipi |
| `OZELKODU2` | varchar | 100 | Özel kod 2 |
| `BLGRKODU` | bigint |  | Bağlı grup kaydının numarası |
| `ALARMTARIH` | timestamp |  | Alarm zamanı |
| `INDIRIMVAR` | smallint |  | İndirim olma durumu |
| `RESMIADISYONSONSATIR` | smallint |  | Resmî adisyonda son satır |
| `OTOMATIKEKSTRA` | double precision |  | Otomatik ekstra tutarı |
| `KREDIKARTBLKODU` | bigint |  | Bağlı kaydın numarası (`KREDILIKART.BLKODU`) |
| `ADISYONNO_GORUNTU` | varchar | 20 | Adisyon numarasının görünen biçimi |
| `IPTALTOPLAM` | double precision |  | İptal toplamı |
| `PAKETICDIS` | smallint |  | Paketin iç veya dış ayrımı |
| `CARIGRUBU` | varchar | 35 | Cari grubu |
| `ADISYONNO_PRINT` | varchar | 20 | Adisyon numarasının yazdırılan biçimi |
| `IPTALTOPLAM_DVZ` | double precision |  | İptal toplamı, döviz |
| `OTOMATIKEKSTRA_DVZ` | double precision |  | Otomatik ekstra tutarı, döviz |
| `FISIACAN` | varchar | 50 | Fişi açan |
| `FISIKAPATAN` | varchar | 50 | Fişi kapatan |
| `ONCEKIMASAADI` | varchar | 20 | Önceki masanın adı |
| `AKTARIMZAMANI` | timestamp |  | Aktarım zamanı |
| `PAKETODEMETIPI` | smallint |  | Paket serviste ödeme tipi |
| `TSM_DURUMU` | smallint |  | TSM durumu |
| `YSEPETI_DURUMU` | smallint |  | Yemeksepeti durumu |
| `FISTIPIKODU` | bigint |  | Bağlı kaydın numarası (`ADISYON_FISTIPI.BLKODU`) |
| `PRINTSESSIONID` | bigint |  | Yazdırma oturumunun numarası |
| `TSM_IDKODU` | bigint |  | TSM kaydının numarası |
| `TIPTOPLAMI` | double precision |  | Bahşiş toplamı |
| `TIPTOPLAMI_DVZ` | double precision |  | Bahşiş toplamı, döviz |
| `SON_YAZDIRMA_TARIHI` | timestamp |  | Son yazdırma zamanı |
| `ONCEKI_TOPLAMTUTAR` | double precision |  | Önceki toplam tutar |
| `KOMISYONTOPLAMI` | double precision |  | Komisyon toplamı |
| `KOMISYONTOPLAMI_DVZ` | double precision |  | Komisyon toplamı, döviz |
| `ONLINE_KOORDINAT` | varchar | 50 | Çevrim içi siparişin koordinatı |
| `GELAL_DURUM` | smallint |  | Gel al durumu |
| `GETIR_DURUMU` | smallint |  | Getir durumu |
| `GETIR_TIPI` | smallint |  | Getir sipariş tipi |
| `GETIR_KURYETIPI` | smallint |  | Getir kurye tipi |
| `ONLINE_ODEME` | smallint |  | Çevrim içi ödeme seçeneği |
| `MANUELEKSTRA` | double precision |  | Elle eklenen ekstra tutarı |
| `MANUELEKSTRA_DVZ` | double precision |  | Elle eklenen ekstra tutarı, döviz |
| `ERP_BELGE_TIPI` | smallint |  | Programdaki belge tipi |
| `OTOMATIKEKSTRA_IPTAL` | smallint |  | Otomatik ekstrayı iptal seçeneği |
| `GETIR_RESTORANID` | varchar | 150 | Getir restoran kimliği |
| `DISARDANEKSTRA` | double precision |  | Dışarıdan gelen ekstra tutarı |
| `DISARDANEKSTRA_DVZ` | double precision |  | Dışarıdan gelen ekstra tutarı, döviz |
| `INDIRIMACIKLAMA` | varchar | 400 | İndirim açıklaması |
| `REZZTA_CRID` | varchar | 16 | Rezzta müşteri kimliği |
| `REZZTA_PUAN` | double precision |  | Rezzta puanı |
| `REZZTA_PUAN_KPB` | double precision |  | Rezzta puanı, ana para birimi |
| `REZZTA_PUAN_SITE` | smallint |  | Açıklaması bilinmiyor |
| `REZZTA_UYEID` | bigint |  | Rezzta üye numarası |
| `SIRAMATIKNO` | integer |  | Sıramatik numarası |
| `GETIR_SON_DURUM_TARIHI` | timestamp |  | Getir son durum zamanı |
| `KIOSK_INVOICEID` | smallint |  | Kiosk fatura kimliği |
| `KIOSK_INVOICENO` | varchar | 100 | Kiosk fatura numarası |
| `KIOSK_SALEUID` | varchar | 50 | Kiosk satış kimliği |
| `KIOSK_DOCUMENTNO` | varchar | 50 | Kiosk belge numarası |
| `ANDROIDPOS_ORDERNO` | bigint |  | Android POS sipariş numarası |
| `ANDROIDPOS_ODEMELER` | blob |  | Android POS ödemeleri |
| `KIOSK` | smallint |  | Kiosk siparişi seçeneği |
| `TSMGUID` | varchar | 40 | TSM kayıt kimliği |
| `TSMSEND` | smallint |  | TSM'ye gönderilme durumu |
| `HH_INDIRIM` | double precision |  | İndirimli saat indirimi |
| `HH_INDIRIM_DVZ` | double precision |  | İndirimli saat indirimi, döviz |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLCRKODU` | [`CARI`](04-cari.md#cari) | BLKODU ile eşleşir |
| `BLFTKODU` | [`FATURA`](06-fatura.md#fatura) | BLKODU ile eşleşir |
| `BLRZVKODU` | [`ADISYON_REZERVASYON`](#adisyon_rezervasyon) | BLKODU ile eşleşir |
| `KREDIKARTBLKODU` | [`KREDILIKART`](16-perakende.md#kredilikart) | BLKODU ile eşleşir * |
| `FISTIPIKODU` | [`ADISYON_FISTIPI`](#adisyon_fistipi) | BLKODU ile eşleşir * |

## ADISYONHAREKET

Adisyonun ürün satırları

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `BLFISKODU` | bigint |  | Bağlı kaydın numarası (`ADISYONFIS.BLKODU`) |
| `BLSTKODU` | bigint |  | Bağlı kaydın numarası (`STOK.BLKODU`) |
| `STOKKODU` | varchar | 30 | Stok kodu |
| `URUNADI` | varchar | 250 | Ürün adı |
| `FIYATI` | double precision |  | Fiyat |
| `MIKTARI` | double precision |  | Miktar |
| `TOPLAM` | double precision |  | Toplam |
| `EKLEYEN` | varchar | 101 | Ekleyen kullanıcı |
| `TARIH` | timestamp |  | Tarih |
| `SIRALAMAKODU` | double precision |  | Sıralama değeri |
| `IPTAL` | smallint |  | İptal edildi mi? |
| `IPTALNEDENI` | varchar | 100 | İptal nedeni |
| `MENU` | smallint |  | Menü mü? |
| `GRUP_ADI` | varchar | 35 | Grup adı |
| `YAZDIRILDI` | smallint |  | Yazdırıldı mı? |
| `ACIKLAMA` | varchar | 100 | Açıklama |
| `BIRIMI` | varchar | 15 | Birim |
| `TARIFE` | varchar | 30 | Tarife |
| `INDIRIMORANI` | double precision |  | İndirim oranı |
| `KDVORANI` | double precision |  | KDV oranı |
| `MUH_KODU_GENEL` | varchar | 30 | Muhasebe hesap kodu |
| `BARKODU` | varchar | 100 | Barkod |
| `STOK_BIRIMI` | varchar | 15 | Stok birimi |
| `SERINO` | varchar | 40 | Seri numarası |
| `HAZIR` | smallint |  | Hazır mı? |
| `DEPO_ADI` | varchar | 30 | Depo adı |
| `GRUP_ADI_ARA` | varchar | 35 | Ara grup adı |
| `GRUP_ADI_ALT` | varchar | 35 | Alt grup adı |
| `SURE_MIKTARI` | integer |  | Süre miktarı |
| `SURE_ACILIS_TOPLAM` | double precision |  | Süre açılış toplamı |
| `ACIKLAMAHRKODU` | bigint |  | Açıklamanın bağlı olduğu satırın numarası |
| `TEMELFIYAT` | double precision |  | Temel fiyat |
| `ACIKLAMABLKODU` | bigint |  | Açıklama kaydının numarası |
| `YAZDIRILAN_MIKTAR` | double precision |  | Yazdırılan miktar |
| `SUREBASLAMATARIHI` | timestamp |  | Sürenin başlama zamanı |
| `SUREBITISTARIHI` | timestamp |  | Sürenin bitiş zamanı |
| `BLONODEMEKODU` | bigint |  | Bağlı kaydın numarası (`ONODEME_SATIS.BLKODU`) |
| `BLMUTFAKPRINTKODU` | bigint |  | Bağlı kaydın numarası (`ADISYONMUTFAKPRINT.BLKODU`) |
| `IKRAMDURUM` | smallint |  | İkram durumu |
| `IKRAMFIYAT` | double precision |  | İkram fiyatı |
| `IPTALEDEN` | varchar | 101 | İptal eden |
| `IPTALZAMAN` | timestamp |  | İptal zamanı |
| `TESLIMZAMAN` | timestamp |  | Teslim zamanı |
| `SERVISSURESI` | integer |  | Servis süresi |
| `TESLIMGECENSURE` | integer |  | Teslime kadar geçen süre |
| `ACIKLAMAHRKODU2` | bigint |  | Açıklamanın bağlı olduğu ikinci satırın numarası |
| `BLGARSONKODU` | bigint |  | Garsonun kayıt numarası |
| `BLPRINTHRKODU` | bigint |  | Bağlı kaydın numarası (`ADISYONHAREKETPRINT.BLKODU`) |
| `URUNADI_YD` | varchar | 250 | Ürünün yabancı dildeki adı |
| `MARSZAMAN` | timestamp |  | Marş zamanı |
| `PRINTSESSIONID` | bigint |  | Yazdırma oturumunun numarası |
| `HRTIPI` | smallint |  | Hareket tipi |
| `MIKTARGIRISIPASIF` | smallint |  | Miktar girişini kapatma seçeneği |
| `KDV_ISTISNA_KODU` | varchar | 6 | KDV istisna kodu |
| `EKSTRAMI` | smallint |  | Ekstra seçeneği |
| `INDIRIMACIKLAMA` | varchar | 400 | İndirim açıklaması |
| `MASAAKTARIM` | smallint |  | Masa aktarımı durumu |
| `IKRAMTARIHI` | timestamp |  | İkram zamanı |
| `SRVROBOT_MIKTARI` | double precision |  | Servis robotuna verilen miktar |
| `HH_INDIRIMORANI` | double precision |  | İndirimli saat indirim oranı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLFISKODU` | [`ADISYONFIS`](#adisyonfis) | BLKODU ile eşleşir |
| `BLSTKODU` | [`STOK`](01-stok-kart.md#stok) | BLKODU ile eşleşir |
| `BLONODEMEKODU` | [`ONODEME_SATIS`](16-perakende.md#onodeme_satis) | BLKODU ile eşleşir * |
| `BLMUTFAKPRINTKODU` | [`ADISYONMUTFAKPRINT`](#adisyonmutfakprint) | BLKODU ile eşleşir * |
| `BLPRINTHRKODU` | [`ADISYONHAREKETPRINT`](#adisyonhareketprint) | BLKODU ile eşleşir * |

## ADISYONODEME

Adisyon ödemeleri

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `BLFISKODU` | bigint |  | Bağlı kaydın numarası (`ADISYONFIS.BLKODU`) |
| `ISLEM_TURU` | smallint |  | İşlem türü |
| `BANKA_ADI` | varchar | 50 | Banka adı |
| `BLBNHSKODU` | bigint |  | Bağlı kaydın numarası (`BANKA_HESAP.BLKODU`) |
| `POS_DETAY` | varchar | 50 | POS ayrıntısı |
| `KASA_ADI` | varchar | 50 | Kasa adı |
| `TUTAR` | double precision |  | Tutar |
| `KOMISYON_ORANI` | double precision |  | Komisyon oranı |
| `PARAUSTUTUTAR` | double precision |  | Para üstü tutarı |
| `PARAUSTUSIMGE` | varchar | 5 | Para üstünün para birimi |
| `PARAUSTUTUTAR_KPB` | double precision |  | Para üstü tutarı (yerel para) |
| `TUTAR_KPB` | double precision |  | Tutar (yerel para) |
| `SIMGE` | varchar | 4 | Simge |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLFISKODU` | [`ADISYONFIS`](#adisyonfis) | BLKODU ile eşleşir |
| `BLBNHSKODU` | [`BANKA_HESAP`](10-kasa-banka.md#banka_hesap) | BLKODU ile eşleşir |

## ADISYONODEMEHR

Adisyon ödemesinin satırları

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `BLFISKODU` | bigint |  | Bağlı kaydın numarası (`ADISYONFIS.BLKODU`) |
| `MIKTAR` | double precision |  | Miktar |
| `ODEMEBLKODU` | bigint |  | Bağlı kaydın numarası (`ADISYONODEME.BLKODU`) |
| `FISHRBLKODU` | bigint |  | Bağlı kaydın numarası (`ADISYONHAREKET.BLKODU`) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLFISKODU` | [`ADISYONFIS`](#adisyonfis) | BLKODU ile eşleşir |
| `ODEMEBLKODU` | [`ADISYONODEME`](#adisyonodeme) | BLKODU ile eşleşir * |
| `FISHRBLKODU` | [`ADISYONHAREKET`](#adisyonhareket) | BLKODU ile eşleşir * |

## ADISYONCARIHR

Adisyonun cari hareketleri

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `BLCRKODU` | bigint |  | Bağlı kaydın numarası (`CARI.BLKODU`) |
| `BLFISKODU` | bigint |  | Bağlı kaydın numarası (`ADISYONFIS.BLKODU`) |
| `TARIHI` | timestamp |  | Tarih |
| `DOVIZ_KULLAN` | smallint |  | Döviz kullanılıyor mu? |
| `KPBDVZ` | smallint |  | Belge yerel parayla mı dövizle mi işlendi |
| `DOVIZ_BIRIMI` | varchar | 4 | Döviz birimi |
| `KASA_ADI` | varchar | 20 | Kasa adı |
| `BANKA_ADI` | varchar | 70 | Banka adı |
| `KPB_ATUT` | double precision |  | Alacak tutarı (yerel para) |
| `DVZ_ATUT` | double precision |  | Alacak tutarı (döviz) |
| `ISLEM_TURU` | smallint |  | İşlem türü |
| `BLBNHSKODU` | bigint |  | Bağlı kaydın numarası (`BANKA_HESAP.BLKODU`) |
| `POS_DETAY` | varchar | 25 | POS ayrıntısı |
| `SUBE_KODU` | varchar | 30 | Şube kodu |
| `KAYIT_TARIHI` | timestamp |  | Kayıt zamanı |
| `ENTEGRASYON` | varchar | 30 | Hareketi oluşturan modülün bağlantı bilgisi |
| `PARAUSTUTUTAR` | double precision |  | Para üstü tutarı |
| `PARAUSTUSIMGE` | varchar | 5 | Para üstünün para birimi |
| `PARAUSTUTUTAR_KPB` | double precision |  | Para üstü tutarı (yerel para) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLCRKODU` | [`CARI`](04-cari.md#cari) | BLKODU ile eşleşir |
| `BLFISKODU` | [`ADISYONFIS`](#adisyonfis) | BLKODU ile eşleşir |
| `BLBNHSKODU` | [`BANKA_HESAP`](10-kasa-banka.md#banka_hesap) | BLKODU ile eşleşir |

## ADISYONSTOKDETAY

Restoran ürünlerinin ayrıntıları

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `BLSTKODU` | bigint |  | Bağlı kaydın numarası (`STOK.BLKODU`) |
| `CINSI` | varchar | 250 | Cins |
| `FIYATI` | double precision |  | Fiyat |
| `MIKTAR` | double precision |  | Miktar |
| `DEPARTMAN` | varchar | 20 | Departman |
| `DEPO_ADI` | varchar | 30 | Depo adı |
| `SUBE_KODU` | varchar | 30 | Şube kodu |
| `SIRALAMA` | smallint |  | Sıralama |
| `URUN_BIRIMI` | varchar | 15 | Ürün birimi |
| `GRUP_MIKTARI` | double precision |  | Grup miktarı |
| `OFFLINE_GUID` | varchar | 40 | Çevrimdışı eşitleme kimliği |
| `BLSTKODU2` | bigint |  | Bağlı kaydın numarası (`STOK.BLKODU`) |
| `OTOMATIK` | smallint |  | Otomatik seçeneği |
| `DONUSUM` | smallint |  | Dönüşüm |
| `DUSULECEKMIKTAR` | double precision |  | Düşülecek miktar |
| `DUSULECEKBIRIM` | varchar | 15 | Düşülecek birim |
| `EKLERKENSOR` | smallint |  | Eklerken sorma seçeneği |
| `MENUBLSTKODU` | bigint |  | Bağlı kaydın numarası (`STOK.BLKODU`) |
| `AYNIDEPOYUKULLAN` | smallint |  | Aynı depoyu kullanma seçeneği |
| `MIKTARGIRISIPASIF` | smallint |  | Miktar girişini kapatma seçeneği |
| `TABLETMENUDEGOSTERME` | smallint |  | Tablet menüde göstermeme seçeneği |
| `GRUPLAMA` | varchar | 50 | Gruplama |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLSTKODU` | [`STOK`](01-stok-kart.md#stok) | BLKODU ile eşleşir |
| `BLSTKODU2` | [`STOK`](01-stok-kart.md#stok) | BLKODU ile eşleşir * |
| `MENUBLSTKODU` | [`STOK`](01-stok-kart.md#stok) | BLKODU ile eşleşir * |

## ADISYONBUTON

Satış ekranı ürün düğmeleri

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `BLSTKODU` | bigint |  | Bağlı kaydın numarası (`STOK.BLKODU`) |
| `SOL` | integer |  | Soldan konumu |
| `UST` | integer |  | Üst |
| `BIRIMI` | varchar | 15 | Birim |
| `GENISLIK` | integer |  | Genişlik |
| `YUKSEKLIK` | integer |  | Yükseklik |
| `SUBE_KODU` | varchar | 30 | Şube kodu |
| `GRUBU` | varchar | 35 | Ana grup |
| `OFFLINE_ID` | varchar | 32 | Çevrimdışı eşitleme kimliği |
| `BLOKEZAMAN` | timestamp |  | Kilitlendiği zaman |
| `ARA_GRUBU` | varchar | 35 | Ara grup |
| `ALT_GRUBU` | varchar | 35 | Alt grup |
| `OFFLINE_GUID` | varchar | 40 | Çevrimdışı eşitleme kimliği |
| `BLGRUPKODU` | bigint |  | Bağlı grup kaydının numarası |
| `PDASIRA` | smallint |  | El terminalindeki sırası |
| `IKRAM` | smallint |  | İkram seçeneği |
| `BACKGROUND_COLOR` | integer |  | Zemin rengi |
| `FONT_COLOR` | integer |  | Yazı rengi |
| `FONT_SIZE` | smallint |  | Yazı boyutu |
| `BIRIM_SORMA` | smallint |  | Birim sormama seçeneği |
| `ISKONTO_YAPAMAZ` | smallint |  | İskonto yapılamaz seçeneği |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLSTKODU` | [`STOK`](01-stok-kart.md#stok) | BLKODU ile eşleşir |

## ADISYONHAREKETPRINT

Adisyon satırlarının yazdırma kuyruğu

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `BLFISKODU` | bigint |  | Bağlı kaydın numarası (`ADISYONFIS.BLKODU`) |
| `URUNADI` | varchar | 250 | Ürün adı |
| `FIYATI` | double precision |  | Fiyat |
| `MIKTARI` | double precision |  | Miktar |
| `TOPLAM` | double precision |  | Toplam |
| `SIRALAMAKODU` | double precision |  | Sıralama değeri |
| `IPTAL` | smallint |  | İptal edildi mi? |
| `GRUP_ADI` | varchar | 35 | Grup adı |
| `BLKODU2` | bigint |  | İkinci kayıt numarası |
| `PRINTTIP` | smallint |  | Yazdırma tipi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLFISKODU` | [`ADISYONFIS`](#adisyonfis) | BLKODU ile eşleşir |

## ADISYONMUTFAKPRINT

Mutfak yazıcı tanımları

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `BLFISKODU` | bigint |  | Bağlı kaydın numarası (`ADISYONFIS.BLKODU`) |
| `TARIH` | timestamp |  | Tarih |
| `DURUM` | smallint |  | Durum |
| `SUBE_KODU` | varchar | 30 | Şube kodu |
| `EKRAN_TANIMI` | varchar | 50 | Ekranın tanımı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLFISKODU` | [`ADISYONFIS`](#adisyonfis) | BLKODU ile eşleşir |

## ADISYON_MUTFAK

Mutfak ekranı kayıtları

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `BLFISKODU` | bigint |  | Bağlı kaydın numarası (`ADISYONFIS.BLKODU`) |
| `TARIH` | timestamp |  | Tarih |
| `MIKTAR` | double precision |  | Miktar |
| `SIRALAMA` | smallint |  | Sıralama |
| `IPTAL` | smallint |  | İptal edildi mi? |
| `BLHRKODU` | bigint |  | Bağlı hareket satırının numarası |
| `OKMIKTAR` | double precision |  | Tamamlanan miktar |
| `IPTALMIKTAR` | double precision |  | İptal edilen miktar |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLFISKODU` | [`ADISYONFIS`](#adisyonfis) | BLKODU ile eşleşir |

## ADISYON_MUTFAK_MESAJ

Mutfağa gönderilen mesajlar

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `BLFISKODU` | bigint |  | Bağlı kaydın numarası (`ADISYONFIS.BLKODU`) |
| `TESLIMEDILDI` | smallint |  | Teslim edildi mi? |
| `ZAMAN` | timestamp |  | Zaman |
| `MUTFAKNO` | smallint |  | Mutfak numarası |
| `KIME` | varchar | 50 | Mesajın alıcısı |
| `BLFISHRKODU` | bigint |  | Bağlı kaydın numarası (`ADISYONHAREKET.BLKODU`) |
| `BLORJFISHRKODU` | bigint |  | Bağlı kaydın numarası (`ADISYONHAREKET.BLKODU`) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLFISKODU` | [`ADISYONFIS`](#adisyonfis) | BLKODU ile eşleşir |
| `BLFISHRKODU` | [`ADISYONHAREKET`](#adisyonhareket) | BLKODU ile eşleşir * |
| `BLORJFISHRKODU` | [`ADISYONHAREKET`](#adisyonhareket) | BLKODU ile eşleşir * |

## ADISYON_FISTIPI

Adisyon fiş tipleri

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `TANIMI` | varchar | 50 | Tanım |
| `BLCRKODU` | bigint |  | Bağlı kaydın numarası (`CARI.BLKODU`) |
| `RENK` | integer |  | Renk |
| `FONT_RENK` | integer |  | Yazı tipi rengi |
| `INDIRIM` | double precision |  | İndirim |
| `DOVIZ_BIRIMI` | varchar | 4 | Döviz birimi |
| `SERVIS_BEDELI` | double precision |  | Servis bedeli |
| `SERVIS_BEDELI_TANIMI` | varchar | 250 | Servis bedeli tanımı |
| `MASATIPI` | smallint |  | Masa tipi |
| `TUTAR_YUZDE` | smallint |  | Tutar yüzdesi |
| `SUBE_KODU` | varchar | 30 | Şube kodu |
| `SERVIS_BEDELI_KULLAN` | smallint |  | Servis bedeli kullanma seçeneği |
| `KISIBASI_GENEL` | smallint |  | Kişi başı veya genel ayrımı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLCRKODU` | [`CARI`](04-cari.md#cari) | BLKODU ile eşleşir |

## ADISYON_BOLUM_ESLESME

Bölüm eşleştirmeleri

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `TIP` | varchar | 5 | Tip |
| `SUBE_KODU` | varchar | 30 | Şube kodu |
| `BLKODU_MASTER` | bigint |  | Ana kaydın numarası |
| `BLKODU_BOLUM` | bigint |  | Eşleşen bölümün numarası |

## ADISYON_DISKO_FIYAT

Saate veya güne göre özel fiyatlar

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `TANIMI` | varchar | 100 | Tanım |
| `FATURA_ACIKLAMA` | varchar | 100 | Fatura açıklaması |
| `UCRET` | double precision |  | Ücret |
| `SUBE_KODU` | varchar | 30 | Şube kodu |
| `SIRALAMA` | varchar | 10 | Sıralama |
| `MUH_KODU_GENEL` | varchar | 30 | Muhasebe hesap kodu |
| `DOVIZ_BIRIMI` | varchar | 6 | Döviz birimi |
| `EKBILGI1` | varchar | 100 | Ek bilgi 1 |
| `EKBILGI2` | varchar | 100 | Ek bilgi 2 |
| `EKBILGI3` | varchar | 100 | Ek bilgi 3 |
| `EKBILGI4` | varchar | 100 | Ek bilgi 4 |
| `EKBILGI5` | varchar | 100 | Ek bilgi 5 |
| `FIYAT_TIPI` | smallint |  | Fiyat tipi |
| `GRUP_KODU` | varchar | 10 | Grup kodu |
| `GECERLILIK_GUN` | smallint |  | Geçerlilik günü |
| `GECERLILIK_SAAT` | timestamp |  | Geçerlilik saati |
| `GRUP_1` | varchar | 20 | Grup 1 |
| `GRUP_2` | varchar | 20 | Grup 2 |
| `GRUP_3` | varchar | 20 | Grup 3 |
| `GRUP_4` | varchar | 20 | Grup 4 |
| `GRUP_5` | varchar | 20 | Grup 5 |
| `GRUP_6` | varchar | 20 | Grup 6 |
| `GRUP_7` | varchar | 20 | Grup 7 |
| `GRUP_8` | varchar | 20 | Grup 8 |
| `GRUP_9` | varchar | 20 | Grup 9 |
| `GRUP_10` | varchar | 20 | Grup 10 |
| `BLSTKODU` | bigint |  | Bağlı kaydın numarası (`STOK.BLKODU`) * |
| `GIRISTEFISYAZ` | smallint |  | Girişte fiş yazdırma seçeneği |
| `KISIBASIFISYAZ` | smallint |  | Kişi başı fiş yazdırma seçeneği |
| `VARSAYILANKISISAYISI` | smallint |  | Varsayılan kişi sayısı |
| `KREDILIKARTOLUSTUR` | smallint |  | Kredili kart oluşturma seçeneği |
| `KREDILIMITI` | double precision |  | Kredi limiti |
| `KARTNOBASAMAKSAYISI` | smallint |  | Kart numarasının basamak sayısı |
| `PESINTUTAR_KDV` | double precision |  | Peşin tutarın KDV'si |
| `KAPIKREDI1` | integer |  | 1. kapı kredisi |
| `KAPIKREDI2` | integer |  | 2. kapı kredisi |
| `KAPIKREDI3` | integer |  | 3. kapı kredisi |
| `KAPIKREDI4` | integer |  | 4. kapı kredisi |
| `KAPIKREDI5` | integer |  | 5. kapı kredisi |
| `GRUPLAR` | blob |  | Gruplar |
| `YEMEKKREDI` | integer |  | Yemek kredisi |
| `PESINTUTAR_OZELKOD` | varchar | 30 | Peşin tutarın özel kodu |
| `PESINTUTAR_ACIKLAMA` | varchar | 100 | Peşin tutar açıklaması |
| `PESINTUTAR_MUHKODU` | varchar | 30 | Peşin tutarın muhasebe kodu |
| `KAPIID1` | varchar | 100 | 1. kapının kimliği |
| `KAPIID2` | varchar | 100 | 2. kapının kimliği |
| `KAPIID3` | varchar | 100 | 3. kapının kimliği |
| `KAPIID4` | varchar | 100 | 4. kapının kimliği |
| `KAPIID5` | varchar | 100 | 5. kapının kimliği |
| `YEMEKKREDISTOKKODU` | varchar | 200 | Yemek kredisinin stok kodu |
| `ALTGRUP_KODU` | varchar | 10 | Alt grup kodu |
| `MALISORUMLUCARIKODU` | varchar | 30 | Mali sorumlunun cari kodu |
| `MALISORUMLUUCRET` | double precision |  | Mali sorumlu ücreti |
| `MALISORUMLUPARABIRIMI` | varchar | 6 | Mali sorumlu ücretinin para birimi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLSTKODU` | [`STOK`](01-stok-kart.md#stok) | BLKODU ile eşleşir |

## ADISYON_REZERVASYON

Masa rezervasyonları

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `ADI` | varchar | 50 | Ad |
| `SOYADI` | varchar | 50 | Soyad |
| `TICARI_UNVANI` | varchar | 250 | Ticari unvan |
| `TEL_1` | varchar | 20 | Telefon 1 |
| `TEL_2` | varchar | 20 | Telefon 2 |
| `CEP_TEL` | varchar | 20 | Cep telefonu |
| `ACIKLAMA` | varchar | 100 | Açıklama |
| `KAYDEDEN` | varchar | 20 | Kaydı açan kullanıcı |
| `DEGISTIREN` | varchar | 20 | Son değiştiren kullanıcı |
| `DEGISTIRME_TARIHI` | timestamp |  | Son değişiklik zamanı |
| `DURUMU` | varchar | 19 | Durum |
| `BLCRKODU` | bigint |  | Bağlı kaydın numarası (`CARI.BLKODU`) |
| `SUBE_KODU` | varchar | 30 | Şube kodu |
| `RZVTANIMI` | varchar | 50 | Rezervasyon tanımı |
| `RZVKAYITTARIHI` | timestamp |  | Rezervasyonun kayıt zamanı |
| `RZVTARIHI` | timestamp |  | Rezervasyon tarihi |
| `RZVSURESI` | integer |  | Rezervasyon süresi |
| `BLOKESURE` | integer |  | Bloke süresi |
| `KACKISI` | integer |  | Kişi sayısı |
| `BARKULUPGIRISTIPI` | varchar | 30 | Bar veya kulüp giriş tipi |
| `TAHMINIHASILAT` | double precision |  | Tahmini hasılat |
| `ALARM_TARIH` | timestamp |  | Alarm zamanı |
| `SMS_TARIH` | timestamp |  | SMS zamanı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLCRKODU` | [`CARI`](04-cari.md#cari) | BLKODU ile eşleşir |

## ADISYON_REZERVASYON_MASA

Rezervasyonun masaları

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `BLRZVKODU` | bigint |  | Bağlı kaydın numarası (`ADISYON_REZERVASYON.BLKODU`) |
| `MASAADI` | varchar | 20 | Masa adı |
| `KACKISI` | integer |  | Kişi sayısı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLRZVKODU` | [`ADISYON_REZERVASYON`](#adisyon_rezervasyon) | BLKODU ile eşleşir |

## MASA

Masa tanımları

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `MASAADI` | varchar | 20 | Masa adı |
| `ACIKLAMA` | varchar | 100 | Açıklama |
| `DURUMU` | integer |  | Durum |
| `SOL` | integer |  | Soldan konumu |
| `UST` | integer |  | Üst |
| `BLRZVKODU` | bigint |  | Bağlı kaydın numarası (`ADISYON_REZERVASYON.BLKODU`) |
| `SUBE_KODU` | varchar | 30 | Şube kodu |
| `OFFLINE_ID` | varchar | 32 | Çevrimdışı eşitleme kimliği |
| `MASAGRUBU` | varchar | 20 | Masa grubu |
| `KACKISILIK` | integer |  | Kaç kişilik olduğu |
| `VARSAYILANTARIFE` | varchar | 30 | Varsayılan tarife |
| `GIZLI` | smallint |  | Gizli seçeneği |
| `GARSONCAGRIDURUM` | integer |  | Garson çağrısının durumu |
| `GARSONCAGRIID` | varchar | 50 | Garson çağrısının kimliği |
| `VIP` | smallint |  | VIP seçeneği |
| `MASAACILIS` | timestamp |  | Masanın açılış zamanı |
| `KUVERBLSTKODU` | bigint |  | Bağlı kaydın numarası (`STOK.BLKODU`) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLRZVKODU` | [`ADISYON_REZERVASYON`](#adisyon_rezervasyon) | BLKODU ile eşleşir |
| `KUVERBLSTKODU` | [`STOK`](01-stok-kart.md#stok) | BLKODU ile eşleşir * |

## MASA_SURE_TARIFE

Süreli masa tarifeleri

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `TANIMI` | varchar | 30 | Tanım |
| `ACIKLAMA` | varchar | 100 | Açıklama |
| `SUBE_KODU` | varchar | 30 | Şube kodu |
| `OFFLINE_ID` | varchar | 32 | Çevrimdışı eşitleme kimliği |
| `BLSTKODU` | bigint |  | Bağlı kaydın numarası (`STOK.BLKODU`) |
| `GUN` | smallint |  | Gün |
| `BASLAMA` | timestamp |  | Başlangıç |
| `BITIS` | timestamp |  | Bitiş |
| `BIRIM_1` | integer |  | Birim 1 |
| `BIRIM_2` | integer |  | İkinci birim |
| `BIRIM_3` | integer |  | Birim 3 |
| `BIRIM_4` | integer |  | Birim 4 |
| `BIRIM_5` | integer |  | Birim 5 |
| `BIRIM_6` | integer |  | Birim 6 |
| `SURE01` | integer |  | 1. dilimin süresi |
| `SURE02` | integer |  | 2. dilimin süresi |
| `SURE03` | integer |  | 3. dilimin süresi |
| `SURE04` | integer |  | 4. dilimin süresi |
| `SURE05` | integer |  | 5. dilimin süresi |
| `SURE06` | integer |  | 6. dilimin süresi |
| `SURE07` | integer |  | 7. dilimin süresi |
| `SURE08` | integer |  | 8. dilimin süresi |
| `SURE09` | integer |  | 9. dilimin süresi |
| `SURE10` | integer |  | 10. dilimin süresi |
| `SURE11` | integer |  | 11. dilimin süresi |
| `SURE12` | integer |  | 12. dilimin süresi |
| `SURE13` | integer |  | 13. dilimin süresi |
| `SURE14` | integer |  | 14. dilimin süresi |
| `SURE15` | integer |  | 15. dilimin süresi |
| `SURE16` | integer |  | 16. dilimin süresi |
| `SURE17` | integer |  | 17. dilimin süresi |
| `SURE18` | integer |  | 18. dilimin süresi |
| `SURE19` | integer |  | 19. dilimin süresi |
| `SURE20` | integer |  | 20. dilimin süresi |
| `SURE21` | integer |  | 21. dilimin süresi |
| `SURE22` | integer |  | 22. dilimin süresi |
| `SURE23` | integer |  | 23. dilimin süresi |
| `SURE24` | integer |  | 24. dilimin süresi |
| `UCRET01` | double precision |  | 1. dilimin ücreti |
| `UCRET02` | double precision |  | 2. dilimin ücreti |
| `UCRET03` | double precision |  | 3. dilimin ücreti |
| `UCRET04` | double precision |  | 4. dilimin ücreti |
| `UCRET05` | double precision |  | 5. dilimin ücreti |
| `UCRET06` | double precision |  | 6. dilimin ücreti |
| `UCRET07` | double precision |  | 7. dilimin ücreti |
| `UCRET08` | double precision |  | 8. dilimin ücreti |
| `UCRET09` | double precision |  | 9. dilimin ücreti |
| `UCRET10` | double precision |  | 10. dilimin ücreti |
| `UCRET11` | double precision |  | 11. dilimin ücreti |
| `UCRET12` | double precision |  | 12. dilimin ücreti |
| `UCRET13` | double precision |  | 13. dilimin ücreti |
| `UCRET14` | double precision |  | 14. dilimin ücreti |
| `UCRET15` | double precision |  | 15. dilimin ücreti |
| `UCRET16` | double precision |  | 16. dilimin ücreti |
| `UCRET17` | double precision |  | 17. dilimin ücreti |
| `UCRET18` | double precision |  | 18. dilimin ücreti |
| `UCRET19` | double precision |  | 19. dilimin ücreti |
| `UCRET20` | double precision |  | 20. dilimin ücreti |
| `UCRET21` | double precision |  | 21. dilimin ücreti |
| `UCRET22` | double precision |  | 22. dilimin ücreti |
| `UCRET23` | double precision |  | 23. dilimin ücreti |
| `UCRET24` | double precision |  | 24. dilimin ücreti |
| `SONRAKIHERSAAT` | double precision |  | Sonraki her saatin ücreti |
| `SONRAKIDILIM` | smallint |  | Sonraki dilim |
| `BLMASTERKODU` | bigint |  | Ana tarifenin numarası |
| `TARIFETIPI` | smallint |  | Tarife tipi |
| `ACILISUCRETI` | double precision |  | Açılış ücreti |
| `ARTISUCRETI` | double precision |  | Artış ücreti |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLSTKODU` | [`STOK`](01-stok-kart.md#stok) | BLKODU ile eşleşir |

## HHOURS_TANIM

İndirimli saat (happy hour) tanımları

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `TANIMI` | varchar | 100 | Tanım |
| `HESAP` | varchar | 4 | Hesap |
| `TURU` | smallint |  | Tür |
| `DURUMU` | smallint |  | Durum |
| `BSL_TARIHI` | timestamp |  | Başlangıç tarihi |
| `BTS_TARIHI` | timestamp |  | Bitiş tarihi |
| `GECERLI_SUBELER` | blob |  | Geçerli olduğu şubeler |
| `SIRA` | integer |  | Sıra |
| `ACIKLAMA` | varchar | 200 | Açıklama |
| `CARI_GRUBU` | varchar | 35 | Cari ana grup |
| `CARI_ARA_GRUBU` | varchar | 35 | Cari ara grup |
| `CARI_ALT_GRUBU` | varchar | 35 | Cari alt grup |
| `CARI_OZEL_KODU1` | varchar | 20 | Cari özel kod 1 |
| `ZAMAN_TURU` | smallint |  | Zaman türü |
| `GUN_PTS` | smallint |  | Pazartesi geçerli mi? |
| `GUN_SAL` | smallint |  | Salı geçerli mi? |
| `GUN_CAR` | smallint |  | Çarşamba geçerli mi? |
| `GUN_PER` | smallint |  | Perşembe geçerli mi? |
| `GUN_CUM` | smallint |  | Cuma geçerli mi? |
| `GUN_CTS` | smallint |  | Cumartesi geçerli mi? |
| `GUN_PAZ` | smallint |  | Pazar geçerli mi? |
| `SAAT_PTS_1` | timestamp |  | Pazartesi saati 1 |
| `SAAT_PTS_2` | timestamp |  | Pazartesi saati 2 |
| `SAAT_SAL_1` | timestamp |  | Salı saati 1 |
| `SAAT_SAL_2` | timestamp |  | Salı saati 2 |
| `SAAT_CAR_1` | timestamp |  | Çarşamba saati 1 |
| `SAAT_CAR_2` | timestamp |  | Çarşamba saati 2 |
| `SAAT_PER_1` | timestamp |  | Perşembe saati 1 |
| `SAAT_PER_2` | timestamp |  | Perşembe saati 2 |
| `SAAT_CUM_1` | timestamp |  | Cuma saati 1 |
| `SAAT_CUM_2` | timestamp |  | Cuma saati 2 |
| `SAAT_CTS_1` | timestamp |  | Cumartesi saati 1 |
| `SAAT_CTS_2` | timestamp |  | Cumartesi saati 2 |
| `SAAT_PAZ_1` | timestamp |  | Pazar saati 1 |
| `SAAT_PAZ_2` | timestamp |  | Pazar saati 2 |
| `OFFLINE_GUID` | varchar | 40 | Çevrimdışı eşitleme kimliği |
| `GECERLI_MASA_GRUPLAR` | blob |  | Geçerli masa grupları |
| `GECERLI_MASALAR` | blob |  | Geçerli masalar |
| `CARI_BLKODU` | bigint |  | Bağlı kaydın numarası (`CARI.BLKODU`) |
| `HHOURS_BIRLESTIR` | smallint |  | İndirimli saatleri birleştirme seçeneği |
| `CRON_FORMUL` | varchar | 100 | Zamanlama formülü (cron) |
| `FISKOSUL_ANDOR` | smallint |  | Fiş koşullarını ve/veya ile bağlama |
| `KAMPKOSUL_ANDOR` | smallint |  | Kampanya koşullarını ve/veya ile bağlama |
| `KAMPKOSUL_TEKRARLI` | smallint |  | Kampanya koşulunu tekrarlama seçeneği |
| `KAMPKOSUL_MAXTEKRAR` | integer |  | Kampanya koşulunda en fazla tekrar |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `CARI_BLKODU` | [`CARI`](04-cari.md#cari) | BLKODU ile eşleşir * |

## HHOURS_INDIRIM

İndirimli saat indirimleri

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `BLMASKODU` | bigint |  | Bağlı olduğu üst kaydın numarası |
| `TURU` | smallint |  | Tür |
| `INDIRIM_TIPI` | smallint |  | İndirim tipi |
| `DEGER1` | double precision |  | Değer 1 |
| `OFFLINE_GUID` | varchar | 40 | Çevrimdışı eşitleme kimliği |
| `K_SUBE_KODU` | varchar | 30 | Koşuldaki şube kodu |
| `K_ADISYON_GRUBU` | varchar | 35 | Koşuldaki adisyon grubu |
| `K_ADISYON_GRUBU_ARA` | varchar | 35 | Koşuldaki adisyon ara grubu |
| `K_ADISYON_GRUBU_ALT` | varchar | 35 | Koşuldaki adisyon alt grubu |
| `K_BLSTKODU` | bigint |  | Bağlı kaydın numarası (`STOK.BLKODU`) |
| `K_BIRIMI` | varchar | 15 | Koşuldaki birim |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `K_BLSTKODU` | [`STOK`](01-stok-kart.md#stok) | BLKODU ile eşleşir * |

## HHOURS_FISKOSUL

İndirimli saatin fiş koşulları

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `BLMASKODU` | bigint |  | Bağlı olduğu üst kaydın numarası |
| `SART_TURU` | smallint |  | Şart türü |
| `DEGER1` | double precision |  | Değer 1 |
| `DEGER2` | double precision |  | Değer 2 |
| `OFFLINE_GUID` | varchar | 40 | Çevrimdışı eşitleme kimliği |
| `K_SUBE_KODU` | varchar | 30 | Koşuldaki şube kodu |
| `K_ADISYON_GRUBU` | varchar | 35 | Koşuldaki adisyon grubu |
| `K_ADISYON_GRUBU_ARA` | varchar | 35 | Koşuldaki adisyon ara grubu |
| `K_ADISYON_GRUBU_ALT` | varchar | 35 | Koşuldaki adisyon alt grubu |
| `K_BLSTKODU` | bigint |  | Bağlı kaydın numarası (`STOK.BLKODU`) |
| `K_BIRIMI` | varchar | 15 | Koşuldaki birim |
| `ZAMAN_ARALIK` | smallint |  | Zaman aralığı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `K_BLSTKODU` | [`STOK`](01-stok-kart.md#stok) | BLKODU ile eşleşir * |

## HHOURS_KAMPKOSUL

İndirimli saatin kampanya koşulları

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `BLMASKODU` | bigint |  | Bağlı olduğu üst kaydın numarası |
| `SART_TURU` | smallint |  | Şart türü |
| `DEGER1` | double precision |  | Değer 1 |
| `OFFLINE_GUID` | varchar | 40 | Çevrimdışı eşitleme kimliği |
| `K_SUBE_KODU` | varchar | 30 | Koşuldaki şube kodu |
| `K_ADISYON_GRUBU` | varchar | 35 | Koşuldaki adisyon grubu |
| `K_ADISYON_GRUBU_ARA` | varchar | 35 | Koşuldaki adisyon ara grubu |
| `K_ADISYON_GRUBU_ALT` | varchar | 35 | Koşuldaki adisyon alt grubu |
| `K_BLSTKODU` | bigint |  | Bağlı kaydın numarası (`STOK.BLKODU`) |
| `K_BIRIMI` | varchar | 15 | Koşuldaki birim |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `K_BLSTKODU` | [`STOK`](01-stok-kart.md#stok) | BLKODU ile eşleşir * |

## HHOURS_HAREKET

İndirimli saat hareketleri

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `ISLEMTURU` | smallint |  | İşlem türü |
| `BLFISKODU` | bigint |  | Bağlı kaydın numarası (`ADISYONFIS.BLKODU`) |
| `INDIRIM_TUTARI` | double precision |  | İndirim tutarı |
| `INDIRIM_TUTARI_DVZ` | double precision |  | İndirim tutarı (döviz) |
| `YENI_FIYATI` | double precision |  | Yeni fiyat |
| `OFFLINE_GUID` | varchar | 40 | Çevrimdışı eşitleme kimliği |
| `BLHRKODU` | bigint |  | Bağlı hareket satırının numarası |
| `BLHHKODU` | bigint |  | Bağlı kaydın numarası (`HHOURS_TANIM.BLKODU`) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLFISKODU` | [`ADISYONFIS`](#adisyonfis) | BLKODU ile eşleşir |
| `BLHHKODU` | [`HHOURS_TANIM`](#hhours_tanim) | BLKODU ile eşleşir * |

## EADISYONHR

e-Adisyon hareketleri

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `BLFISKODU` | bigint |  | Bağlı kaydın numarası (`ADISYONFIS.BLKODU`) |
| `BLCRKODU` | bigint |  | Bağlı kaydın numarası (`CARI.BLKODU`) |
| `BLFTKODU` | bigint |  | Bağlı kaydın numarası (`FATURA.BLKODU`) |
| `ADI` | varchar | 50 | Ad |
| `SOYADI` | varchar | 50 | Soyad |
| `TICARI_UNVANI` | varchar | 250 | Ticari unvan |
| `VERGI_DAIRESI` | varchar | 250 | Vergi dairesi |
| `VERGI_NO` | varchar | 20 | Vergi numarası |
| `TELEFON` | varchar | 20 | Telefon |
| `OKC_SERI_NO` | varchar | 30 | Yazarkasa seri numarası |
| `EADISYON_KULLAN` | smallint |  | e-Adisyon kullanma seçeneği |
| `EADISYON_DURUMU` | smallint |  | e-Adisyon durumu |
| `EADISYON_GUID` | varchar | 60 | e-Adisyon kimliği |
| `EADISYON_ADISYONNO` | varchar | 30 | e-Adisyon numarası |
| `EADISYON_ADISYONNO_GIB` | varchar | 30 | e-Adisyonun GİB numarası |
| `EADISYON_GOND_TARIHI` | timestamp |  | e-Adisyonun gönderim zamanı |
| `EADISYON_ACIKLAMA` | varchar | 250 | e-Adisyon açıklaması |
| `EADISYON_ENTEGRATOR` | smallint |  | e-Adisyon entegratörü |
| `EADISYON_BLSAYACKODU` | bigint |  | Bağlı kaydın numarası (`FATURAFISSAYAC.BLKODU`) |
| `EADISYON_OTO_GONDERIMI` | smallint |  | e-Adisyonu otomatik gönderme seçeneği |
| `EADISYON_OTO_GONDERIM_HATA` | varchar | 500 | e-Adisyon otomatik gönderim hatası |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLFISKODU` | [`ADISYONFIS`](#adisyonfis) | BLKODU ile eşleşir |
| `BLCRKODU` | [`CARI`](04-cari.md#cari) | BLKODU ile eşleşir |
| `BLFTKODU` | [`FATURA`](06-fatura.md#fatura) | BLKODU ile eşleşir |
| `EADISYON_BLSAYACKODU` | [`FATURAFISSAYAC`](06-fatura.md#faturafissayac) | BLKODU ile eşleşir * |

## KURYEHAKEDIS

Kurye hakedişleri

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `ACIKLAMA` | varchar | 250 | Açıklama |
| `SUBE_KODU` | varchar | 30 | Şube kodu |
| `OFFLINE_ID` | varchar | 32 | Çevrimdışı eşitleme kimliği |
| `BLGRKODU` | bigint |  | Bağlı grup kaydının numarası |
| `SAATUCRET1` | double precision |  | 1. saat ücreti |
| `PADET1` | integer |  | 1. basamağın paket adedi |
| `PUCRET1` | double precision |  | 1. basamağın paket ücreti |
| `PADET2` | integer |  | 2. basamağın paket adedi |
| `PUCRET2` | double precision |  | 2. basamağın paket ücreti |
| `PADET3` | integer |  | 3. basamağın paket adedi |
| `PUCRET3` | double precision |  | 3. basamağın paket ücreti |
| `PADET4` | integer |  | 4. basamağın paket adedi |
| `PUCRET4` | double precision |  | 4. basamağın paket ücreti |
| `PADET5` | integer |  | 5. basamağın paket adedi |
| `PUCRET5` | double precision |  | 5. basamağın paket ücreti |
| `PADET6` | integer |  | 6. basamağın paket adedi |
| `PUCRET6` | double precision |  | 6. basamağın paket ücreti |
| `PADET7` | integer |  | 7. basamağın paket adedi |
| `PUCRET7` | double precision |  | 7. basamağın paket ücreti |
| `PADET8` | integer |  | 8. basamağın paket adedi |
| `PUCRET8` | double precision |  | 8. basamağın paket ücreti |
| `PADET9` | integer |  | 9. basamağın paket adedi |
| `PUCRET9` | double precision |  | 9. basamağın paket ücreti |
| `PADET10` | integer |  | 10. basamağın paket adedi |
| `PUCRET10` | double precision |  | 10. basamağın paket ücreti |
| `PSONRAKIUCRET` | double precision |  | Sonraki paketlerin ücreti |

## KURYEPARATESLIM

Kuryenin teslim ettiği paralar

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `TARIHI` | timestamp |  | Tarih |
| `TUTAR` | double precision |  | Tutar |
| `ACIKLAMA` | varchar | 150 | Açıklama |
| `BLGRKODU` | bigint |  | Bağlı grup kaydının numarası |

## YSURUN

Yemek sitesi ürünleri

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `TIPI` | smallint |  | Tip |
| `ADI` | varchar | 250 | Ad |
| `ACIKLAMA` | varchar | 500 | Açıklama |
| `SIRA` | integer |  | Sıra |
| `GUNLER` | varchar | 50 | Günler |
| `FIYATI` | double precision |  | Fiyat |
| `REMOTEID` | varchar | 50 | Uzak sistemdeki kimlik |
| `BASSAAT` | varchar | 5 | Başlangıç saati |
| `BITSAAT` | varchar | 5 | Bitiş saati |
| `MINMIKTAR` | double precision |  | En az miktar |
| `MAXMIKTAR` | double precision |  | En çok miktar |
| `PRODUCTACTIVE` | varchar | 1 | Ürünün aktiflik durumu |
| `PRODUCTVARIANT` | varchar | 1 | Ürünün seçenekli olma durumu |
| `MENUTIPI` | smallint |  | Menü tipi |
| `YSGUID` | varchar | 40 | Yemeksepeti kimliği |
| `YSREFERENCEGUID` | varchar | 50 | Yemeksepeti referans kimliği |
| `YSREFERENCEGUID2` | varchar | 50 | İkinci Yemeksepeti referans kimliği |

## YSURUNDETAY

Yemek sitesi ürün ayrıntıları

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `BLMASKODU` | bigint |  | Bağlı olduğu üst kaydın numarası |
| `SIRA` | integer |  | Sıra |
| `FIYATI` | double precision |  | Fiyat |
| `REFERANSTIPI` | smallint |  | Referans tipi |
| `REFERANSBLKODU` | bigint |  | Referans kaydın numarası, türü `REFERANSTIPI` alanında yazar |
| `REFERANSADI` | varchar | 250 | Referansın adı |
| `YSGUID` | varchar | 40 | Yemeksepeti kimliği |
| `YSREFERENCEGUID` | varchar | 50 | Yemeksepeti referans kimliği |
| `YSREFERENCEGUID2` | varchar | 50 | İkinci Yemeksepeti referans kimliği |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLMASKODU` | [`YSURUN`](#ysurun) | BLKODU ile eşleşir * |

## YSURUNESLESME

Yemek sitesi ürün eşleştirmeleri

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `MENU` | smallint |  | Menü mü? |
| `BLSTKODU` | bigint |  | Bağlı kaydın numarası (`STOK.BLKODU`) |
| `STOK_BIRIMI2` | varchar | 15 | Stok ikinci birim |
| `BIRIM_ISLEM` | smallint |  | Birim işlemi |
| `BIRIM_KATSAYI` | double precision |  | Birim katsayısı |
| `REMOTEID` | varchar | 50 | Uzak sistemdeki kimlik |
| `YSGUID` | varchar | 40 | Yemeksepeti kimliği |
| `YSGUID2` | varchar | 40 | İkinci Yemeksepeti kimliği |
| `YSGUID3` | varchar | 40 | Üçüncü Yemeksepeti kimliği |
| `URUN_ERPTIPI` | smallint |  | Ürünün programdaki tipi |
| `DETAY_BLKODU` | bigint |  | Bağlı kaydın numarası (`YSURUNDETAY.BLKODU`) |
| `DETAY_ACKBLKODU` | bigint |  | Detay açıklamasının kayıt numarası |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLSTKODU` | [`STOK`](01-stok-kart.md#stok) | BLKODU ile eşleşir |
| `DETAY_BLKODU` | [`YSURUNDETAY`](#ysurundetay) | BLKODU ile eşleşir * |

## TSMLOG

Yazarkasa (TSM) işlem günlüğü

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `KAYIT_TARIHI` | timestamp |  | Kayıt zamanı |
| `BLFISKODU` | bigint |  | Bağlı kaydın numarası (`ADISYONFIS.BLKODU`) |
| `MASAADI` | varchar | 20 | Masa adı |
| `SICILNO` | varchar | 50 | Yazarkasa sicil numarası |
| `LOGTIPI` | smallint |  | Log tipi |
| `ODEMENO` | bigint |  | Ödeme numarası |
| `ODEMETUTAR` | double precision |  | Ödeme tutarı |
| `ACIKLAMA` | varchar | 250 | Açıklama |
| `OKUNDU` | smallint |  | Okunma durumu |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLFISKODU` | [`ADISYONFIS`](#adisyonfis) | BLKODU ile eşleşir * |
