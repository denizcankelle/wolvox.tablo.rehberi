# Stok Kartları Modülü

[← Ana sayfa](../README.md) · 30 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`STOK`](#stok) | Stok kartları | 117 |
| [`STOK_BARKOD`](#stok_barkod) | Stok kartının ek barkodları | 7 |
| [`STOK_BIRIMLERI`](#stok_birimleri) | Stok kartının ek birimleri ve çevrim katsayıları | 4 |
| [`STOK_TEDARIKCI`](#stok_tedarikci) | Stokun alındığı tedarikçiler | 7 |
| [`STOK_ALTERNATIF`](#stok_alternatif) | Bir stokun yerine kullanılabilecek stoklar | 4 |
| [`STOK_ALT_URUNLER`](#stok_alt_urunler) | Stok kartının alt ürünleri | 8 |
| [`STOK_UYUMLU_MARKALAR`](#stok_uyumlu_markalar) | Stokla uyumlu marka ve modeller | 6 |
| [`STOK_KATEGORI`](#stok_kategori) | Stok kategorileri | 5 |
| [`STOK_EK_DETAY`](#stok_ek_detay) | Stok kartının ek bilgileri | 16 |
| [`STOK_OZELLIK_TANIM`](#stok_ozellik_tanim) | Stok özellik tanımları | 3 |
| [`STOK_OZELLIK_TANIM_DT`](#stok_ozellik_tanim_dt) | Stok özellik tanımının değerleri | 6 |
| [`STOK_KAREKOD_TANIM`](#stok_karekod_tanim) | Karekod okuma tanımları | 6 |
| [`STOK_ETICVARYANT`](#stok_eticvaryant) | Stokun e-ticaret varyantları | 3 |
| [`STOK_PAKET`](#stok_paket) | Paket (set) ürün tanımları | 23 |
| [`STOK_PAKET_DT`](#stok_paket_dt) | Paket ürünün içindeki stoklar | 11 |
| [`STOK_PAKET_DT_SRV`](#stok_paket_dt_srv) | Paket ürünün servis satırları | 6 |
| [`STOK_GMUHASEBE`](#stok_gmuhasebe) | Stokun muhasebe hesap bağlantıları | 14 |
| [`VARYANT`](#varyant) | Varyant tanımları (renk, beden gibi) | 9 |
| [`VARYANT_GRP`](#varyant_grp) | Varyant grupları | 9 |
| [`GRUP`](#grup) | Ana gruplar (stok, cari ve diğer modüller) | 12 |
| [`GRUP_ARA`](#grup_ara) | Ara gruplar | 10 |
| [`GRUP_ALT`](#grup_alt) | Alt gruplar | 11 |
| [`MARKA`](#marka) | Marka tanımları | 2 |
| [`MODEL`](#model) | Model tanımları | 3 |
| [`RENK_TANIM`](#renk_tanim) | Renk tanımları | 3 |
| [`BEDEN_TANIM`](#beden_tanim) | Beden tanımları | 4 |
| [`BARKOD_TIPI`](#barkod_tipi) | Barkod tipleri | 7 |
| [`HIZMET`](#hizmet) | Hizmet kartları | 25 |
| [`ENBOY_FORMUL_TANIM`](#enboy_formul_tanim) | En boy hesaplama formülleri | 5 |
| [`ENBOY_FORMUL_DETAY`](#enboy_formul_detay) | En boy formülünün ayrıntıları | 5 |

## STOK

Stok kartları

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `STOKKODU` | varchar | 30 | Stok kodu |
| `STOK_ADI` | varchar | 250 | Stok adı |
| `OZEL_KODU1` | varchar | 20 | Özel kod 1 |
| `OZEL_KODU2` | varchar | 20 | Özel kod 2 |
| `OZEL_KODU3` | varchar | 20 | Özel kod 3 |
| `ARA_GRUBU` | varchar | 35 | Ara grup |
| `ALT_GRUBU` | varchar | 35 | Alt grup |
| `BIRIMI` | varchar | 15 | Birim |
| `KDV_ORANI` | double precision |  | KDV oranı |
| `ALIS_ISKONTO_KULLAN` | smallint |  | Alış iskontosu kullanılıyor mu? |
| `SATIS_ISKONTO_KULLAN` | smallint |  | Satış iskontosu kullanılıyor mu? |
| `ALIS_ISKONTO_ORANI` | double precision |  | Alış iskontosu oranı |
| `SATIS_ISKONTO_ORANI` | double precision |  | Satış iskontosu oranı |
| `KAYIT_TARIHI` | timestamp |  | Kayıt zamanı |
| `DOVIZ_KULLAN` | smallint |  | Döviz kullanılıyor mu? |
| `DOVIZ_BIRIMI` | varchar | 4 | Döviz birimi |
| `BAKIYE_UYARI` | smallint |  | Bakiye uyarısı |
| `MIKTAR_MINIMUM` | double precision |  | En az miktar |
| `MIKTAR_MAXIMUM` | double precision |  | En çok miktar |
| `KALITE` | varchar | 10 | Kalite |
| `URETICI_FIRMA` | varchar | 30 | Üretici firma |
| `ACIKLAMA1` | varchar | 60 | Açıklama 1 |
| `ACIKLAMA2` | varchar | 60 | Açıklama 2 |
| `ACIKLAMA3` | varchar | 60 | Açıklama 3 |
| `DEPO_ADI` | varchar | 30 | Depo adı |
| `SIPARIS_EKLE` | smallint |  | Otomatik sipariş açılsın mı? |
| `SIPARIS_MINIMUM_MIKTAR` | integer |  | En az sipariş miktarı |
| `SIPARIS_EKLENECEK_MIKTAR` | integer |  | Siparişe eklenecek miktar |
| `MUH_ALIS` | varchar | 30 | Alış muhasebe hesabı |
| `MUH_SATIS_YI` | varchar | 30 | Yurt içi satış muhasebe hesabı |
| `MUH_SATIS_YD` | varchar | 30 | Yurt dışı satış muhasebe hesabı |
| `MUH_IADE_YI` | varchar | 30 | Yurt içi iade muhasebe hesabı |
| `MUH_IADE_YD` | varchar | 25 | Yurt dışı iade muhasebe hesabı |
| `KAYDEDEN` | varchar | 20 | Kaydı açan kullanıcı |
| `DEGISTIREN` | varchar | 20 | Son değiştiren kullanıcı |
| `DEGISTIRME_TARIHI` | timestamp |  | Son değişiklik zamanı |
| `GRUBU` | varchar | 35 | Ana grup |
| `VADE_GUNU` | smallint |  | Vade günü |
| `OTV_ORANI` | double precision |  | ÖTV oranı |
| `OTV_BIRIMI` | double precision |  | ÖTV birim tutarı |
| `OIV_ORANI` | double precision |  | ÖİV oranı |
| `BIRIMLER` | blob |  | Birim bilgileri |
| `BARKODU` | varchar | 100 | Barkod |
| `ANA_STOK` | smallint |  | Ana stok |
| `ANA_STOKKODU` | varchar | 30 | Ana stokun kodu |
| `RENK` | varchar | 50 | Renk |
| `BEDEN` | varchar | 20 | Beden |
| `MARKASI` | varchar | 50 | Marka |
| `MODELI` | varchar | 50 | Model |
| `BIRIMI_2` | varchar | 15 | İkinci birim |
| `WEBDE_GORUNSUN` | smallint |  | Web sitesinde görünsün mü? |
| `AKTIF` | smallint |  | Aktif mi? (1 aktif, 0 pasif) |
| `SIPARIS_DURUMU` | smallint |  | Sipariş durumu |
| `PAZARLAMACI_KAR_ORANI` | double precision |  | Satış elemanı kâr oranı |
| `STOK_ADI_YD` | varchar | 250 | Stok adının yabancı dildeki karşılığı |
| `BIRIM_AGIRLIK` | double precision |  | Birim ağırlığı |
| `STISK1_KULLAN` | smallint |  | Satış iskontosu 1 kullanılıyor mu? |
| `STISK1_ORANI` | double precision |  | Satış iskontosu oranı 1 |
| `STISK2_KULLAN` | smallint |  | Satış iskontosu 2 kullanılıyor mu? |
| `STISK2_ORANI` | double precision |  | Satış iskontosu oranı 2 |
| `STISK3_KULLAN` | smallint |  | Satış iskontosu 3 kullanılıyor mu? |
| `STISK3_ORANI` | double precision |  | Satış iskontosu oranı 3 |
| `ASORTI_KULLAN` | smallint |  | Asorti kullanılıyor mu? |
| `ETICARET_ACIKLAMA` | blob |  | E-ticaret açıklaması |
| `SERINO_KULLAN` | smallint |  | Seri numarası kullanılıyor mu? |
| `OZELLIK_TANIMI` | varchar | 30 | Özellik tanımı |
| `KDV_ORANI_ALIS` | double precision |  | Alış KDV oranı |
| `RESIM_YOLU` | varchar | 150 | Resim dosyasının yolu |
| `ALISISK1_KULLAN` | smallint |  | Alış iskontosu 1 kullanılıyor mu? |
| `ALISISK1_ORANI` | double precision |  | Alış iskontosu oranı 1 |
| `ALISISK2_KULLAN` | smallint |  | Alış iskontosu 2 kullanılıyor mu? |
| `ALISISK2_ORANI` | double precision |  | Alış iskontosu oranı 2 |
| `ALISISK3_KULLAN` | smallint |  | Alış iskontosu 3 kullanılıyor mu? |
| `ALISISK3_ORANI` | double precision |  | Alış iskontosu oranı 3 |
| `TEVKIFAT_ORANI_1` | double precision |  | Tevkifat oranının payı |
| `TEVKIFAT_ORANI_2` | double precision |  | Tevkifat oranının paydası |
| `KDV_85_KULLAN` | smallint |  | Eski 8/5 KDV hesabı kullanılıyor mu? |
| `MUH_MALIYET_HESABI` | varchar | 30 | Maliyet muhasebe hesabı |
| `BIRIM_AGIRLIK_BRUT` | double precision |  | Brüt birim ağırlığı |
| `FORMUL_HACIM` | bigint |  | Formül hacmi |
| `OFFLINE_DURUM` | smallint |  | Çevrimdışı eşitleme durumu |
| `LOT_PARCALANABILIR` | smallint |  | Lot bölünebilir mi? |
| `KDV_ORANI_SATIS_TPT` | double precision |  | Toptan satış KDV oranı |
| `BONUS_ORANI` | double precision |  | Bonus oranı |
| `SOURCE_APP` | varchar | 20 | Kaydı oluşturan uygulama |
| `BARKOD_TIPI` | smallint |  | Barkod tipi |
| `ACIKLAMA4` | blob |  | Açıklama 4 |
| `OFFLINE_GUID` | varchar | 40 | Çevrimdışı eşitleme kimliği |
| `GTIP_NO` | varchar | 12 | GTİP numarası |
| `YERLI_URETIM` | smallint |  | Yerli üretim mi? |
| `URETIM_YERI` | varchar | 35 | Üretim yeri |
| `TEVKIFAT_KODU` | varchar | 4 | Tevkifat kodu |
| `TEVKIFAT_KODU_ALIS` | varchar | 4 | Alış tevkifat kodu |
| `TEVKIFAT_ORANI_ALIS_1` | double precision |  | Tevkifat oran alış 1 |
| `TEVKIFAT_ORANI_ALIS_2` | double precision |  | Tevkifat oran alış 2 |
| `MUH_GIDER_YANSIMA` | varchar | 30 | Gider yansıtma muhasebe hesabı |
| `MUH_MAMUL_YANSIMA` | varchar | 30 | Mamul yansıtma muhasebe hesabı |
| `OZEL_MATRAH_KODU` | varchar | 6 | Özel matrah kodu |
| `VARYANT_GRUPKODU` | varchar | 50 | Varyant grup kodu |
| `IADE_EDILEMEZ_URUN` | smallint |  | İade edilemez ürün mü? |
| `GTIN_NO` | varchar | 30 | GTIN numarası |
| `ENTRYKDVDEPARTMAN` | integer |  | Yazarkasa KDV departmanı |
| `BASIT_URETIM_BLKODU` | double precision |  | Bağlı kaydın numarası (`BASIT_URETIM.BLKODU`) |
| `MRP_MAKINE_MINBSL_MIKTARI` | double precision |  | Makinede en az başlatma miktarı |
| `PAZARLAMACI_PRIM_TUTARI` | double precision |  | Pazarlamacı prim tutarı |
| `OFFLINEBLSTKODU` | bigint |  | Çevrim dışı çalışmadaki kayıt numarası |
| `SERILOT_MALIYET_ESLESTIR` | smallint |  | Maliyeti seri veya lot ile eşleştirme seçeneği |
| `PDA_ENTEGRASYON` | varchar | 50 | El terminali entegrasyon bilgisi |
| `BONUS_BRFYT` | double precision |  | Birim başına bonus tutarı |
| `MUH_SATIS_IND` | varchar | 30 | Satış indirimi muhasebe kodu |
| `BLEKOZELLIK_KODU` | bigint |  | Ek özellik kaydının numarası |
| `VARS_ISLEM_MIKTARI` | double precision |  | Varsayılan işlem miktarı |
| `KDV_ISTISNA_KODU` | varchar | 6 | KDV istisna kodu |
| `DEPOZITO_BLSTKODU` | bigint |  | Depozito stokunun kayıt numarası |
| `MUH_ILKMADDE_GIDER` | varchar | 30 | İlk madde gideri muhasebe kodu |
| `TIBBI_CIHAZ_TURU` | varchar | 10 | Tıbbi cihaz türü |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BASIT_URETIM_BLKODU` | [`BASIT_URETIM`](12-uretim.md#basit_uretim) | BLKODU ile eşleşir * |

## STOK_BARKOD

Stok kartının ek barkodları

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `BLSTKODU` | bigint |  | Bağlı kaydın numarası (`STOK.BLKODU`) |
| `BARKODU` | varchar | 100 | Barkod |
| `BIRIMI` | varchar | 15 | Birim |
| `MIKTAR_FATURA` | double precision |  | Fatura miktarı |
| `OFFLINE_GUID` | varchar | 40 | Çevrimdışı eşitleme kimliği |
| `VARYANT_KODU` | varchar | 50 | Varyant kodu |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLSTKODU` | [`STOK`](#stok) | BLKODU ile eşleşir |

## STOK_BIRIMLERI

Stok kartının ek birimleri ve çevrim katsayıları

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `BIRIMI` | varchar | 15 | Birim |
| `HASSASIYET` | smallint |  | Ondalık basamak sayısı |
| `INT_BIRIM_KODU` | varchar | 15 | Uluslararası birim kodu |

## STOK_TEDARIKCI

Stokun alındığı tedarikçiler

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `BLMASKODU` | bigint |  | Bağlı olduğu üst kaydın numarası |
| `BLCRKODU` | bigint |  | Bağlı kaydın numarası (`CARI.BLKODU`) |
| `AKTIF` | smallint |  | Aktif mi? (1 aktif, 0 pasif) |
| `STOKKODU` | varchar | 30 | Stok kodu |
| `TEDARIK_SURESI` | double precision |  | Tedarik süresi |
| `SON_TEDARIK_TARIHI` | timestamp |  | Son tedarik tarihi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLMASKODU` | [`STOK`](#stok) | BLKODU ile eşleşir * |
| `BLCRKODU` | [`CARI`](04-cari.md#cari) | BLKODU ile eşleşir |

## STOK_ALTERNATIF

Bir stokun yerine kullanılabilecek stoklar

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `BLSTKODU` | bigint |  | Bağlı kaydın numarası (`STOK.BLKODU`) |
| `ONCELIK` | smallint |  | Öncelik |
| `GRUP_ID` | bigint |  | Grubun numarası |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLSTKODU` | [`STOK`](#stok) | BLKODU ile eşleşir |

## STOK_ALT_URUNLER

Stok kartının alt ürünleri

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `BLSTKODU` | bigint |  | Bağlı kaydın numarası (`STOK.BLKODU`) |
| `MIKTARI` | double precision |  | Miktar |
| `BARKODU` | varchar | 100 | Barkod |
| `STOK_ADI` | varchar | 250 | Stok adı |
| `ACIKLAMA` | varchar | 200 | Açıklama |
| `STOKKODU` | varchar | 30 | Stok kodu |
| `BLSTKODU2` | bigint |  | Bağlı kaydın numarası (`STOK.BLKODU`) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLSTKODU` | [`STOK`](#stok) | BLKODU ile eşleşir |
| `BLSTKODU2` | [`STOK`](#stok) | BLKODU ile eşleşir * |

## STOK_UYUMLU_MARKALAR

Stokla uyumlu marka ve modeller

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `BLSTKODU` | bigint |  | Bağlı kaydın numarası (`STOK.BLKODU`) |
| `MARKASI` | varchar | 50 | Marka |
| `MODELI` | varchar | 50 | Model |
| `YIL_1` | smallint |  | Yıl 1 |
| `YIL_2` | smallint |  | Yıl 2 |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLSTKODU` | [`STOK`](#stok) | BLKODU ile eşleşir |

## STOK_KATEGORI

Stok kategorileri

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `BLSTKODU` | bigint |  | Bağlı kaydın numarası (`STOK.BLKODU`) |
| `KATEGORI` | varchar | 35 | Kategori |
| `ARA_KATEGORI` | varchar | 35 | Ara kategori |
| `ALT_KATEGORI` | varchar | 35 | Alt kategori |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLSTKODU` | [`STOK`](#stok) | BLKODU ile eşleşir |

## STOK_EK_DETAY

Stok kartının ek bilgileri

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `SEVIYE` | smallint |  | Seviye |
| `TANIMI` | varchar | 50 | Tanım |
| `ACIKLAMA` | varchar | 200 | Açıklama |
| `STOK_TIPI` | smallint |  | Stok tipi |
| `VARSAYILAN` | smallint |  | Varsayılan mı? |
| `FARK_TUTARI` | double precision |  | Fark tutarı |
| `HESAP` | varchar | 4 | Hesap |
| `STOK_FIYAT_NO` | varchar | 4 | Stok fiyat numarası |
| `BLPARENTKODU` | bigint |  | Üst kaydın numarası |
| `VARS_BLSTKODU` | bigint |  | Bağlı kaydın numarası (`STOK.BLKODU`) |
| `STOK_FILTRE` | blob |  | Stok filtresi |
| `BLFIRST_PARENTKODU` | bigint |  | En üstteki kaydın numarası |
| `VARS_STOKKODU` | varchar | 30 | Varsayılan stok kodu |
| `ZORUNLU_TANIM` | smallint |  | Zorunlu tanım seçeneği |
| `MRP_MIKTAR_GUNCELLENSIN` | smallint |  | Üretimde miktarı güncelleme seçeneği |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `VARS_BLSTKODU` | [`STOK`](#stok) | BLKODU ile eşleşir * |

## STOK_OZELLIK_TANIM

Stok özellik tanımları

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `TANIMI` | varchar | 30 | Tanım |
| `ACIKLAMA` | varchar | 100 | Açıklama |

## STOK_OZELLIK_TANIM_DT

Stok özellik tanımının değerleri

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `BLMASKODU` | bigint |  | Bağlı olduğu üst kaydın numarası |
| `OZELLIK` | varchar | 50 | Özellik |
| `SIRA_NO` | smallint |  | Sıra numarası |
| `ACIKLAMA` | varchar | 100 | Açıklama |
| `OZELLIK_DEGERLERI` | blob |  | Özelliğin değerleri |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLMASKODU` | [`STOK_OZELLIK_TANIM`](#stok_ozellik_tanim) | BLKODU ile eşleşir * |

## STOK_KAREKOD_TANIM

Karekod okuma tanımları

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `KODU` | varchar | 2 | Kod |
| `ALAN_ADI` | varchar | 40 | Alan adı |
| `GRUPKODU` | integer |  | Grup kodu |
| `KOD_FORMATI` | varchar | 40 | Kodun biçimi |
| `KARAKTER_SAYISI` | integer |  | Karakter sayısı |

## STOK_ETICVARYANT

Stokun e-ticaret varyantları

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `BLSTKODU` | bigint |  | Bağlı kaydın numarası (`STOK.BLKODU`) |
| `ETICARET_ACIKLAMA` | blob |  | E-ticaret açıklaması |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLSTKODU` | [`STOK`](#stok) | BLKODU ile eşleşir |

## STOK_PAKET

Paket (set) ürün tanımları

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `PAKET_KODU` | varchar | 20 | Paket kodu |
| `PAKET_ADI` | varchar | 250 | Paket adı |
| `KAYDEDEN` | varchar | 20 | Kaydı açan kullanıcı |
| `DEGISTIREN` | varchar | 20 | Son değiştiren kullanıcı |
| `DEGISTIRME_TARIHI` | timestamp |  | Son değişiklik zamanı |
| `BARKODU` | varchar | 100 | Barkod |
| `MODUL_KODU` | varchar | 4 | Modül kodu |
| `OZEL_KODU` | varchar | 20 | Özel kod |
| `KAYIT_TARIHI` | timestamp |  | Kayıt zamanı |
| `BLSTKODU` | bigint |  | Bağlı kaydın numarası (`STOK.BLKODU`) |
| `FIYAT_TIPI` | smallint |  | Fiyat tipi |
| `PARA_BIRIMI` | varchar | 4 | Para birimi |
| `FIYATI` | double precision |  | Fiyat |
| `BARKOD_TIPI` | smallint |  | Barkod tipi |
| `OZEL_KODU_2` | varchar | 20 | Özel kod 2 |
| `OZEL_KODU_3` | varchar | 20 | Özel kod 3 |
| `WEBDE_GORUNSUN` | smallint |  | Web sitesinde görünsün mü? |
| `AKTIF` | smallint |  | Aktif mi? (1 aktif, 0 pasif) |
| `GRUBU` | varchar | 35 | Ana grup |
| `ARA_GRUBU` | varchar | 35 | Ara grup |
| `ALT_GRUBU` | varchar | 35 | Alt grup |
| `ASORTI` | smallint |  | Asorti seçeneği |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLSTKODU` | [`STOK`](#stok) | BLKODU ile eşleşir |

## STOK_PAKET_DT

Paket ürünün içindeki stoklar

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `BLMASKODU` | bigint |  | Bağlı olduğu üst kaydın numarası |
| `STOKKODU` | varchar | 30 | Stok kodu |
| `STOK_ADI` | varchar | 250 | Stok adı |
| `MIKTARI` | double precision |  | Miktar |
| `FIYATI` | double precision |  | Fiyat |
| `BLSTKODU` | bigint |  | Bağlı kaydın numarası (`STOK.BLKODU`) |
| `DOVIZ_FIYATI` | double precision |  | Dövizli fiyat |
| `DOVIZ_BIRIMI` | varchar | 4 | Döviz birimi |
| `SIRA_NO` | smallint |  | Sıra numarası |
| `FIYAT_SECIMI` | smallint |  | Fiyat seçimi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLMASKODU` | [`STOK_PAKET`](#stok_paket) | BLKODU ile eşleşir * |
| `BLSTKODU` | [`STOK`](#stok) | BLKODU ile eşleşir |

## STOK_PAKET_DT_SRV

Paket ürünün servis satırları

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `BLMASKODU` | bigint |  | Bağlı olduğu üst kaydın numarası |
| `ISLEM_KODU` | varchar | 30 | İşlem kodu |
| `ISLEM_ADI` | varchar | 150 | İşlem adı |
| `UCRETI` | double precision |  | Ücret |
| `SIRA_NO` | smallint |  | Sıra numarası |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLMASKODU` | [`STOK_PAKET_DT`](#stok_paket_dt) | BLKODU ile eşleşir * |

## STOK_GMUHASEBE

Stokun muhasebe hesap bağlantıları

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `BLSTKODU` | bigint |  | Bağlı kaydın numarası (`STOK.BLKODU`) |
| `SUBE_KODU` | varchar | 30 | Şube kodu |
| `DEPO_ADI` | varchar | 30 | Depo adı |
| `ALIS_KODU` | varchar | 30 | Alış kodu |
| `MALIYET_HESABI` | varchar | 30 | Maliyet hesabı |
| `YI_SATIS_KODU` | varchar | 30 | Yurt içi satış hesap kodu |
| `YD_SATIS_KODU` | varchar | 30 | Yurt dışı satış hesap kodu |
| `YI_IADE_KODU` | varchar | 30 | Yurt içi iade hesap kodu |
| `YD_IADE_KODU` | varchar | 30 | Yurt dışı iade hesap kodu |
| `SATIS_IND_KODU` | varchar | 30 | Satış indirimi hesap kodu |
| `MM_ILKMADDE_GIDER` | varchar | 30 | Maliyet muhasebesi ilk madde gider hesabı |
| `MM_GIDER_YANSIMA` | varchar | 30 | Maliyet muhasebesi gider yansıtma hesabı |
| `MM_MAMUL_YANSIMA` | varchar | 30 | Maliyet muhasebesi mamul yansıtma hesabı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLSTKODU` | [`STOK`](#stok) | BLKODU ile eşleşir |

## VARYANT

Varyant tanımları (renk, beden gibi)

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `BLMASKODU` | bigint |  | Bağlı olduğu üst kaydın numarası |
| `KOD` | varchar | 10 | Kod |
| `ACIKLAMA` | varchar | 200 | Açıklama |
| `AKTIF` | smallint |  | Aktif mi? (1 aktif, 0 pasif) |
| `WEB_AKTIF` | smallint |  | Web sitesinde aktif mi? |
| `OFFLINE_DURUM` | smallint |  | Çevrimdışı eşitleme durumu |
| `OFFLINE_GUID` | varchar | 40 | Çevrimdışı eşitleme kimliği |
| `BAGLANTI` | blob |  | Bağlantı bilgisi |

## VARYANT_GRP

Varyant grupları

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `BLMASKODU` | bigint |  | Bağlı olduğu üst kaydın numarası |
| `KOD` | varchar | 10 | Kod |
| `ACIKLAMA` | varchar | 200 | Açıklama |
| `AKTIF` | smallint |  | Aktif mi? (1 aktif, 0 pasif) |
| `WEB_AKTIF` | smallint |  | Web sitesinde aktif mi? |
| `OFFLINE_DURUM` | smallint |  | Çevrimdışı eşitleme durumu |
| `OFFLINE_GUID` | varchar | 40 | Çevrimdışı eşitleme kimliği |
| `SIRA_NO` | integer |  | Sıra numarası |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLMASKODU` | [`VARYANT`](#varyant) | BLKODU ile eşleşir * |

## GRUP

Ana gruplar (stok, cari ve diğer modüller)

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `GRUP_ADI` | varchar | 35 | Grup adı |
| `ACIKLAMA` | varchar | 50 | Açıklama |
| `MODUL` | varchar | 10 | Modül |
| `WEBDE_GORUNSUN` | smallint |  | Web sitesinde görünsün mü? |
| `SUBE_KODU` | varchar | 30 | Şube kodu |
| `OFFLINE_ID` | varchar | 32 | Çevrimdışı eşitleme kimliği |
| `SIRA_NO` | smallint |  | Sıra numarası |
| `GRUP_KODU` | bigint |  | Grup kodu |
| `OFFLINE_DURUM` | smallint |  | Çevrimdışı eşitleme durumu |
| `OFFLINE_GUID` | varchar | 200 | Çevrimdışı eşitleme kimliği |
| `KATALOGDA_GORUNSUN` | smallint |  | Katalogda görünsün mü? |

## GRUP_ARA

Ara gruplar

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `GRUP_ADI` | varchar | 35 | Grup adı |
| `ACIKLAMA` | varchar | 50 | Açıklama |
| `MODUL` | varchar | 10 | Modül |
| `UST_GRUP_ADI` | varchar | 35 | Üst grup adı |
| `WEBDE_GORUNSUN` | smallint |  | Web sitesinde görünsün mü? |
| `SIRA_NO` | smallint |  | Sıra numarası |
| `SUBE_KODU` | varchar | 30 | Şube kodu |
| `OFFLINE_DURUM` | smallint |  | Çevrimdışı eşitleme durumu |
| `OFFLINE_GUID` | varchar | 200 | Çevrimdışı eşitleme kimliği |

## GRUP_ALT

Alt gruplar

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `GRUP_ADI` | varchar | 35 | Grup adı |
| `ACIKLAMA` | varchar | 50 | Açıklama |
| `MODUL` | varchar | 10 | Modül |
| `UST_GRUP_ADI` | varchar | 35 | Üst grup adı |
| `UST_GRUP_ADI2` | varchar | 35 | Üst grup adı 2 |
| `WEBDE_GORUNSUN` | smallint |  | Web sitesinde görünsün mü? |
| `SIRA_NO` | smallint |  | Sıra numarası |
| `SUBE_KODU` | varchar | 30 | Şube kodu |
| `OFFLINE_DURUM` | smallint |  | Çevrimdışı eşitleme durumu |
| `OFFLINE_GUID` | varchar | 200 | Çevrimdışı eşitleme kimliği |

## MARKA

Marka tanımları

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `MARKASI` | varchar | 50 | Marka |

## MODEL

Model tanımları

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `MODELI` | varchar | 50 | Model |
| `MARKASI` | varchar | 50 | Marka |

## RENK_TANIM

Renk tanımları

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `SIRA_NO` | integer |  | Sıra numarası |
| `RENK` | varchar | 50 | Renk |

## BEDEN_TANIM

Beden tanımları

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `GRUBU` | varchar | 20 | Ana grup |
| `BEDEN` | varchar | 20 | Beden |
| `SIRA_NO` | integer |  | Sıra numarası |

## BARKOD_TIPI

Barkod tipleri

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `TIPI` | varchar | 2 | Tip |
| `HASSASIYET` | smallint |  | Ondalık basamak sayısı |
| `SERILOT_BSL` | smallint |  | Seri veya lot başlangıcı |
| `SERILOT_UZUNLUK` | smallint |  | Seri veya lot numarasının uzunluğu |
| `STKODU_UZNLUGU` | integer |  | Stok kodunun uzunluğu |
| `GRAMAJ_UZNLUGU` | integer |  | Gramaj bölümünün uzunluğu |

## HIZMET

Hizmet kartları

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `OZEL_KODU` | varchar | 20 | Özel kod |
| `KPB_FIYATI` | double precision |  | Fiyat (yerel para) |
| `DOVIZ_FIYATI` | double precision |  | Dövizli fiyat |
| `DOVIZ_BIRIMI` | varchar | 6 | Döviz birimi |
| `ACIKLAMA` | varchar | 100 | Açıklama |
| `MUH_KODU` | varchar | 30 | Muhasebe hesap kodu |
| `KDV_ORANI` | double precision |  | KDV oranı |
| `BIRIMI` | varchar | 15 | Birim |
| `GRUBU` | varchar | 35 | Ana grup |
| `ARA_GRUBU` | varchar | 35 | Ara grup |
| `ALT_GRUBU` | varchar | 35 | Alt grup |
| `OIV_ORANI` | double precision |  | ÖİV oranı |
| `BONUS_ORANI` | double precision |  | Bonus oranı |
| `AKTIF` | smallint |  | Aktif mi? (1 aktif, 0 pasif) |
| `ITHALAT_DAGITIM_SEKLI` | smallint |  | İthalat dağıtım şekli |
| `ADI` | varchar | 250 | Ad |
| `MUH_KODU2` | varchar | 30 | Muhasebe hesap kodu 2 |
| `MUH_KODU2_ORANI` | double precision |  | Muhasebe hesap kodu 2 oranı |
| `KDV_DEPARTMANI` | smallint |  | Yazarkasa KDV departmanı |
| `BONUS_BRFYT` | double precision |  | Birim başına bonus tutarı |
| `ADI_YD` | varchar | 250 | Yabancı dildeki adı |
| `ITHALAT_TUMUNE_DAGIT` | smallint |  | İthalatta bütün ürünlere dağıtma seçeneği |
| `ITHALAT_BLFORMULKODU` | bigint |  | Bağlı kaydın numarası (`ENBOY_FORMUL_TANIM.BLKODU`) |
| `MUH_KODU2_KDVUYGULA` | smallint |  | İkinci muhasebe koduna KDV uygulama seçeneği |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `ITHALAT_BLFORMULKODU` | [`ENBOY_FORMUL_TANIM`](#enboy_formul_tanim) | BLKODU ile eşleşir * |

## ENBOY_FORMUL_TANIM

En boy hesaplama formülleri

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `ADI` | varchar | 30 | Ad |
| `ACIKLAMA` | varchar | 100 | Açıklama |
| `DURUMU` | smallint |  | Durum |
| `FORMUL` | varchar | 500 | Formül |

## ENBOY_FORMUL_DETAY

En boy formülünün ayrıntıları

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `BLMASKODU` | bigint |  | Bağlı olduğu üst kaydın numarası |
| `TANIMI` | varchar | 30 | Tanım |
| `SABIT_DEGER` | double precision |  | Sabit değer |
| `DEGISKEN_ADI` | varchar | 30 | Değişkenin adı |
