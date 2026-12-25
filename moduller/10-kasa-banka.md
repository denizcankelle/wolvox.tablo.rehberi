# Kasa ve Banka Modülü

[← Ana sayfa](../README.md) · 22 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`KASA`](#kasa) | Kasa tanımları | 16 |
| [`KASAHR`](#kasahr) | Kasa hareketleri | 37 |
| [`BANKA_ADI`](#banka_adi) | Banka tanımları | 35 |
| [`BANKA_HESAP`](#banka_hesap) | Banka hesapları | 32 |
| [`BANKAHR`](#bankahr) | Banka hareketleri | 32 |
| [`BANKAHR_GMDETAY`](#bankahr_gmdetay) | Banka hareketinin muhasebe ayrıntıları | 4 |
| [`BANKAHR_IMPORT`](#bankahr_import) | Bankadan aktarılan hesap hareketleri | 21 |
| [`BANKAHR_IMPORT_ACIK`](#bankahr_import_acik) | Aktarılan banka hareketi açıklama eşleştirmeleri | 28 |
| [`BANKA_POS_DETAY`](#banka_pos_detay) | POS tanımları ve komisyonları | 12 |
| [`BANKA_POS_DETAY_VADE`](#banka_pos_detay_vade) | POS taksit ve vade oranları | 5 |
| [`BANKA_KK_DETAY`](#banka_kk_detay) | Bankanın kredi kartı ayrıntıları | 14 |
| [`KREDI_KARTI`](#kredi_karti) | Kredi kartı tanımları | 20 |
| [`BANKA_CEKSENET`](#banka_ceksenet) | Bankaya verilen çek ve senetler | 10 |
| [`BANKA_KREDI_KUL`](#banka_kredi_kul) | Kullanılan banka kredileri | 26 |
| [`BANKA_KREDI_KUL_DETAY`](#banka_kredi_kul_detay) | Kredi geri ödeme planı | 16 |
| [`BANKA_KREDI_KUL_DETAY_ODEME`](#banka_kredi_kul_detay_odeme) | Kredi taksit ödemeleri | 8 |
| [`BANKA_TATIL`](#banka_tatil) | Banka tatil tanımları | 2 |
| [`BANKA_TATIL_DETAY`](#banka_tatil_detay) | Banka tatil günleri | 4 |
| [`FIN_EMIRLER`](#fin_emirler) | Finans emirleri | 6 |
| [`FINANSAL_ANALIZ`](#finansal_analiz) | Finansal analiz kayıtları | 14 |
| [`PARA_SAYMA`](#para_sayma) | Para sayma dökümü | 4 |
| [`HRK_ACIKLAMA`](#hrk_aciklama) | Hareket açıklama tanımları | 6 |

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
| `BLTRANSFERKODU` | bigint |  | Transferdeki karşı hareketin numarası |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLCHKODU` | [`CARIHR`](04-cari.md#carihr) | BLKODU ile eşleşir |
| `BLCSKODU` | [`CEK_SENET`](11-cek-doviz.md#cek_senet) | BLKODU ile eşleşir |
| `BLBNHSKODU` | [`BANKA_HESAP`](#banka_hesap) | BLKODU ile eşleşir |
| `BLCRKODU` | [`CARI`](04-cari.md#cari) | BLKODU ile eşleşir |

## BANKA_ADI

Banka tanımları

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
| `POS_KULLAN` | smallint |  | POS kullanma seçeneği |
| `KK_KULLAN` | smallint |  | Kredi kartı kullanma seçeneği |
| `MUH_KODUSLIP` | varchar | 30 | Slip muhasebe kodu |
| `MUH_KODUKREDI` | varchar | 30 | Kredi muhasebe kodu |
| `MUH_KODUSLIP2` | varchar | 30 | İkinci slip muhasebe kodu |
| `CEK_KULLAN` | smallint |  | Çek kullanma seçeneği |
| `MUH_KODUCEK` | varchar | 30 | Çek muhasebe kodu |
| `RESMI_TATIL_TANIMI` | varchar | 30 | Resmî tatil tanımı |
| `SANALPOS_KULLAN` | smallint |  | Sanal POS kullanma seçeneği |
| `SANALPOS_ISLETMEKODU` | varchar | 30 | Sanal POS işletme kodu |
| `SANALPOS_KULLANICIADI` | varchar | 30 | Sanal POS kullanıcı adı |
| `SANALPOS_KULLANICISIFRE` | varchar | 30 | Sanal POS kullanıcı şifresi |
| `SANALPOS_HOST` | varchar | 100 | Sanal POS sunucu adresi |
| `SANALPOS_DIGERBANKA` | smallint |  | Sanal POS için diğer banka seçeneği |
| `BANKA_SUBEKODU` | varchar | 10 | Banka şube kodu |
| `MUHKODU_POSIADEKES` | varchar | 30 | POS iade kesintisi muhasebe kodu |

## BANKA_HESAP

Banka hesapları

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
| `NOT_1` | varchar | 150 | Not 1 |
| `BLBNKODU` | bigint |  | Bağlı kaydın numarası (`BANKA_ADI.BLKODU`) |
| `ROTATIF_KRLIMITI` | double precision |  | Rotatif kredi limiti |
| `SUBE_ORTAK_KULLAN` | smallint |  | Şubelerde ortak kullanma seçeneği |
| `MUH_KODU_CEK_TAKAS` | varchar | 30 | Takastaki çeklerin muhasebe kodu |
| `MUH_KODU_SENET_TAKAS` | varchar | 30 | Takastaki senetlerin muhasebe kodu |
| `API_KULLAN` | smallint |  | Banka servisini kullanma seçeneği |
| `API_KUL_ADI` | varchar | 50 | Banka servisi kullanıcı adı |
| `API_KUL_PAROLA` | varchar | 50 | Banka servisi parolası |
| `API_SON_ISLEM_TARIHI` | timestamp |  | Banka servisinden son işlem tarihi |
| `API_ENTEGRASYON` | smallint |  | Banka servisi entegrasyon tipi |
| `API_FIRMA_NO` | varchar | 50 | Banka servisi firma numarası |
| `API_CLIENT_ID` | varchar | 200 | Banka servisi istemci kimliği |
| `API_CLIENT_SECRET` | varchar | 200 | Banka servisi istemci anahtarı |
| `API_HOSTNAME` | varchar | 200 | Banka servisi sunucu adı |
| `API_REMOTEPATH` | varchar | 400 | Banka servisi uzak dizini |
| `API_PORT` | integer |  | Banka servisi bağlantı noktası |
| `API_SERVICEID` | varchar | 10 | Banka servisi numarası |
| `FIN_BLKODU` | bigint |  | Finans entegrasyonundaki kaydın numarası |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLBNKODU` | [`BANKA_ADI`](#banka_adi) | BLKODU ile eşleşir * |

## BANKAHR

Banka hareketleri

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
| `BLTRSKODU` | bigint |  | Transferdeki karşı hareketin numarası |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLHSKODU` | [`BANKA_HESAP`](#banka_hesap) | BLKODU ile eşleşir |
| `BLCRKODU` | [`CARI`](04-cari.md#cari) | BLKODU ile eşleşir |

## BANKAHR_GMDETAY

Banka hareketinin muhasebe ayrıntıları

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

Bankadan aktarılan hesap hareketleri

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
| `API_SOURCE` | varchar | 30 | Banka servisinin kaynağı |
| `API_VERSION` | varchar | 20 | Banka servisi sürümü |
| `API_ID` | varchar | 250 | Banka servisindeki kayıt kimliği |
| `BORCLU_IBAN` | varchar | 40 | Borçlu IBAN |
| `ALACAKLI_IBAN` | varchar | 40 | Alacaklı IBAN |
| `REFERANS_NO` | varchar | 250 | Referans numarası |
| `ERP_BLBNHSKODU` | bigint |  | Bağlı kaydın numarası (`BANKA_HESAP.BLKODU`) |
| `ERP_HESAP_TURU` | varchar | 6 | Eşleşen hesabın türü |
| `ERP_KAYNAK_BANKA_TANIM` | varchar | 250 | Kaynak bankanın tanımı |
| `ERP_ESLESTIRME_MODUL` | smallint |  | Eşleşen modül |
| `ERP_ESLESTIRME_BLKODU` | bigint |  | Eşleşen kaydın numarası, modül `ERP_ESLESTIRME_MODUL` alanında yazar |
| `ERP_ESLESTIRME_TANIM` | varchar | 250 | Eşleşen kaydın tanımı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `ERP_BLBNHSKODU` | [`BANKA_HESAP`](#banka_hesap) | BLKODU ile eşleşir * |

## BANKAHR_IMPORT_ACIK

Aktarılan banka hareketi açıklama eşleştirmeleri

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
| `BLCARIKODU` | bigint |  | Bağlı kaydın numarası (`CARI.BLKODU`) |
| `BLBANKAKODU_VIRMAN` | bigint |  | Virman yapılan bankanın kayıt numarası |
| `BLHRKKODU` | bigint |  | Hareketin kayıt numarası |
| `TRANSFERKODU` | bigint |  | Transferin kayıt numarası |
| `TRANSFER_TARIHI` | timestamp |  | Transfer tarihi |
| `GELEN_VERGI_NO` | varchar | 20 | Gelen işlemdeki vergi numarası |
| `GELEN_IBAN` | varchar | 40 | Gelen işlemdeki IBAN |
| `GIDEN_VERGI_NO` | varchar | 20 | Giden işlemdeki vergi numarası |
| `GIDEN_IBAN` | varchar | 40 | Giden işlemdeki IBAN |
| `BANKA_ID` | varchar | 20 | Bankanın kimliği |
| `KURUM_ID` | varchar | 10 | Kurumun kimliği |
| `SOURCE_CARI_BLKODU` | bigint |  | Bağlı kaydın numarası (`CARI.BLKODU`) |
| `SOURCE_ENT` | smallint |  | Açıklaması bilinmiyor |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLBANKAKODU` | [`BANKA_ADI`](#banka_adi) | BLKODU ile eşleşir |
| `BLCARIKODU` | [`CARI`](04-cari.md#cari) | BLKODU ile eşleşir * |
| `SOURCE_CARI_BLKODU` | [`CARI`](04-cari.md#cari) | BLKODU ile eşleşir * |

## BANKA_POS_DETAY

POS tanımları ve komisyonları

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
| `BAGLI_HESAPNO` | varchar | 30 | Bağlı hesap numarası |
| `PRVZ_KESINTI_TIPI` | smallint |  | Provizyon kesinti tipi |
| `MUH_KODUPOS` | varchar | 30 | POS muhasebe kodu |

## BANKA_POS_DETAY_VADE

POS taksit ve vade oranları

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `BLMASKODU` | bigint |  | Bağlı olduğu üst kaydın numarası |
| `BLBNHSKODU` | bigint |  | Bağlı kaydın numarası (`BANKA_HESAP.BLKODU`) |
| `VADE_GUNU` | smallint |  | Vade günü |
| `BLBNKODU` | bigint |  | Bağlı kaydın numarası (`BANKA_ADI.BLKODU`) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLMASKODU` | [`BANKA_POS_DETAY`](#banka_pos_detay) | BLKODU ile eşleşir * |
| `BLBNHSKODU` | [`BANKA_HESAP`](#banka_hesap) | BLKODU ile eşleşir |
| `BLBNKODU` | [`BANKA_ADI`](#banka_adi) | BLKODU ile eşleşir * |

## BANKA_KK_DETAY

Bankanın kredi kartı ayrıntıları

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
| `KK_NO` | varchar | 20 | Kredi kartı numarası |
| `HESKES_GUNU` | smallint |  | Hesap kesim günü |
| `SONODM_GUNU` | smallint |  | Son ödeme günü |
| `KK_SUBE_ORTAK_KULLAN` | smallint |  | Kartı şubelerde ortak kullanma seçeneği |
| `ASIL_KK_NO` | varchar | 20 | Asıl kartın numarası |

## KREDI_KARTI

Kredi kartı tanımları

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
| `BLBNKODU` | bigint |  | Bağlı kaydın numarası (`BANKA_ADI.BLKODU`) |
| `BLKKKODU` | bigint |  | Bağlı kaydın numarası (`BANKA_KK_DETAY.BLKODU`) |
| `SONODEME_TARIHI` | timestamp |  | Son ödeme tarihi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLBNKODU` | [`BANKA_ADI`](#banka_adi) | BLKODU ile eşleşir * |
| `BLKKKODU` | [`BANKA_KK_DETAY`](#banka_kk_detay) | BLKODU ile eşleşir * |

## BANKA_CEKSENET

Bankaya verilen çek ve senetler

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLMASKODU` | bigint |  | Bağlı olduğu üst kaydın numarası |
| `TANIMI` | varchar | 30 | Tanım |
| `BASLANGIC_NO` | integer |  | Başlangıç numarası |
| `BITIS_NO` | integer |  | Bitiş numarası |
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `HAZIR_NO` | integer |  | Hazır numara |
| `BAGLI_HESAPNO` | varchar | 30 | Bağlı hesap numarası |
| `BASINA_EKLE` | varchar | 6 | Başına eklenecek metin |
| `BASAMAK_SAYISI` | smallint |  | Basamak sayısı |
| `HESAP_KODUCEK` | varchar | 30 | Çek hesap kodu |

## BANKA_KREDI_KUL

Kullanılan banka kredileri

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
| `TUTAR_DOSYAMSRF` | double precision |  | Dosya masrafı tutarı |
| `BLBNHSKODU_KAYNAK` | bigint |  | Bağlı kaydın numarası (`BANKA_HESAP.BLKODU`) |
| `BLBNHSKODU_HEDEF` | bigint |  | Bağlı kaydın numarası (`BANKA_HESAP.BLKODU`) |
| `HESAP_KODU_DOSYAMSRF` | varchar | 30 | Dosya masrafı hesap kodu |
| `YAPILANDIRMA` | smallint |  | Yapılandırma seçeneği |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLBNHSKODU_KAYNAK` | [`BANKA_HESAP`](#banka_hesap) | BLKODU ile eşleşir * |
| `BLBNHSKODU_HEDEF` | [`BANKA_HESAP`](#banka_hesap) | BLKODU ile eşleşir * |

## BANKA_KREDI_KUL_DETAY

Kredi geri ödeme planı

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
| `TUTAR_ODENEN_DEVIR` | double precision |  | Devreden ödenmiş tutar |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLMASKODU` | [`BANKA_KREDI_KUL`](#banka_kredi_kul) | BLKODU ile eşleşir * |

## BANKA_KREDI_KUL_DETAY_ODEME

Kredi taksit ödemeleri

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
| `BLPLANKODU` | bigint |  | Bağlı kaydın numarası (`BANKA_KREDI_KUL_DETAY.BLKODU`) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLMASKODU` | [`BANKA_KREDI_KUL_DETAY`](#banka_kredi_kul_detay) | BLKODU ile eşleşir * |
| `BLBNHSKODU` | [`BANKA_HESAP`](#banka_hesap) | BLKODU ile eşleşir |
| `BLPLANKODU` | [`BANKA_KREDI_KUL_DETAY`](#banka_kredi_kul_detay) | BLKODU ile eşleşir * |

## BANKA_TATIL

Banka tatil tanımları

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `TANIMI` | varchar | 30 | Tanım |

## BANKA_TATIL_DETAY

Banka tatil günleri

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

Finans emirleri

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DURUM` | smallint |  | Durum |
| `ISLEM_TARIHI` | timestamp |  | İşlem tarihi |
| `ODEME_ADI` | varchar | 80 | Ödeme adı |
| `FIN_BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `CARIHR_BLKODU` | bigint |  | Bağlı kaydın numarası (`CARIHR.BLKODU`) |
| `BANKAHR_BLKODU` | bigint |  | Bağlı kaydın numarası (`BANKAHR.BLKODU`) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `CARIHR_BLKODU` | [`CARIHR`](04-cari.md#carihr) | BLKODU ile eşleşir * |
| `BANKAHR_BLKODU` | [`BANKAHR`](#bankahr) | BLKODU ile eşleşir * |

## FINANSAL_ANALIZ

Finansal analiz kayıtları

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
| `ISLEM_TAMAM` | smallint |  | İşlemin tamamlanma durumu |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `BLBNHSKODU` | [`BANKA_HESAP`](#banka_hesap) | BLKODU ile eşleşir |

## PARA_SAYMA

Para sayma dökümü

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `TANIM` | varchar | 20 | Tanım |
| `ISLEM_TARIHI` | timestamp |  | İşlem tarihi |
| `FORM_DATA` | blob |  | Formun verisi |

## HRK_ACIKLAMA

Hareket açıklama tanımları

**Birincil anahtar:** `BLKODU`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BLKODU` | bigint |  | Kaydın numarası (birincil anahtar) |
| `BAG_NO` | varchar | 30 | Bağlantı numarası (aynı işlemin kayıtlarını eşler) |
| `ACIKLAMA` | varchar | 200 | Açıklama |
| `DURUM` | smallint |  | Durum |
| `OFFLINE_GUID` | varchar | 40 | Çevrimdışı eşitleme kimliği |
| `BLHRKODU` | bigint |  | Bağlı hareket satırının numarası |
