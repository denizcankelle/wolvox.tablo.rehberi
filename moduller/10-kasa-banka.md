# Kasa ve Banka Modülü

[← Ana sayfa](../README.md) · 22 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`KASA`](#kasa) | Kasa tanımları | 16 |
| [`KASAHR`](#kasahr) | Kasa hareketleri | 36 |
| [`BANKA_ADI`](#banka_adi) | Banka tanımları | 19 |
| [`BANKA_HESAP`](#banka_hesap) | Banka hesapları | 14 |
| [`BANKAHR`](#bankahr) | Banka hareketleri | 31 |
| [`BANKAHR_GMDETAY`](#bankahr_gmdetay) | Banka hareketinin muhasebe ayrıntıları * | 4 |
| [`BANKAHR_IMPORT`](#bankahr_import) | Bankadan aktarılan hesap hareketleri * | 9 |
| [`BANKAHR_IMPORT_ACIK`](#bankahr_import_acik) | Aktarılan banka hareketi açıklama eşleştirmeleri * | 15 |
| [`BANKA_POS_DETAY`](#banka_pos_detay) | POS tanımları ve komisyonları | 9 |
| [`BANKA_POS_DETAY_VADE`](#banka_pos_detay_vade) | POS taksit ve vade oranları | 4 |
| [`BANKA_KK_DETAY`](#banka_kk_detay) | Bankanın kredi kartı ayrıntıları * | 9 |
| [`KREDI_KARTI`](#kredi_karti) | Kredi kartı tanımları * | 17 |
| [`BANKA_CEKSENET`](#banka_ceksenet) | Bankaya verilen çek ve senetler | 5 |
| [`BANKA_KREDI_KUL`](#banka_kredi_kul) | Kullanılan banka kredileri * | 21 |
| [`BANKA_KREDI_KUL_DETAY`](#banka_kredi_kul_detay) | Kredi geri ödeme planı * | 15 |
| [`BANKA_KREDI_KUL_DETAY_ODEME`](#banka_kredi_kul_detay_odeme) | Kredi taksit ödemeleri * | 7 |
| [`BANKA_TATIL`](#banka_tatil) | Banka tatil tanımları * | 2 |
| [`BANKA_TATIL_DETAY`](#banka_tatil_detay) | Banka tatil günleri * | 4 |
| [`FIN_EMIRLER`](#fin_emirler) | Finans emirleri * | 3 |
| [`FINANSAL_ANALIZ`](#finansal_analiz) | Finansal analiz kayıtları | 13 |
| [`PARA_SAYMA`](#para_sayma) | Para sayma dökümü * | 3 |
| [`HRK_ACIKLAMA`](#hrk_aciklama) | Hareket açıklama tanımları | 5 |

## KASA

Kasa tanımları

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `KAYIT_TARIHI` | timestamp |  | Kayıt zamanı |
| `YETKILISI` | varchar | 101 | Yetkili kişi |
| `KASA_ADI` | varchar | 20 | Kasa adı |
| `OZEL_KODU` | varchar | 20 | Özel kod |
| `ACIKLAMA1` | varchar | 60 | Açıklama 1 |
| `ACIKLAMA2` | varchar | 60 | Açıklama 2 |
| `ACIKLAMA3` | varchar | 60 | Açıklama 3 |
| `MUH_KODU` | varchar | 30 | Muhasebe hesap kodu |
| `KAYDEDEN` | varchar | 20 | Kaydı açan kullanıcı |
| `DEGISTIREN` | varchar | 20 | Son değiştiren kullanıcı |
| `DEGISTIRME_TARIHI` | timestamp |  | Son değişiklik zamanı |
| `TERMINALLER` | blob |  | Kullanabilen terminaller |
| `KULLANICILAR` | blob |  | Kullanabilen kullanıcılar |
| `SUBE_KODU` | varchar | 30 | Şube kodu |
| `AKTIF` | smallint |  | Aktif mi? (1 aktif, 0 pasif) |

## KASAHR

Kasa hareketleri

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `TARIHI` | timestamp |  | Tarih |
| `EVRAK_NO` | varchar | 20 | Evrak numarası |
| `OZEL_KODU` | varchar | 20 | Özel kod |
| `GRUBU` | varchar | 35 | Ana grup |
| `ARA_GRUBU` | varchar | 35 | Ara grup |
| `ALT_GRUBU` | varchar | 35 | Alt grup |
| `DOVIZ_KULLAN` | smallint |  | Döviz kullanılıyor mu? |
| `DOVIZ_BIRIMI` | varchar | 4 | Döviz birimi |
| `DOVIZ_ALIS` | double precision |  | Belge anındaki alış kuru |
| `DOVIZ_SATIS` | double precision |  | Belge anındaki satış kuru |
| `KPBDVZ` | smallint |  | Belge yerel parayla mı dövizle mi işlendi |
| `KASA_ADI` | varchar | 20 | Kasa adı |
| `ACIKLAMA` | varchar | 100 | Açıklama |
| `BANKA_ADI` | varchar | 70 | Banka adı |
| `MUH_KODU` | varchar | 30 | Muhasebe hesap kodu |
| `BLCHKODU` | bigint |  | Bağlı kaydın numarası (`CARIHR.BLKODU`) |
| `BLCSKODU` | bigint |  | Bağlı kaydın numarası (`CEK_SENET.BLKODU`) |
| `KPB_GLTUT` | double precision |  | Gelen tutar (yerel para) |
| `KPB_GDTUT` | double precision |  | Giden tutar (yerel para) |
| `DVZ_GLTUT` | double precision |  | Gelen tutar (döviz) |
| `DVZ_GDTUT` | double precision |  | Giden tutar (döviz) |
| `KAYDEDEN` | varchar | 20 | Kaydı açan kullanıcı |
| `DEGISTIREN` | varchar | 20 | Son değiştiren kullanıcı |
| `DEGISTIRME_TARIHI` | timestamp |  | Son değişiklik zamanı |
| `SILINDI` | smallint |  | Silindi mi? Raporda `SILINDI = 0` süzün |
| `BLBNHSKODU` | bigint |  | Bağlı kaydın numarası (`BANKA_HESAP.BLKODU`) |
| `GM_ENTEGRASYON` | smallint |  | Genel muhasebeye aktarım bilgisi |
| `BLCRKODU` | bigint |  | Bağlı kaydın numarası (`CARI.BLKODU`) |
| `OFFLINE_DURUM` | smallint |  | Çevrimdışı eşitleme durumu |
| `BAG_NO` | varchar | 30 | Bağlantı numarası (aynı işlemin kayıtlarını eşler) |
| `SOURCE_APP` | varchar | 20 | Kaydı oluşturan uygulama |
| `KAYIT_TARIHI` | timestamp |  | Kayıt zamanı |
| `EDF_BELGE_TURU` | varchar | 30 | e-Defter belge türü |
| `EDF_BELGE_TURU_DIG` | varchar | 30 | e-Defter diğer belge türü açıklaması |
| `OFFLINE_GUID` | varchar | 40 | Çevrimdışı eşitleme kimliği |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLCHKODU` | [`CARIHR`](04-cari.md#carihr) | BLKODU ile eşleşir |
| `BLCSKODU` | [`CEK_SENET`](11-cek-doviz.md#cek_senet) | BLKODU ile eşleşir |
| `BLBNHSKODU` | [`BANKA_HESAP`](#banka_hesap) | BLKODU ile eşleşir |
| `BLCRKODU` | [`CARI`](04-cari.md#cari) | BLKODU ile eşleşir |

## BANKA_ADI

Banka tanımları

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `SUBESI` | varchar | 30 | Şube |
| `YETKILISI` | varchar | 30 | Yetkili kişi |
| `TELEFON_1` | varchar | 20 | Telefon 1 |
| `TELEFON_2` | varchar | 20 | Telefon 2 |
| `FAKS` | varchar | 20 | Faks |
| `E_MAIL` | varchar | 60 | E-posta |
| `WEB` | varchar | 100 | Web adresi |
| `ADRESI` | varchar | 250 | Adres |
| `NOT_1` | varchar | 60 | Not 1 |
| `NOT_2` | varchar | 60 | Not 2 |
| `KAYDEDEN` | varchar | 20 | Kaydı açan kullanıcı |
| `DEGISTIREN` | varchar | 20 | Son değiştiren kullanıcı |
| `DEGISTIRME_TARIHI` | timestamp |  | Son değişiklik zamanı |
| `HESAP_NO` | varchar | 30 | Hesap numarası |
| `BANKA_ADI` | varchar | 30 | Banka adı |
| `SUBE_KODU` | varchar | 30 | Şube kodu |
| `OFFLINE_DURUM` | smallint |  | Çevrimdışı eşitleme durumu |
| `KAYIT_TARIHI` | timestamp |  | Kayıt zamanı |

## BANKA_HESAP

Banka hesapları

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `HESAP_NO` | varchar | 30 | Hesap numarası |
| `HESAP_TURU` | varchar | 4 | Hesap türü |
| `MUH_KODU` | varchar | 30 | Muhasebe hesap kodu |
| `VADELI` | smallint |  | Vadeli hesap mı? |
| `TANIMI` | varchar | 30 | Tanım |
| `KREDI_LIMITI` | double precision |  | Kredi limiti |
| `CEK_KREDI_HESABI` | smallint |  | Çek kredi hesabı mı? |
| `IBAN_NO` | varchar | 40 | IBAN |
| `ACILIS_TARIHI` | timestamp |  | Açılış tarihi |
| `KAPANIS_TARIHI` | timestamp |  | Kapanış tarihi |
| `SWIFT` | varchar | 25 | SWIFT kodu |
| `MUH_KODU_CEK_TEMINAT` | varchar | 30 | Teminat çekleri muhasebe hesap kodu |
| `NOT_1` | varchar | 150 | Not 1 * |

## BANKAHR

Banka hareketleri

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `EVRAK_NO` | varchar | 20 | Evrak numarası |
| `OZEL_KODU` | varchar | 20 | Özel kod |
| `TARIHI` | timestamp |  | Tarih |
| `VADESI` | timestamp |  | Vade tarihi |
| `ISLEM_TURU` | smallint |  | İşlem türü |
| `ACIKLAMA` | varchar | 100 | Açıklama |
| `BAG_NO` | varchar | 30 | Bağlantı numarası (aynı işlemin kayıtlarını eşler) |
| `MUH_HESKODU` | varchar | 30 | Muhasebe hesap kodu |
| `PROVIZYON_TUTARI` | double precision |  | Provizyon tutarı |
| `ISLEM_TUTARI` | double precision |  | İşlem tutarı |
| `SILINDI` | smallint |  | Silindi mi? Raporda `SILINDI = 0` süzün |
| `KAYDEDEN` | varchar | 20 | Kaydı açan kullanıcı |
| `DEGISTIREN` | varchar | 20 | Son değiştiren kullanıcı |
| `DEGISTIRME_TARIHI` | timestamp |  | Son değişiklik zamanı |
| `TUTAR_BORC` | double precision |  | Borç tutarı |
| `TUTAR_ALACAK` | double precision |  | Alacak tutarı |
| `BLHSKODU` | bigint |  | Bağlı kaydın numarası (`BANKA_HESAP.BLKODU`) |
| `POS_TANIMI` | varchar | 25 | POS tanımı |
| `KPB_TUTARI` | double precision |  | Tutar (yerel para) |
| `BLCRKODU` | bigint |  | Bağlı kaydın numarası (`CARI.BLKODU`) |
| `ENTEGRASYON_DURUMU` | smallint |  | Aktarım durumu |
| `SUBE_KODU` | varchar | 30 | Şube kodu |
| `OFFLINE_DURUM` | smallint |  | Çevrimdışı eşitleme durumu |
| `KAYIT_TARIHI` | timestamp |  | Kayıt zamanı |
| `EDF_BELGE_TURU` | varchar | 30 | e-Defter belge türü |
| `EDF_BELGE_TURU_DIG` | varchar | 30 | e-Defter diğer belge türü açıklaması |
| `HAREKET_TURU` | smallint |  | Hareket türü |
| `DOVIZ_ALIS` | double precision |  | Belge anındaki alış kuru |
| `DOVIZ_SATIS` | double precision |  | Belge anındaki satış kuru |
| `SOURCE_APP` | varchar | 20 | Kaydı oluşturan uygulama |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLHSKODU` | [`BANKA_HESAP`](#banka_hesap) | BLKODU ile eşleşir |
| `BLCRKODU` | [`CARI`](04-cari.md#cari) | BLKODU ile eşleşir |

## BANKAHR_GMDETAY

Banka hareketinin muhasebe ayrıntıları *

> Bu tablo tek kaynakta görüldü; adı ve alanları kendi kurulumunuzda kontrol edin.

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `BLMASKODU` | bigint |  | Bağlı olduğu üst kaydın numarası |
| `HESAP_KODU` | varchar | 30 | Hesap kodu |
| `TUTARI` | double precision |  | Tutar |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLMASKODU` | [`BANKAHR`](#bankahr) | BLKODU ile eşleşir * |

## BANKAHR_IMPORT

Bankadan aktarılan hesap hareketleri *

> Bu tablo tek kaynakta görüldü; adı ve alanları kendi kurulumunuzda kontrol edin.

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `ISLEM_TARIHI` | timestamp |  | İşlem tarihi |
| `ISLEM_TUTARI` | double precision |  | İşlem tutarı |
| `ISLEM_KODU` | varchar | 10 | İşlem kodu |
| `ISLEM_ACIKLAMA` | varchar | 50 | İşlem açıklaması |
| `ACIKLAMA` | varchar | 100 | Açıklama |
| `BAG_KODU` | varchar | 30 | Bağlantı kodu |
| `TUTAR_TURU` | smallint |  | Hareketin yönü (1 giriş, 0 çıkış) |
| `SUBE_KODU` | varchar | 30 | Şube kodu |

## BANKAHR_IMPORT_ACIK

Aktarılan banka hareketi açıklama eşleştirmeleri *

> Bu tablo tek kaynakta görüldü; adı ve alanları kendi kurulumunuzda kontrol edin.

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `DURUM` | smallint |  | Durum |
| `BAGKODU` | smallint |  | Bağlantı kodu |
| `BLBANKAKODU` | bigint |  | Bağlı kaydın numarası (`BANKA_ADI.BLKODU`) |
| `SUBE_KODU` | varchar | 30 | Şube kodu |
| `ACIKLAMA` | varchar | 100 | Açıklama |
| `ACIKLAMA2` | varchar | 100 | Açıklama 2 |
| `TUTAR` | double precision |  | Tutar |
| `BELGE_NO` | varchar | 30 | Belge numarası |
| `DOVIZ_BIRIMI` | varchar | 3 | Döviz birimi |
| `HAREKET_TIPI` | varchar | 11 | Hareket tipi |
| `HAREKET_ACIKLAMA` | varchar | 100 | Hareket açıklaması |
| `BANKA_ADI` | varchar | 30 | Banka adı |
| `BANKA_HESAP_KODU` | varchar | 30 | Banka hesap kodu |
| `BANKA_IBAN` | varchar | 30 | Banka IBAN |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLBANKAKODU` | [`BANKA_ADI`](#banka_adi) | BLKODU ile eşleşir |

## BANKA_POS_DETAY

POS tanımları ve komisyonları

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `BLMASKODU` | bigint |  | Bağlı olduğu üst kaydın numarası |
| `TANIMI` | varchar | 15 | Tanım |
| `VADE_ORANI` | double precision |  | Vade oranı |
| `VADE_GUNU` | smallint |  | Vade günü |
| `TAKSIT_SAYISI` | smallint |  | Taksit sayısı |
| `SATIS_VADE_ORANI` | double precision |  | Satış vade oranı |
| `ORTALAMA_VADE_GUNU` | smallint |  | Ortalama vade günü |
| `AKTIF` | smallint |  | Aktif mi? (1 aktif, 0 pasif) |

## BANKA_POS_DETAY_VADE

POS taksit ve vade oranları

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `BLMASKODU` | bigint |  | Bağlı olduğu üst kaydın numarası |
| `BLBNHSKODU` | bigint |  | Bağlı kaydın numarası (`BANKA_HESAP.BLKODU`) |
| `VADE_GUNU` | smallint |  | Vade günü |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLMASKODU` | [`BANKA_POS_DETAY`](#banka_pos_detay) | BLKODU ile eşleşir * |
| `BLBNHSKODU` | [`BANKA_HESAP`](#banka_hesap) | BLKODU ile eşleşir |

## BANKA_KK_DETAY

Bankanın kredi kartı ayrıntıları *

> Bu tablo tek kaynakta görüldü; adı ve alanları kendi kurulumunuzda kontrol edin.

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `BLMASKODU` | bigint |  | Bağlı olduğu üst kaydın numarası |
| `TANIMI` | varchar | 15 | Tanım |
| `HESAP_TURU` | varchar | 4 | Hesap türü |
| `EK_BILGI` | varchar | 50 | Ek bilgi |
| `KART_LIMITI` | double precision |  | Kart limiti |
| `AKTIF` | smallint |  | Aktif mi? (1 aktif, 0 pasif) |
| `MIN_ODEME_ORANI` | double precision |  | En az ödeme oranı |
| `MUH_KODU` | varchar | 30 | Muhasebe hesap kodu |

## KREDI_KARTI

Kredi kartı tanımları *

> Bu tablo tek kaynakta görüldü; adı ve alanları kendi kurulumunuzda kontrol edin.

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `TARIHI` | timestamp |  | Tarih |
| `ACIKLAMA` | varchar | 100 | Açıklama |
| `TUTAR_TURU` | smallint |  | Hareketin yönü (1 giriş, 0 çıkış) |
| `TUTARI` | double precision |  | Tutar |
| `BAG_NO` | varchar | 30 | Bağlantı numarası (aynı işlemin kayıtlarını eşler) |
| `TUTAR_BORC` | double precision |  | Borç tutarı |
| `TUTAR_ALACAK` | double precision |  | Alacak tutarı |
| `SILINDI` | smallint |  | Silindi mi? Raporda `SILINDI = 0` süzün |
| `DONEM_KODU` | integer |  | Dönem kodu |
| `DEVIR` | smallint |  | Devir kaydı mı? |
| `SUBE_KODU` | varchar | 30 | Şube kodu |
| `OFFLINE_DURUM` | smallint |  | Çevrimdışı eşitleme durumu |
| `KAYDEDEN` | varchar | 20 | Kaydı açan kullanıcı |
| `DEGISTIREN` | varchar | 20 | Son değiştiren kullanıcı |
| `DEGISTIRME_TARIHI` | timestamp |  | Son değişiklik zamanı |
| `KAYIT_TARIHI` | timestamp |  | Kayıt zamanı |

## BANKA_CEKSENET

Bankaya verilen çek ve senetler

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLMASKODU` | bigint |  | Bağlı olduğu üst kaydın numarası |
| `TANIMI` | varchar | 30 | Tanım |
| `BASLANGIC_NO` | integer |  | Başlangıç numarası |
| `BITIS_NO` | integer |  | Bitiş numarası |
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |

## BANKA_KREDI_KUL

Kullanılan banka kredileri *

> Bu tablo tek kaynakta görüldü; adı ve alanları kendi kurulumunuzda kontrol edin.

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `TAKSIT_SAYISI` | smallint |  | Taksit sayısı |
| `ORAN_FAIZ` | double precision |  | Faiz oranı |
| `ORAN_BMSV` | double precision |  | BSMV oranı |
| `ORAN_KKDF` | double precision |  | KKDF oranı |
| `ORAN_BRUT` | double precision |  | Brüt oran |
| `ILK_TAKSIT_TARIHI` | timestamp |  | İlk taksit tarihi |
| `TUTAR_ANAPARA` | double precision |  | Anapara tutarı |
| `TUTAR_FAIZ` | double precision |  | Faiz tutarı |
| `TUTAR_BMSV` | double precision |  | BSMV tutarı |
| `TUTAR_KKDF` | double precision |  | KKDF tutarı |
| `TUTAR_TOPLAM` | double precision |  | Toplam tutar |
| `HESAP_KODU_FAIZ` | varchar | 30 | Faiz hesap kodu |
| `HESAP_KODU_BMSV` | varchar | 30 | BSMV hesap kodu |
| `HESAP_KODU_KKDF` | varchar | 30 | KKDF hesap kodu |
| `ACIKLAMA` | varchar | 100 | Açıklama |
| `SUBE_KODU` | varchar | 30 | Şube kodu |
| `ISLEM_TARIHI` | timestamp |  | İşlem tarihi |
| `GM_ENTEGRASYON` | smallint |  | Genel muhasebeye aktarım bilgisi |
| `IPTAL` | smallint |  | İptal edildi mi? |
| `OZEL_KODU` | varchar | 20 | Özel kod |

## BANKA_KREDI_KUL_DETAY

Kredi geri ödeme planı *

> Bu tablo tek kaynakta görüldü; adı ve alanları kendi kurulumunuzda kontrol edin.

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `BLMASKODU` | bigint |  | Bağlı olduğu üst kaydın numarası |
| `SIRA_NO` | smallint |  | Sıra numarası |
| `VADESI` | timestamp |  | Vade tarihi |
| `TUTAR_ANAPARA` | double precision |  | Anapara tutarı |
| `TUTAR_FAIZ` | double precision |  | Faiz tutarı |
| `TUTAR_BMSV` | double precision |  | BSMV tutarı |
| `TUTAR_KKDF` | double precision |  | KKDF tutarı |
| `TUTAR_KALAN_ANAPARA` | double precision |  | Kalan anapara tutarı |
| `TUTAR_ODENEN` | double precision |  | Ödenen tutar |
| `TUTAR_TAKSIT` | double precision |  | Taksit tutarı |
| `ORAN_FAIZ` | double precision |  | Faiz oranı |
| `ORAN_BMSV` | double precision |  | BSMV oranı |
| `ORAN_KKDF` | double precision |  | KKDF oranı |
| `ORAN_BRUT` | double precision |  | Brüt oran |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLMASKODU` | [`BANKA_KREDI_KUL`](#banka_kredi_kul) | BLKODU ile eşleşir * |

## BANKA_KREDI_KUL_DETAY_ODEME

Kredi taksit ödemeleri *

> Bu tablo tek kaynakta görüldü; adı ve alanları kendi kurulumunuzda kontrol edin.

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `BLMASKODU` | bigint |  | Bağlı olduğu üst kaydın numarası |
| `ODEME_TARIHI` | timestamp |  | Ödeme tarihi |
| `ODEME_TUTARI` | double precision |  | Ödeme tutarı |
| `ODEME_TURU` | smallint |  | Ödeme türü |
| `KASA_ADI` | varchar | 20 | Kasa adı |
| `BLBNHSKODU` | bigint |  | Bağlı kaydın numarası (`BANKA_HESAP.BLKODU`) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLMASKODU` | [`BANKA_KREDI_KUL_DETAY`](#banka_kredi_kul_detay) | BLKODU ile eşleşir * |
| `BLBNHSKODU` | [`BANKA_HESAP`](#banka_hesap) | BLKODU ile eşleşir |

## BANKA_TATIL

Banka tatil tanımları *

> Bu tablo tek kaynakta görüldü; adı ve alanları kendi kurulumunuzda kontrol edin.

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `TANIMI` | varchar | 30 | Tanım |

## BANKA_TATIL_DETAY

Banka tatil günleri *

> Bu tablo tek kaynakta görüldü; adı ve alanları kendi kurulumunuzda kontrol edin.

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `BLMASKODU` | bigint |  | Bağlı olduğu üst kaydın numarası |
| `TARIHI` | timestamp |  | Tarih |
| `ACIKLAMA` | varchar | 80 | Açıklama |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLMASKODU` | [`BANKA_TATIL`](#banka_tatil) | BLKODU ile eşleşir * |

## FIN_EMIRLER

Finans emirleri *

> Bu tablo tek kaynakta görüldü; adı ve alanları kendi kurulumunuzda kontrol edin.

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DURUM` | smallint |  | Durum |
| `ISLEM_TARIHI` | timestamp |  | İşlem tarihi |
| `ODEME_ADI` | varchar | 80 | Ödeme adı |

## FINANSAL_ANALIZ

Finansal analiz kayıtları

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `TARIHI` | timestamp |  | Tarih |
| `ACIKLAMA` | varchar | 100 | Açıklama |
| `BORC` | double precision |  | Borç |
| `ALACAK` | double precision |  | Alacak |
| `HESAP` | varchar | 6 | Hesap |
| `ISLEM_TIPI` | smallint |  | İşlem tipi |
| `KASA_ADI` | varchar | 20 | Kasa adı |
| `BLBNHSKODU` | bigint |  | Bağlı kaydın numarası (`BANKA_HESAP.BLKODU`) |
| `BANKA_ADI` | varchar | 70 | Banka adı |
| `OZEL_KODU` | varchar | 20 | Özel kod |
| `SUBE_KODU` | varchar | 30 | Şube kodu |
| `BAG_KODU` | varchar | 30 | Bağlantı kodu |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLBNHSKODU` | [`BANKA_HESAP`](#banka_hesap) | BLKODU ile eşleşir |

## PARA_SAYMA

Para sayma dökümü *

> Bu tablo tek kaynakta görüldü; adı ve alanları kendi kurulumunuzda kontrol edin.

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `TANIM` | varchar | 20 | Tanım |
| `ISLEM_TARIHI` | timestamp |  | İşlem tarihi |

## HRK_ACIKLAMA

Hareket açıklama tanımları

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `BAG_NO` | varchar | 30 | Bağlantı numarası (aynı işlemin kayıtlarını eşler) |
| `ACIKLAMA` | varchar | 200 | Açıklama |
| `DURUM` | smallint |  | Durum |
| `OFFLINE_GUID` | varchar | 40 | Çevrimdışı eşitleme kimliği |
