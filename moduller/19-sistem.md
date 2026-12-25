# Sistem ve Ayarlar Modülü

[← Ana sayfa](../README.md) · 21 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`AYAR`](#ayar) | Program ayarları | 30 |
| [`SUBE_AYAR`](#sube_ayar) | Şube tanımları ve ayarları | 9 |
| [`ZORUNLU_ALANLAR`](#zorunlu_alanlar) | Zorunlu alan tanımları | 5 |
| [`OZELALANGRUP`](#ozelalangrup) | Özel alan grupları | 5 |
| [`OZELALANTANIM`](#ozelalantanim) | Özel alan tanımları | 11 |
| [`KULLANICI_OZELRAPOR`](#kullanici_ozelrapor) | Kullanıcının özel raporları | 17 |
| [`LANG_CUSTOMIZE`](#lang_customize) | Ekran yazılarının özel çevirileri | 3 |
| [`DEGISIM_LOG`](#degisim_log) | Kayıt değişiklik günlüğü | 8 |
| [`BELGELOG`](#belgelog) | Belge işlem günlüğü | 11 |
| [`BELGEKILIT`](#belgekilit) | Açık belgelerin kilitleri | 5 |
| [`USERLOGIN_LOG`](#userlogin_log) | Kullanıcı giriş günlüğü | 7 |
| [`WEBENT_LOG_TABLE`](#webent_log_table) | Web entegrasyonu değişiklik günlüğü | 8 |
| [`OFFLINE_UPDATE_LOG`](#offline_update_log) | Çevrimdışı eşitleme günlüğü | 6 |
| [`FRANCHISESYNC`](#franchisesync) | Bayi (franchise) eşitleme kayıtları | 4 |
| [`DOKUMAN_KAYIT`](#dokuman_kayit) | Kayıtlara eklenen dokümanlar | 20 |
| [`EVENTS`](#events) | Takvim etkinlikleri | 35 |
| [`RESOURCES`](#resources) | Takvim kaynakları (kişi, araç gibi) | 5 |
| [`GENELKAPSAM`](#genelkapsam) | Genel kapsam tanımları | 12 |
| [`GEN_IDT`](#gen_idt) | Kayıt numarası sayaçları | 4 |
| [`SCRIPT`](#script) | Ekran olaylarına bağlı betikler * | 9 |
| [`CUSTOMER_LOG`](#customer_log) | Program ve bilgisayar bilgisi günlüğü * | 8 |

## AYAR

Program ayarları

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `PARA_BIRIMI` | varchar | 25 | Para birimi |
| `PARA_ORAN` | smallint |  | Para oranı |
| `DOVIZ_KULLAN` | smallint |  | Döviz kullanılıyor mu? |
| `DOVIZ_BIRIMI` | varchar | 4 | Döviz birimi |
| `DOVIZ_HASSASIYET` | smallint |  | Döviz ondalık basamak sayısı |
| `DOVIZ_ISLEMI_1` | smallint |  | Döviz işlemi 1 |
| `DOVIZ_ISLEMI_2` | smallint |  | Döviz işlemi 2 |
| `DOVIZ_ISLEMI_3` | smallint |  | Döviz işlemi 3 |
| `DOVIZ_ISLEMI_4` | smallint |  | Döviz işlemi 4 |
| `ONAY_TARIHI` | timestamp |  | Onay tarihi |
| `KASA_ADI` | varchar | 20 | Kasa adı |
| `DEPO_ADI` | varchar | 30 | Depo adı |
| `SERINO_GUN` | smallint |  | Seri numarası günü |
| `SERINO_AY` | smallint |  | Seri numarası ayı |
| `SERINO_YIL` | smallint |  | Seri numarası yılı |
| `STOK_LIMIT_KONTROL` | smallint |  | Stok limiti kontrolü |
| `GM_ENTEGRASYON_TIPI` | smallint |  | Genel muhasebeye aktarım tipi |
| `GM_BONUS_HESAP_KODU` | varchar | 30 | Bonus muhasebe hesap kodu |
| `STOK_BARKOD_TIPI` | smallint |  | Stok barkod tipi |
| `STOK_BARKOD_ULKE` | varchar | 3 | Stok barkodunun ülke kodu |
| `BIRIM_UCRETI_ELEKTRIK` | double precision |  | Elektrik birim ücreti |
| `STOK_ALIS_FIYATI_KONTROL` | smallint |  | Alış fiyatı kontrolü |
| `GENEL_BLOB` | blob |  | Ek veriler (ikili) |
| `SERINO_ISLEMTURU` | smallint |  | Seri numarası işlem türü |
| `BONUS_MATRAHI` | smallint |  | Bonus matrahı |
| `STOK_BIRIMI` | varchar | 15 | Stok birimi |
| `STOK_BAKIYE_UYARI` | smallint |  | Stok bakiye uyarısı |
| `BONUS_ODEME_TIPI` | smallint |  | Bonus ödeme tipi |
| `CARI_KREDI_LIMIT_UYARI` | smallint |  | Cari kredi limiti uyarısı |

## SUBE_AYAR

Şube tanımları ve ayarları

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `HESAPKODU_100` | varchar | 30 | 100 kasa hesabının kodu |
| `HESAPKODU_120` | varchar | 30 | 120 alıcılar hesabının kodu |
| `SUBE_KODU` | varchar | 30 | Şube kodu |
| `HESAPKODU_131` | varchar | 30 | 131 hesabının kodu |
| `HESAPKODU_130` | varchar | 30 | 130 hesabının kodu |
| `HESAPKODU_IPTALNOSHOW` | varchar | 30 | İptal ve gelmeme gelirinin hesap kodu |
| `HESAPKODU_OTELMUSTERI` | varchar | 30 | Otel müşterisi hesap kodu |
| `HESAPKODU_OTELMUSTERI_ALIS` | varchar | 30 | Otel müşterisi alış hesap kodu |

## ZORUNLU_ALANLAR

Zorunlu alan tanımları

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | double precision |  | Kaydın numarası (birincil anahtar) |
| `TABLO_ADI` | varchar | 40 | Tablo adı |
| `ALAN_ADI` | varchar | 40 | Alan adı |
| `ALAN_TIPI` | smallint |  | Alan tipi |
| `MODUL_KODU` | varchar | 40 | Modül kodu |

## OZELALANGRUP

Özel alan grupları

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `BASLIK` | varchar | 25 | Başlık |
| `AKTIF` | smallint |  | Aktif mi? (1 aktif, 0 pasif) |
| `MODUL` | varchar | 30 | Modül |
| `SIRALAMA` | integer |  | Sıralama |

## OZELALANTANIM

Özel alan tanımları

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `BASLIK` | varchar | 25 | Başlık |
| `AKTIF` | smallint |  | Aktif mi? (1 aktif, 0 pasif) |
| `SIRALAMA` | integer |  | Sıralama |
| `UZUNLUK` | integer |  | Uzunluk |
| `BLGRUPKODU` | bigint |  | Bağlı grup kaydının numarası |
| `VERITIPI` | integer |  | Veri tipi |
| `SECENEKLER` | blob |  | Seçenekler |
| `FILTRELEMEAKTIF` | smallint |  | Filtreleme seçeneği |
| `DISPLAYFORMAT` | varchar | 20 | Gösterim biçimi |
| `COMBO_READONLY` | smallint |  | Açılır listede yalnızca seçim yapılabilmesi * |

## KULLANICI_OZELRAPOR

Kullanıcının özel raporları

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `SURUM` | smallint |  | Sürüm |
| `KAYDEDEN` | varchar | 20 | Kaydı açan kullanıcı |
| `DEGISTIREN` | varchar | 20 | Son değiştiren kullanıcı |
| `KAYIT_TARIHI` | timestamp |  | Kayıt zamanı |
| `DEGISTIRME_TARIHI` | timestamp |  | Son değişiklik zamanı |
| `DBINDEX` | smallint |  | Veritabanı sırası |
| `RAPORADI` | varchar | 100 | Rapor adı |
| `PRGKODU` | varchar | 20 | Program kodu |
| `SQL` | blob |  | SQL sorgusu |
| `PARAMS` | blob |  | Parametreler |
| `PARAMSTYPE` | blob |  | Parametre tipleri |
| `ONCALCFIELDS` | blob |  | Alan hesaplanırken çalışan betik |
| `ONGETCELLPARAMS` | blob |  | Hücre görünümünü ayarlayan betik |
| `GRIDDBLCLICK` | blob |  | Tabloda çift tıklanınca çalışan betik |
| `YETKILER` | blob |  | Yetkiler |
| `PSSCRIPT` | smallint |  | Betik kullanma seçeneği |

## LANG_CUSTOMIZE

Ekran yazılarının özel çevirileri

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `ORJ_TEXT` | varchar | 100 | Asıl metin |
| `TRS_TEXT` | varchar | 100 | Çevrilmiş metin |

## DEGISIM_LOG

Kayıt değişiklik günlüğü

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `TARIHI` | timestamp |  | Tarih |
| `TABLO_ADI` | varchar | 32 | Tablo adı |
| `BLMASKODU` | bigint |  | Bağlı olduğu üst kaydın numarası |
| `KULLANICI` | varchar | 20 | Kullanıcı |
| `DEGISIM_LOGU` | blob |  | Değişikliğin kaydı |
| `MAKINE_ID` | varchar | 25 | Bilgisayarın kimliği |
| `UYGULAMA` | varchar | 50 | Uygulama |

## BELGELOG

Belge işlem günlüğü

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `KAYIT_TARIHI` | timestamp |  | Kayıt zamanı |
| `MODUL` | varchar | 20 | Modül |
| `BLMASKODU` | bigint |  | Bağlı olduğu üst kaydın numarası |
| `BASLIK` | varchar | 50 | Başlık |
| `ACIKLAMA` | varchar | 250 | Açıklama |
| `OKUNDU` | smallint |  | Okundu mu? |
| `BLMASKODU2` | bigint |  | İkinci üst kaydın numarası |
| `OKUNDU_TARIHI` | timestamp |  | Okunma zamanı |
| `DOUBLE_ALAN1` | double precision |  | Ek ondalık alan |
| `INT_ALAN1` | bigint |  | Ek tam sayı alan |

## BELGEKILIT

Açık belgelerin kilitleri

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `KAYIT_TARIHI` | timestamp |  | Kayıt zamanı |
| `BLMASKODU` | bigint |  | Bağlı olduğu üst kaydın numarası |
| `KILITLEYEN` | varchar | 100 | Kilitleyen kullanıcı |
| `MODULADI` | varchar | 30 | Modül adı |

## USERLOGIN_LOG

Kullanıcı giriş günlüğü

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `TARIHI` | timestamp |  | Tarih |
| `ACIKLAMA` | varchar | 150 | Açıklama |
| `USER_NAME` | varchar | 50 | Kullanıcı adı |
| `USER_AGENT` | varchar | 150 | Tarayıcı bilgisi |
| `USER_SESSION` | varchar | 150 | Oturum kimliği |
| `USER_IP` | varchar | 50 | Kullanıcının IP adresi |

## WEBENT_LOG_TABLE

Web entegrasyonu değişiklik günlüğü

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `MODUL` | varchar | 64 | Modül |
| `TARIHI` | timestamp |  | Tarih |
| `DURUMU` | varchar | 1 | Durum |
| `STOKKODU` | varchar | 30 | Stok kodu |
| `BLMODULKODU` | bigint |  | Değişen kaydın numarası |
| `BAGKODU` | varchar | 64 | Bağlantı kodu * |
| `CLIENTKODU` | varchar | 32 | İstemci kodu |

## OFFLINE_UPDATE_LOG

Çevrimdışı eşitleme günlüğü

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `MODUL` | varchar | 64 | Modül |
| `TARIHI` | timestamp |  | Tarih |
| `DURUMU` | varchar | 1 | Durum |
| `OFFLINE_GUID` | varchar | 40 | Çevrimdışı eşitleme kimliği |
| `BLMODULKODU` | bigint |  | Değişen kaydın numarası |

## FRANCHISESYNC

Bayi (franchise) eşitleme kayıtları

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `TABLO` | varchar | 50 | Tablo |
| `REMOTEBLKODU` | bigint |  | Uzak sistemdeki kaydın numarası |
| `LOCALBLKODU` | bigint |  | Yerel kaydın numarası |

## DOKUMAN_KAYIT

Kayıtlara eklenen dokümanlar

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `ACIKLAMA` | varchar | 150 | Açıklama |
| `DURUMU` | smallint |  | Durum |
| `OZEL_KODU1` | varchar | 20 | Özel kod 1 |
| `OZEL_KODU2` | varchar | 20 | Özel kod 2 |
| `OZEL_KODU3` | varchar | 20 | Özel kod 3 |
| `GRUBU` | varchar | 35 | Ana grup |
| `ARA_GRUBU` | varchar | 35 | Ara grup |
| `ALT_GRUBU` | varchar | 35 | Alt grup |
| `BLCRKODU` | bigint |  | Bağlı kaydın numarası (`CARI.BLKODU`) |
| `BLSTKODU` | bigint |  | Bağlı kaydın numarası (`STOK.BLKODU`) |
| `NOTLAR` | blob |  | Notlar |
| `TARIHI` | timestamp |  | Tarih |
| `KAYDEDEN` | varchar | 20 | Kaydı açan kullanıcı |
| `DEGISTIREN` | varchar | 20 | Son değiştiren kullanıcı |
| `KAYIT_TARIHI` | timestamp |  | Kayıt zamanı |
| `DEGISTIRME_TARIHI` | timestamp |  | Son değişiklik zamanı |
| `SUBE_KODU` | varchar | 30 | Şube kodu |
| `DOKUMAN_NO` | varchar | 30 | Doküman numarası |
| `UYARI_TARIHI` | timestamp |  | Uyarı tarihi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLCRKODU` | [`CARI`](04-cari.md#cari) | BLKODU ile eşleşir |
| `BLSTKODU` | [`STOK`](01-stok-kart.md#stok) | BLKODU ile eşleşir |

## EVENTS

Takvim etkinlikleri

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DESCRIPTION` | varchar | 255 | Açıklama |
| `NOTES` | varchar | 3000 | Not |
| `BLCRKODU` | varchar | 10 | Bağlı kaydın numarası (`CARI.BLKODU`) |
| `TIPI` | varchar | 20 | Tip |
| `DURUMU` | varchar | 4 | Durum |
| `BLKAMPANYAKODU` | varchar | 10 | Bağlı kaydın numarası (`KAMPANYA.BLKODU`) |
| `BLFIRSATKODU` | varchar | 10 | Bağlı kaydın numarası (`FIRSAT.BLKODU`) |
| `KAYDEDEN` | varchar | 20 | Kaydı açan kullanıcı |
| `DEGISTIREN` | varchar | 20 | Son değiştiren kullanıcı |
| `DEGISTIRME_TARIHI` | timestamp |  | Son değişiklik zamanı |
| `KODU` | varchar | 30 | Kod |
| `ENTEGRASYON` | varchar | 30 | Hareketi oluşturan modülün bağlantı bilgisi |
| `OZEL_KODU1` | varchar | 30 | Özel kod 1 |
| `OZEL_KODU2` | varchar | 30 | Özel kod 2 |
| `OZEL_KODU3` | varchar | 30 | Özel kod 3 |
| `BLCARIYETKILIKODU` | bigint |  | Bağlı kaydın numarası (`CARI_YETKILI.BLKODU`) |
| `KAYIT_TARIHI` | timestamp |  | Kayıt zamanı |
| `RECORDID` | integer |  | Kaydın numarası |
| `STARTTIME` | timestamp |  | Başlangıç zamanı |
| `ENDTIME` | timestamp |  | Bitiş zamanı |
| `RESOURCEID` | varchar | 20 | Kaynağın numarası |
| `CATEGORY` | integer |  | Kategori |
| `ALLDAYEVENT` | varchar | 1 | Tüm gün süren etkinlik seçeneği |
| `DINGPATH` | varchar | 255 | Uyarı sesinin dosya yolu |
| `ALARMSET` | varchar | 1 | Alarm kurulu seçeneği |
| `ALARMADVANCE` | integer |  | Alarmın önceden verileceği süre |
| `ALARMADVANCETYPE` | double precision |  | Alarm süresinin birimi |
| `SNOOZETIME` | timestamp |  | Erteleme zamanı |
| `REPEATCODE` | double precision |  | Tekrar kodu |
| `CUSTOMINTERVAL` | integer |  | Özel tekrar aralığı |
| `REPEATRANGEEND` | timestamp |  | Tekrarın biteceği tarih |
| `ORGANIZERDEGOSTER` | varchar | 1 | Ajandada gösterme seçeneği |
| `BLTEKNIKDESTEKKODU` | varchar | 10 | Bağlı kaydın numarası (`TEKNIKDESTEK.BLKODU`) |
| `ONAYLAYANLAR` | varchar | 500 | Onaylayanlar |
| `BLCIKODU` | bigint |  | Bağlı kaydın numarası (`CALLERID_LISTE.BLKODU`) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLCRKODU` | [`CARI`](04-cari.md#cari) | BLKODU ile eşleşir |
| `BLKAMPANYAKODU` | [`KAMPANYA`](03-fiyat.md#kampanya) | BLKODU ile eşleşir |
| `BLFIRSATKODU` | [`FIRSAT`](05-crm.md#firsat) | BLKODU ile eşleşir |
| `BLCARIYETKILIKODU` | [`CARI_YETKILI`](04-cari.md#cari_yetkili) | BLKODU ile eşleşir |
| `BLTEKNIKDESTEKKODU` | [`TEKNIKDESTEK`](15-servis.md#teknikdestek) | BLKODU ile eşleşir * |
| `BLCIKODU` | [`CALLERID_LISTE`](05-crm.md#callerid_liste) | BLKODU ile eşleşir * |

## RESOURCES

Takvim kaynakları (kişi, araç gibi)

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DESCRIPTION` | varchar | 255 | Açıklama |
| `NOTES` | varchar | 255 | Not |
| `RESOURCEID` | integer |  | Kaynağın numarası |
| `IMAGEINDEX` | integer |  | Resim sırası |
| `ACTIVE` | varchar | 1 | Aktiflik durumu |

## GENELKAPSAM

Genel kapsam tanımları

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `MASTERKODU` | varchar | 30 | Ana kod |
| `GRUP_TIPI` | varchar | 30 | Grup tipi |
| `GRUP_TANIMI` | varchar | 100 | Grup tanımı |
| `YETKI` | smallint |  | Yetki |
| `KAYIT_TURU` | smallint |  | Kayıt türü |
| `MIKTARI` | double precision |  | Miktar |
| `TARIH1` | timestamp |  | Başlangıç tarihi |
| `TARIH2` | timestamp |  | Bitiş tarihi |
| `SAAT1` | timestamp |  | Başlangıç saati |
| `SAAT2` | timestamp |  | Bitiş saati |
| `FIYATI` | double precision |  | Fiyat |

## GEN_IDT

Kayıt numarası sayaçları

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `GEN_NAME` | varchar | 32 | Sayacın adı |
| `GEN_VALUE` | bigint |  | Sayacın değeri |
| `GEN_DESCRIPTION` | varchar | 100 | Sayacın açıklaması |

## SCRIPT

Ekran olaylarına bağlı betikler *

> Bu tablo tek kaynakta görüldü; adı ve alanları kendi kurulumunuzda kontrol edin.

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) * |
| `SURUM` | smallint |  | Sürüm * |
| `COMPNAME` | varchar | 100 | Bileşenin adı * |
| `COMPBASENAME` | varchar | 100 | Üst bileşenin adı * |
| `EVENTNAME` | varchar | 100 | Olayın adı * |
| `BEFORE_SCRIPT` | blob |  | Olaydan önce çalışan betik * |
| `AFTER_SCRIPT` | blob |  | Olaydan sonra çalışan betik * |
| `PRGKODU` | varchar | 20 | Program kodu * |
| `PREFIX` | varchar | 20 | Ön ek * |

## CUSTOMER_LOG

Program ve bilgisayar bilgisi günlüğü *

> Bu tablo tek kaynakta görüldü; adı ve alanları kendi kurulumunuzda kontrol edin.

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) * |
| `LOG_TYPE` | smallint |  | Log türü * |
| `PROPERTY_NAME` | varchar | 100 | Özelliğin adı * |
| `PROPERTY_VALUE` | varchar | 200 | Özelliğin değeri * |
| `PRGKODU` | varchar | 20 | Program kodu * |
| `MAKINEID` | varchar | 100 | Bilgisayarın kimliği * |
| `KAYIT_TARIHI` | timestamp |  | Kayıt zamanı * |
| `UNIQUE_CNT` | bigint |  | Tekillik sayacı * |
