# Stok Hareketleri ve Depo Modülü

[← Ana sayfa](../README.md) · 16 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`STOKHR`](#stokhr) | Stok hareketleri (giriş ve çıkış) | 64 |
| [`STOKHR_MALIYET`](#stokhr_maliyet) | Stok hareketlerinin maliyetleri | 9 |
| [`STOK_DETAY_HAREKET`](#stok_detay_hareket) | Stok ayrıntı hareketleri | 20 |
| [`DEPO`](#depo) | Depo tanımları | 14 |
| [`STOK_DEPO`](#stok_depo) | Stokun depodaki yeri ve en az, en çok miktarları | 12 |
| [`DEPO_LOKASYON_TANIM`](#depo_lokasyon_tanim) | Depo içi lokasyon (raf, göz) tanımları | 9 |
| [`DEPO_LOKASYONHR`](#depo_lokasyonhr) | Depo lokasyon hareketleri | 12 |
| [`STOK_BLOKE`](#stok_bloke) | Bloke edilen (ayrılan) stok miktarları | 16 |
| [`STOK_SAYIM_SONUC`](#stok_sayim_sonuc) | Stok sayım fişleri | 15 |
| [`STOK_SAYIM_SONUC_DT`](#stok_sayim_sonuc_dt) | Stok sayım fişinin satırları | 9 |
| [`STOKDEPO_SAYIM`](#stokdepo_sayim) | Depo sayım kayıtları | 12 |
| [`SERI_NO`](#seri_no) | Seri numaraları | 41 |
| [`SERILOT_NUMARA_TANIM`](#serilot_numara_tanim) | Seri ve lot numarası üretme tanımları | 3 |
| [`SARFMLZM_FISI`](#sarfmlzm_fisi) | Sarf malzeme fişleri | 22 |
| [`SARFMLZM_FISI_DETAY`](#sarfmlzm_fisi_detay) | Sarf malzeme fişinin satırları | 30 |
| [`STOK_SIPARIS_LISTESI`](#stok_siparis_listesi) | Sipariş edilecek stokların listesi | 21 |

## STOKHR

Stok hareketleri (giriş ve çıkış)

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `BLSTKODU` | bigint |  | Bağlı kaydın numarası (`STOK.BLKODU`) |
| `TUTAR_TURU` | smallint |  | Hareketin yönü (1 giriş, 0 çıkış) |
| `TARIHI` | timestamp |  | Tarih |
| `EVRAK_NO` | varchar | 20 | Evrak numarası |
| `ACIKLAMA` | varchar | 100 | Açıklama |
| `MIKTARI` | double precision |  | Miktar |
| `KPB_TUTARI` | double precision |  | Tutar (yerel para) |
| `KPB_FIYATI` | double precision |  | Fiyat (yerel para) |
| `DOVIZ_TUTARI` | double precision |  | Döviz tutarı |
| `DOVIZ_FIYATI` | double precision |  | Dövizli fiyat |
| `OZEL_KODU` | varchar | 20 | Özel kod |
| `CARIKODU` | varchar | 30 | Cari kodu |
| `DOVIZ_KULLAN` | smallint |  | Döviz kullanılıyor mu? |
| `KPBDVZ` | smallint |  | Belge yerel parayla mı dövizle mi işlendi |
| `DOVIZ_BIRIMI` | varchar | 4 | Döviz birimi |
| `DOVIZ_HES_ISLE` | smallint |  | Döviz hesabına işlensin mi? |
| `DOVIZ_ALIS` | double precision |  | Belge anındaki alış kuru |
| `DOVIZ_SATIS` | double precision |  | Belge anındaki satış kuru |
| `DEPO_ADI` | varchar | 30 | Depo adı |
| `MIKTAR_2` | double precision |  | İkinci birimle miktar |
| `KPB_GMIK` | double precision |  | Giren miktar (yerel para) |
| `KPB_CMIK` | double precision |  | Çıkan miktar (yerel para) |
| `KPB_GTUT` | double precision |  | Giriş tutarı (yerel para) |
| `KPB_CTUT` | double precision |  | Çıkış tutarı (yerel para) |
| `DVZ_GMIK` | double precision |  | Giren miktar (döviz) |
| `DVZ_CMIK` | double precision |  | Çıkan miktar (döviz) |
| `DVZ_GTUT` | double precision |  | Giriş tutarı (döviz) |
| `DVZ_CTUT` | double precision |  | Çıkış tutarı (döviz) |
| `ENTEGRASYON` | varchar | 30 | Hareketi oluşturan modülün bağlantı bilgisi |
| `DEVIR` | smallint |  | Devir kaydı mı? |
| `IADE` | smallint |  | İade mi? |
| `SILINDI` | smallint |  | Silindi mi? Raporda `SILINDI = 0` süzün |
| `KAYDEDEN` | varchar | 20 | Kaydı açan kullanıcı |
| `DEGISTIREN` | varchar | 20 | Son değiştiren kullanıcı |
| `DEGISTIRME_TARIHI` | timestamp |  | Son değişiklik zamanı |
| `EKBILGI_1` | varchar | 30 | Ek bilgi 1 |
| `EKBILGI_2` | varchar | 30 | Ek bilgi 2 |
| `EKBILGI_3` | varchar | 30 | Ek bilgi 3 |
| `EKBILGI_4` | varchar | 30 | Ek bilgi 4 |
| `MALIYETE_EKLE` | smallint |  | Maliyete eklensin mi? |
| `BIRIM_2` | varchar | 15 | İkinci birim |
| `ANA_STOKKODU` | varchar | 30 | Ana stokun kodu |
| `SUBE_KODU` | varchar | 30 | Şube kodu |
| `GM_ENTEGRASYON` | smallint |  | Genel muhasebeye aktarım bilgisi |
| `TRANSFER_IRSALIYESI` | smallint |  | Transfer irsaliyesi mi? |
| `EK_MALIYET_KPB` | double precision |  | Ek maliyet (yerel para) |
| `EK_MALIYET_DVZ` | double precision |  | Ek maliyet (döviz) |
| `OFFLINE_DURUM` | smallint |  | Çevrimdışı eşitleme durumu |
| `BLFHKODU` | bigint |  | Bağlı kaydın numarası (`FATURAHR.BLKODU`) |
| `SOURCE_APP` | varchar | 20 | Kaydı oluşturan uygulama |
| `KAYIT_TARIHI` | timestamp |  | Kayıt zamanı |
| `VARYANT_KODU` | varchar | 50 | Varyant kodu |
| `VARYANT_ACIKLAMA` | varchar | 200 | Varyant açıklaması |
| `BLDEPOTRS_KODU` | bigint |  | Depo transferi kaydının numarası |
| `BLSAYIMKODU` | bigint |  | Bağlı kaydın numarası (`STOK_SAYIM_SONUC.BLKODU`) |
| `KPB_GMIK_M` | double precision |  | Ana para birimi hesabında giren miktar |
| `KPB_GFYT_M` | double precision |  | Ana para biriminde giriş fiyatı |
| `KPB_CMIK_M` | double precision |  | Ana para birimi hesabında çıkan miktar |
| `KPB_CFYT_M` | double precision |  | Ana para biriminde çıkış fiyatı |
| `DVZ_GMIK_M` | double precision |  | Döviz hesabında giren miktar |
| `DVZ_GFYT_M` | double precision |  | Döviz olarak giriş fiyatı |
| `DVZ_CMIK_M` | double precision |  | Döviz hesabında çıkan miktar |
| `DVZ_CFYT_M` | double precision |  | Döviz olarak çıkış fiyatı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLSTKODU` | [`STOK`](01-stok-kart.md#stok) | BLKODU ile eşleşir |
| `BLFHKODU` | [`FATURAHR`](06-fatura.md#faturahr) | BLKODU ile eşleşir |
| `BLSAYIMKODU` | [`STOK_SAYIM_SONUC`](#stok_sayim_sonuc) | BLKODU ile eşleşir |

## STOKHR_MALIYET

Stok hareketlerinin maliyetleri

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `BLSTKODU` | bigint |  | Bağlı kaydın numarası (`STOK.BLKODU`) |
| `BAG_KODU` | varchar | 30 | Bağlantı kodu |
| `ISLEM_TIPI` | smallint |  | İşlem tipi |
| `MIKTARI` | double precision |  | Miktar |
| `KPB_FIYATI` | double precision |  | Fiyat (yerel para) |
| `DVZ_FIYATI` | double precision |  | Fiyat (döviz) |
| `SILINDI` | smallint |  | Silindi mi? Raporda `SILINDI = 0` süzün |
| `BLHRKODU` | bigint |  | Bağlı hareket satırının numarası |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLSTKODU` | [`STOK`](01-stok-kart.md#stok) | BLKODU ile eşleşir |

## STOK_DETAY_HAREKET

Stok ayrıntı hareketleri

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `STOK_TIPI` | smallint |  | Stok tipi |
| `MODUL` | varchar | 30 | Modül |
| `BLMASKODU` | bigint |  | Bağlı olduğu üst kaydın numarası |
| `BLSTKODU` | bigint |  | Bağlı kaydın numarası (`STOK.BLKODU`) |
| `STOKKODU` | varchar | 30 | Stok kodu |
| `STOK_ADI` | varchar | 250 | Stok adı |
| `OZEL_DEGER` | varchar | 50 | Özel değer |
| `FARK_TUTARI` | double precision |  | Fark tutarı |
| `ACIKLAMA` | varchar | 100 | Açıklama |
| `TANIMI` | varchar | 50 | Tanım |
| `HESAP` | varchar | 4 | Hesap |
| `BIRIM_FIYATI` | double precision |  | Birim fiyatı |
| `MIKTARI` | double precision |  | Miktar |
| `BLHRKODU` | bigint |  | Bağlı hareket satırının numarası |
| `BLDETAY_KODU` | smallint |  | Ek detay kaydının numarası |
| `BLDETAY_PARENTKODU` | bigint |  | Üst ek detay kaydının numarası |
| `OZEL_DEGER_BLKODU` | bigint |  | Özel değer kaydının numarası |
| `ZORUNLU_TANIM` | smallint |  | Zorunlu tanım seçeneği |
| `PARENT_TANIMI` | varchar | 50 | Üst kaydın tanımı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLMASKODU` | [`STOK`](01-stok-kart.md#stok) | BLKODU ile eşleşir * |
| `BLSTKODU` | [`STOK`](01-stok-kart.md#stok) | BLKODU ile eşleşir |

## DEPO

Depo tanımları

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `DEPO_ADI` | varchar | 30 | Depo adı |
| `YETKILISI` | varchar | 101 | Yetkili kişi |
| `TELEFON` | varchar | 20 | Telefon |
| `FAKS` | varchar | 20 | Faks |
| `ADRESI` | varchar | 250 | Adres |
| `KAYDEDEN` | varchar | 20 | Kaydı açan kullanıcı |
| `DEGISTIREN` | varchar | 20 | Son değiştiren kullanıcı |
| `DEGISTIRME_TARIHI` | timestamp |  | Son değişiklik zamanı |
| `TERMINALLER` | blob |  | Kullanabilen terminaller |
| `KULLANICILAR` | blob |  | Kullanabilen kullanıcılar |
| `SUBE_KODU` | varchar | 30 | Şube kodu |
| `AKTIF` | smallint |  | Aktif mi? (1 aktif, 0 pasif) |
| `KAYIT_TARIHI` | timestamp |  | Kayıt zamanı |

## STOK_DEPO

Stokun depodaki yeri ve en az, en çok miktarları

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `BLSTKODU` | bigint |  | Bağlı kaydın numarası (`STOK.BLKODU`) |
| `KORIDOR_NO` | varchar | 10 | Koridor numarası |
| `RAF_NO` | varchar | 10 | Raf numarası |
| `YER_NO` | varchar | 10 | Yer numarası |
| `DEPO_ADI` | varchar | 30 | Depo adı |
| `MIKTAR_MINIMUM` | double precision |  | En az miktar |
| `MIKTAR_MAXIMUM` | double precision |  | En çok miktar |
| `SIPARIS_EKLE` | smallint |  | Otomatik sipariş açılsın mı? |
| `SIPARIS_MINIMUM_MIKTAR` | double precision |  | En az sipariş miktarı |
| `SIPARIS_EKLENECEK_MIKTAR` | double precision |  | Siparişe eklenecek miktar |
| `SIPARIS_DURUMU` | smallint |  | Sipariş durumu |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLSTKODU` | [`STOK`](01-stok-kart.md#stok) | BLKODU ile eşleşir |

## DEPO_LOKASYON_TANIM

Depo içi lokasyon (raf, göz) tanımları

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `BLMASKODU` | bigint |  | Bağlı olduğu üst kaydın numarası |
| `KODU` | varchar | 30 | Kod |
| `TANIMI` | varchar | 100 | Tanım |
| `SIRALAMA` | smallint |  | Sıralama |
| `UST_KODU` | varchar | 30 | Üst kaydın kodu |
| `DEPO_ADI` | varchar | 30 | Depo adı |
| `KONUM_X` | integer |  | Yatay konum |
| `KONUM_Y` | integer |  | Dikey konum |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLMASKODU` | [`DEPO`](#depo) | BLKODU ile eşleşir * |

## DEPO_LOKASYONHR

Depo lokasyon hareketleri

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `BLMASKODU` | bigint |  | Bağlı olduğu üst kaydın numarası |
| `BLSTKODU` | bigint |  | Bağlı kaydın numarası (`STOK.BLKODU`) |
| `TARIHI` | timestamp |  | Tarih |
| `MIKTARI` | double precision |  | Miktar |
| `TUTAR_TURU` | smallint |  | Hareketin yönü (1 giriş, 0 çıkış) |
| `EVRAK_NO` | varchar | 30 | Evrak numarası |
| `KAYDEDEN` | varchar | 20 | Kaydı açan kullanıcı |
| `DEGISTIREN` | varchar | 20 | Son değiştiren kullanıcı |
| `DEGISTIRME_TARIHI` | timestamp |  | Son değişiklik zamanı |
| `VARYANT_KODU` | varchar | 50 | Varyant kodu |
| `VARYANT_ACIKLAMA` | varchar | 200 | Varyant açıklaması |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLMASKODU` | [`DEPO`](#depo) | BLKODU ile eşleşir * |
| `BLSTKODU` | [`STOK`](01-stok-kart.md#stok) | BLKODU ile eşleşir |

## STOK_BLOKE

Bloke edilen (ayrılan) stok miktarları

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `BLSTKODU` | bigint |  | Bağlı kaydın numarası (`STOK.BLKODU`) |
| `BLCRKODU` | bigint |  | Bağlı kaydın numarası (`CARI.BLKODU`) |
| `GECERLILIK_TARIHI` | timestamp |  | Geçerlilik tarihi |
| `BAG_NO` | varchar | 30 | Bağlantı numarası (aynı işlemin kayıtlarını eşler) |
| `MODUL` | varchar | 30 | Modül |
| `EVRAK_NO` | varchar | 30 | Evrak numarası |
| `SILINDI` | smallint |  | Silindi mi? Raporda `SILINDI = 0` süzün |
| `GIREN_MIKTAR` | double precision |  | Giren miktar |
| `CIKAN_MIKTAR` | double precision |  | Çıkan miktar |
| `SUBE_KODU` | varchar | 30 | Şube kodu |
| `DEPO_ADI` | varchar | 30 | Depo adı |
| `ANA_STOKKODU` | varchar | 30 | Ana stokun kodu |
| `OFFLINE_GUID` | varchar | 40 | Çevrimdışı eşitleme kimliği |
| `OFFLINE_DURUM` | smallint |  | Çevrimdışı eşitleme durumu |
| `VARYANT_KODU` | varchar | 50 | Varyant kodu |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLSTKODU` | [`STOK`](01-stok-kart.md#stok) | BLKODU ile eşleşir |
| `BLCRKODU` | [`CARI`](04-cari.md#cari) | BLKODU ile eşleşir |

## STOK_SAYIM_SONUC

Stok sayım fişleri

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `DEPO_ADI` | varchar | 30 | Depo adı |
| `SUBE_KODU` | varchar | 30 | Şube kodu |
| `ISLEM_TARIHI` | timestamp |  | İşlem tarihi |
| `ACIKLAMA` | varchar | 100 | Açıklama |
| `GM_ENTEGRASYON` | smallint |  | Genel muhasebeye aktarım bilgisi |
| `GM_HESKODU_BORC` | varchar | 30 | Borç muhasebe hesap kodu |
| `GM_HESKODU_ALACAK` | varchar | 30 | Alacak muhasebe hesap kodu |
| `TOPLAM_TUTAR` | double precision |  | Toplam tutar |
| `KAYDEDEN` | varchar | 20 | Kaydı açan kullanıcı |
| `KAYIT_TARIHI` | timestamp |  | Kayıt zamanı |
| `MALIYET_TIPI` | smallint |  | Maliyet tipi |
| `HESAP` | varchar | 6 | Hesap |
| `OFFLINE_DURUM` | smallint |  | Çevrimdışı eşitleme durumu |
| `OFFLINE_GUID` | varchar | 40 | Çevrimdışı eşitleme kimliği |

## STOK_SAYIM_SONUC_DT

Stok sayım fişinin satırları

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `BLMASKODU` | bigint |  | Bağlı olduğu üst kaydın numarası |
| `BLSTKODU` | bigint |  | Bağlı kaydın numarası (`STOK.BLKODU`) |
| `MIKTARI_ENV` | double precision |  | Envanter miktarı |
| `MIKTARI_SAYIM` | double precision |  | Sayım miktarı |
| `MIKTARI_FARK` | double precision |  | Miktar farkı |
| `BIRIM_FIYATI` | double precision |  | Birim fiyatı |
| `TOPLAM_TUTAR` | double precision |  | Toplam tutar |
| `VARYANT_KODU` | varchar | 50 | Varyant kodu |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLMASKODU` | [`STOK_SAYIM_SONUC`](#stok_sayim_sonuc) | BLKODU ile eşleşir * |
| `BLSTKODU` | [`STOK`](01-stok-kart.md#stok) | BLKODU ile eşleşir |

## STOKDEPO_SAYIM

Depo sayım kayıtları

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `BLSTKODU` | bigint |  | Bağlı kaydın numarası (`STOK.BLKODU`) |
| `MIKTARI` | double precision |  | Miktar |
| `BIRIMI` | varchar | 15 | Birim |
| `DEPO_ADI` | varchar | 30 | Depo adı |
| `TARIHI` | timestamp |  | Tarih |
| `KAYDEDEN` | varchar | 20 | Kaydı açan kullanıcı |
| `DURUMU` | smallint |  | Durum |
| `ACIKLAMA` | varchar | 50 | Açıklama |
| `SERINO` | varchar | 40 | Seri numarası |
| `SOURCE_APP` | varchar | 20 | Kaydı oluşturan uygulama |
| `BLSAYIMKODU` | bigint |  | Bağlı kaydın numarası (`STOK_SAYIM_SONUC.BLKODU`) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLSTKODU` | [`STOK`](01-stok-kart.md#stok) | BLKODU ile eşleşir |
| `BLSAYIMKODU` | [`STOK_SAYIM_SONUC`](#stok_sayim_sonuc) | BLKODU ile eşleşir |

## SERI_NO

Seri numaraları

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `BLSTKODU` | bigint |  | Bağlı kaydın numarası (`STOK.BLKODU`) |
| `BLFHKODU` | bigint |  | Bağlı kaydın numarası (`FATURAHR.BLKODU`) |
| `ISLEM_TURU` | smallint |  | İşlem türü |
| `SERINO` | varchar | 100 | Seri numarası |
| `ANA_SERINO` | varchar | 100 | Ana seri numarası |
| `CARIKODU` | varchar | 30 | Cari kodu |
| `TARIHI` | timestamp |  | Tarih |
| `OZEL_KODU` | varchar | 20 | Özel kod |
| `ACIKLAMA` | varchar | 60 | Açıklama |
| `GARANTI_TARIHI` | timestamp |  | Garanti tarihi |
| `SERVIS_NO` | varchar | 30 | Servis fişi numarası |
| `FATURA_NO` | varchar | 30 | Fatura numarası |
| `SILINDI` | smallint |  | Silindi mi? Raporda `SILINDI = 0` süzün |
| `KAYDEDEN` | varchar | 20 | Kaydı açan kullanıcı |
| `DEGISTIREN` | varchar | 20 | Son değiştiren kullanıcı |
| `DEGISTIRME_TARIHI` | timestamp |  | Son değişiklik zamanı |
| `BAG_NO` | varchar | 30 | Bağlantı numarası (aynı işlemin kayıtlarını eşler) |
| `ESKI_SERINO` | varchar | 40 | Eski seri numarası |
| `SUBE_KODU` | varchar | 30 | Şube kodu |
| `GARANTI_ACIKLAMA` | varchar | 200 | Garanti açıklaması |
| `DEPO_ADI` | varchar | 30 | Depo adı |
| `OFFLINE_DURUM` | smallint |  | Çevrimdışı eşitleme durumu |
| `MIKTARI` | double precision |  | Miktar |
| `BLSHKODU` | bigint |  | Bağlı kaydın numarası (`STOKHR.BLKODU`) |
| `SON_KULLANMA_TARIHI` | timestamp |  | Son kullanma tarihi |
| `KAYIT_TARIHI` | timestamp |  | Kayıt zamanı |
| `URETIM_TARIHI` | timestamp |  | Üretim tarihi |
| `GARANTIDE` | smallint |  | Garantide olma durumu |
| `GARANTIYE_GIDIS` | timestamp |  | Garantiye gidiş tarihi |
| `GARANTIDEN_DONUS` | timestamp |  | Garantiden dönüş tarihi |
| `GARANTIDEN_DEGISTI` | smallint |  | Garantiden değişim durumu |
| `GARANTI_BLCRKODU` | bigint |  | Bağlı kaydın numarası (`CARI.BLKODU`) |
| `IZLEME_TIPI` | smallint |  | İzleme tipi |
| `MLY_KPB_FIYATI` | double precision |  | Ana para biriminde maliyet fiyatı |
| `MLY_KPB_EK_MALIYET` | double precision |  | Ana para biriminde ek maliyet |
| `MLY_DOVIZ_FIYATI` | double precision |  | Döviz olarak maliyet fiyatı |
| `MLY_DOVIZ_BIRIMI` | varchar | 6 | Maliyetin döviz birimi |
| `MLY_DOVIZ_KULLAN` | smallint |  | Maliyette döviz kullanma seçeneği |
| `MLY_DOVIZ_HES_ISLE` | smallint |  | Maliyeti döviz hesabına işleme seçeneği |
| `MLY_DOVIZ_EK_MALIYET` | double precision |  | Döviz olarak ek maliyet |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLSTKODU` | [`STOK`](01-stok-kart.md#stok) | BLKODU ile eşleşir |
| `BLFHKODU` | [`FATURAHR`](06-fatura.md#faturahr) | BLKODU ile eşleşir |
| `BLSHKODU` | [`STOKHR`](#stokhr) | BLKODU ile eşleşir |
| `GARANTI_BLCRKODU` | [`CARI`](04-cari.md#cari) | BLKODU ile eşleşir * |

## SERILOT_NUMARA_TANIM

Seri ve lot numarası üretme tanımları

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `MODUL_KODU` | varchar | 20 | Modül kodu |
| `FORMUL` | varchar | 200 | Formül |

## SARFMLZM_FISI

Sarf malzeme fişleri

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `KAYIT_TURU` | smallint |  | Kayıt türü |
| `KAYIT_TARIHI` | timestamp |  | Kayıt zamanı |
| `EVRAK_NO` | varchar | 30 | Evrak numarası |
| `OZEL_KODU` | varchar | 20 | Özel kod |
| `DEPO_ADI` | varchar | 30 | Depo adı |
| `DOVIZ_KULLAN` | smallint |  | Döviz kullanılıyor mu? |
| `DVZ_HSISLE_STOK` | smallint |  | Stok hesabına işlenecek tutar (döviz) |
| `DOVIZ_BIRIMI` | varchar | 4 | Döviz birimi |
| `ACIKLAMA` | varchar | 250 | Açıklama |
| `SUBE_KODU` | varchar | 30 | Şube kodu |
| `KAYDEDEN` | varchar | 20 | Kaydı açan kullanıcı |
| `DEGISTIREN` | varchar | 20 | Son değiştiren kullanıcı |
| `DEGISTIRME_TARIHI` | timestamp |  | Son değişiklik zamanı |
| `EDF_BELGE_TURU` | varchar | 30 | e-Defter belge türü |
| `EDF_BELGE_TURU_DIG` | varchar | 30 | e-Defter diğer belge türü açıklaması |
| `SMFISI_TANIMI` | varchar | 150 | Sarf malzeme fişinin tanımı |
| `TOP_MIKTARI` | double precision |  | Toplam miktar |
| `TOP_MIKTARI_2` | double precision |  | İkinci toplam miktar |
| `TOP_KPB_TUTARI` | double precision |  | Ana para biriminde toplam tutar |
| `TOP_DVZ_TUTARI` | double precision |  | Döviz olarak toplam tutar |
| `YEVMIYE_BELGETURU` | varchar | 10 | Yevmiye belge türü |

## SARFMLZM_FISI_DETAY

Sarf malzeme fişinin satırları

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `BLSTKODU` | bigint |  | Bağlı kaydın numarası (`STOK.BLKODU`) |
| `STOKKODU` | varchar | 30 | Stok kodu |
| `STOK_ADI` | varchar | 250 | Stok adı |
| `DEPO_ADI` | varchar | 30 | Depo adı |
| `OZEL_KODU` | varchar | 20 | Özel kod |
| `ISLEM_TARIHI` | timestamp |  | İşlem tarihi |
| `BIRIM_CARPANI` | double precision |  | Birim çevrim çarpanı |
| `BIRIMLER` | blob |  | Birim bilgileri |
| `KPBDVZ` | smallint |  | Belge yerel parayla mı dövizle mi işlendi |
| `DVZ_HSISLE_STOK` | smallint |  | Stok hesabına işlenecek tutar (döviz) |
| `DOVIZ_BIRIMI` | varchar | 4 | Döviz birimi |
| `DOVIZ_ALIS` | double precision |  | Belge anındaki alış kuru |
| `DOVIZ_SATIS` | double precision |  | Belge anındaki satış kuru |
| `BIRIMI` | varchar | 15 | Birim |
| `BIRIMI_2` | varchar | 15 | İkinci birim |
| `MIKTARI` | double precision |  | Miktar |
| `MIKTARI_2` | double precision |  | İkinci birimle miktar |
| `FIYATI` | double precision |  | Fiyat |
| `KPB_FIYATI` | double precision |  | Fiyat (yerel para) |
| `DVZ_FIYATI` | double precision |  | Fiyat (döviz) |
| `KPB_TUTARI` | double precision |  | Tutar (yerel para) |
| `DVZ_TUTARI` | double precision |  | Tutar (döviz) |
| `SATIR_ACIKLAMASI` | varchar | 100 | Satır açıklaması |
| `MUH_KODU_GENEL` | varchar | 30 | Muhasebe hesap kodu |
| `BARKODU` | varchar | 100 | Barkod |
| `SERINO_KULLAN` | smallint |  | Seri numarası kullanılıyor mu? |
| `MASRAF_MERKEZI` | varchar | 30 | Masraf merkezi |
| `BLSMFKODU` | bigint |  | Bağlı kaydın numarası (`SARFMLZM_FISI.BLKODU`) |
| `BELGETURU_KODU` | varchar | 10 | Belge türü kodu |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLSTKODU` | [`STOK`](01-stok-kart.md#stok) | BLKODU ile eşleşir |
| `BLSMFKODU` | [`SARFMLZM_FISI`](#sarfmlzm_fisi) | BLKODU ile eşleşir * |

## STOK_SIPARIS_LISTESI

Sipariş edilecek stokların listesi

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `BLSTKODU` | bigint |  | Bağlı kaydın numarası (`STOK.BLKODU`) |
| `MIKTARI` | double precision |  | Miktar |
| `EVRAK_NO` | varchar | 30 | Evrak numarası |
| `DURUMU` | smallint |  | Durum |
| `ACIKLAMA` | varchar | 100 | Açıklama |
| `KAYDEDEN` | varchar | 20 | Kaydı açan kullanıcı |
| `DEGISTIREN` | varchar | 20 | Son değiştiren kullanıcı |
| `BAGKODU` | varchar | 30 | Bağlantı kodu |
| `SUBE_KODU` | varchar | 30 | Şube kodu |
| `TARIHI` | timestamp |  | Tarih |
| `DEGISTIRME_TARIHI` | timestamp |  | Son değişiklik zamanı |
| `SIPARIS_TURU` | smallint |  | Sipariş türü (1 satış, 2 alış) |
| `TERMIN_TARIHI` | timestamp |  | Termin tarihi |
| `OZEL_KODU` | varchar | 20 | Özel kod |
| `BIRIMI` | varchar | 15 | Birim |
| `VARYANT_KODU` | varchar | 50 | Varyant kodu |
| `BLTEDKODU` | bigint |  | Tedarikçinin kayıt numarası |
| `TLP_DEPO_ADI` | varchar | 30 | Talep eden deponun adı |
| `HDF_SUBE_KODU` | varchar | 30 | Hedef şube kodu |
| `HDF_DEPO_ADI` | varchar | 30 | Hedef deponun adı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLSTKODU` | [`STOK`](01-stok-kart.md#stok) | BLKODU ile eşleşir |
