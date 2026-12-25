# Restaurant

[← Home](../README.md) · [Türkçe](../../moduller/17-restoran.md) · 30 tables

| Table | Description |
|---|---|
| [`ADISYONFIS`](#adisyonfis) | Restaurant bills |
| [`ADISYONHAREKET`](#adisyonhareket) | Item lines of a restaurant bill |
| [`ADISYONODEME`](#adisyonodeme) | Restaurant bill payments |
| [`ADISYONODEMEHR`](#adisyonodemehr) | Lines of a restaurant bill payment |
| [`ADISYONCARIHR`](#adisyoncarihr) | Account movements of a restaurant bill |
| [`ADISYONSTOKDETAY`](#adisyonstokdetay) | Details of restaurant items |
| [`ADISYONBUTON`](#adisyonbuton) | Item buttons on the sales screen |
| [`ADISYONHAREKETPRINT`](#adisyonhareketprint) | Print queue of restaurant bill lines |
| [`ADISYONMUTFAKPRINT`](#adisyonmutfakprint) | Kitchen printer definitions |
| [`ADISYON_MUTFAK`](#adisyon_mutfak) | Kitchen screen records |
| [`ADISYON_MUTFAK_MESAJ`](#adisyon_mutfak_mesaj) | Messages sent to the kitchen |
| [`ADISYON_FISTIPI`](#adisyon_fistipi) | Restaurant bill types |
| [`ADISYON_BOLUM_ESLESME`](#adisyon_bolum_eslesme) | Section matching |
| [`ADISYON_DISKO_FIYAT`](#adisyon_disko_fiyat) | Special prices by time or day |
| [`ADISYON_REZERVASYON`](#adisyon_rezervasyon) | Table reservations |
| [`ADISYON_REZERVASYON_MASA`](#adisyon_rezervasyon_masa) | Tables of a reservation |
| [`MASA`](#masa) | Tables in the restaurant |
| [`MASA_SURE_TARIFE`](#masa_sure_tarife) | Time-based table tariffs |
| [`HHOURS_TANIM`](#hhours_tanim) | Happy hour definitions |
| [`HHOURS_INDIRIM`](#hhours_indirim) | Happy hour discounts |
| [`HHOURS_FISKOSUL`](#hhours_fiskosul) | Bill conditions of a happy hour |
| [`HHOURS_KAMPKOSUL`](#hhours_kampkosul) | Campaign conditions of a happy hour |
| [`HHOURS_HAREKET`](#hhours_hareket) | Happy hour movements |
| [`EADISYONHR`](#eadisyonhr) | E-bill movements |
| [`KURYEHAKEDIS`](#kuryehakedis) | Courier earnings |
| [`KURYEPARATESLIM`](#kuryeparateslim) | Cash handed over by couriers |
| [`YSURUN`](#ysurun) | Food delivery site items |
| [`YSURUNDETAY`](#ysurundetay) | Food delivery site item details |
| [`YSURUNESLESME`](#ysuruneslesme) | Food delivery site item matching |
| [`TSMLOG`](#tsmlog) | Cash register (TSM) transaction log |

## ADISYONFIS

Restaurant bills

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `MASAADI` | varchar | 20 | Table name (restaurant) |
| `ADISYONNO` | integer |  | Bill number |
| `BLCRKODU` | bigint |  | Number of the linked record (`CARI.BLKODU`) |
| `DURUMU` | integer |  | Status |
| `ACILISTARIHI` | timestamp |  | Opening time |
| `KAPANISTARIHI` | timestamp |  | Closing time |
| `OZELKODU` | varchar | 100 | Special code |
| `ADI` | varchar | 50 | Name |
| `SOYADI` | varchar | 50 | Last name |
| `TICARI_UNVANI` | varchar | 250 | Company name |
| `ACIKLAMA` | varchar | 400 | Description |
| `GARSONADI` | varchar | 50 | Waiter's first name |
| `GARSONSOYADI` | varchar | 50 | Waiter's last name |
| `ADRES` | varchar | 250 | Address |
| `KISISAYISI` | integer |  | Number of people |
| `ARATUTAR` | double precision |  | Subtotal |
| `INDIRIM` | double precision |  | Discount |
| `TOPLAMTUTAR` | double precision |  | Total amount |
| `BLFTKODU` | bigint |  | Number of the linked record (`FATURA.BLKODU`) |
| `BLRZVKODU` | bigint |  | Number of the linked record (`ADISYON_REZERVASYON.BLKODU`) |
| `INDIRIMORANI` | double precision |  | Discount rate |
| `SUBE_KODU` | varchar | 30 | Branch code |
| `OFFLINE_DURUM` | smallint |  | Offline synchronisation status |
| `TESLIM_DURUM` | smallint |  | Delivery status |
| `CIKIS_ZAMANI` | timestamp |  | Exit time |
| `DONUS_ZAMANI` | timestamp |  | Return time |
| `DOVIZ_BIRIMI` | varchar | 6 | Currency |
| `TELEFON` | varchar | 20 | Phone |
| `BARKODU` | varchar | 100 | Barcode |
| `MUHASEBELENDI` | smallint |  | Has it been posted? |
| `OFFLINE_GUID` | varchar | 40 | Offline synchronisation ID |
| `YAZDIRILDI` | smallint |  | Has it been printed? |
| `ONLINE_ID` | varchar | 520 | ID in the online system |
| `ARATUTAR_DVZ` | double precision |  | Subtotal (foreign currency) |
| `INDIRIM_DVZ` | double precision |  | Discount (foreign currency) |
| `TOPLAMTUTAR_DVZ` | double precision |  | Total amount (foreign currency) |
| `DEGISTIRME_TARIHI` | timestamp |  | Last change time |
| `MASATIPI` | smallint |  | Table type |
| `OZELKODU2` | varchar | 100 | Special code 2 |
| `BLGRKODU` | bigint |  | Number of the linked group record |
| `ALARMTARIH` | timestamp |  | Alarm time |
| `INDIRIMVAR` | smallint |  | Whether there is a discount |
| `RESMIADISYONSONSATIR` | smallint |  | Last line on the official check |
| `OTOMATIKEKSTRA` | double precision |  | Automatic extra amount |
| `KREDIKARTBLKODU` | bigint |  | Number of the linked record (`KREDILIKART.BLKODU`) |
| `ADISYONNO_GORUNTU` | varchar | 20 | Displayed check number |
| `IPTALTOPLAM` | double precision |  | Cancelled total |
| `PAKETICDIS` | smallint |  | Whether the takeaway is internal or external |
| `CARIGRUBU` | varchar | 35 | Account group |
| `ADISYONNO_PRINT` | varchar | 20 | Printed check number |
| `IPTALTOPLAM_DVZ` | double precision |  | Cancelled total, foreign currency |
| `OTOMATIKEKSTRA_DVZ` | double precision |  | Automatic extra amount, foreign currency |
| `FISIACAN` | varchar | 50 | Who opened the slip |
| `FISIKAPATAN` | varchar | 50 | Who closed the slip |
| `ONCEKIMASAADI` | varchar | 20 | Previous table name |
| `AKTARIMZAMANI` | timestamp |  | Transfer time |
| `PAKETODEMETIPI` | smallint |  | Payment type for delivery |
| `TSM_DURUMU` | smallint |  | TSM status |
| `YSEPETI_DURUMU` | smallint |  | Yemeksepeti status |
| `FISTIPIKODU` | bigint |  | Number of the linked record (`ADISYON_FISTIPI.BLKODU`) |
| `PRINTSESSIONID` | bigint |  | Print session number |
| `TSM_IDKODU` | bigint |  | TSM record number |
| `TIPTOPLAMI` | double precision |  | Tip total |
| `TIPTOPLAMI_DVZ` | double precision |  | Tip total, foreign currency |
| `SON_YAZDIRMA_TARIHI` | timestamp |  | Last print time |
| `ONCEKI_TOPLAMTUTAR` | double precision |  | Previous total amount |
| `KOMISYONTOPLAMI` | double precision |  | Commission total |
| `KOMISYONTOPLAMI_DVZ` | double precision |  | Commission total, foreign currency |
| `ONLINE_KOORDINAT` | varchar | 50 | Coordinates of the online order |
| `GELAL_DURUM` | smallint |  | Pickup status |
| `GETIR_DURUMU` | smallint |  | Getir status |
| `GETIR_TIPI` | smallint |  | Getir order type |
| `GETIR_KURYETIPI` | smallint |  | Getir courier type |
| `ONLINE_ODEME` | smallint |  | Online payment option |
| `MANUELEKSTRA` | double precision |  | Manual extra amount |
| `MANUELEKSTRA_DVZ` | double precision |  | Manual extra amount, foreign currency |
| `ERP_BELGE_TIPI` | smallint |  | Document type in the program |
| `OTOMATIKEKSTRA_IPTAL` | smallint |  | Option to cancel the automatic extra |
| `GETIR_RESTORANID` | varchar | 150 | Getir restaurant ID |
| `DISARDANEKSTRA` | double precision |  | External extra amount |
| `DISARDANEKSTRA_DVZ` | double precision |  | External extra amount, foreign currency |
| `INDIRIMACIKLAMA` | varchar | 400 | Discount note |
| `REZZTA_CRID` | varchar | 16 | Rezzta customer ID |
| `REZZTA_PUAN` | double precision |  | Rezzta points |
| `REZZTA_PUAN_KPB` | double precision |  | Rezzta points in the main currency |
| `REZZTA_PUAN_SITE` | smallint |  | Meaning not known |
| `REZZTA_UYEID` | bigint |  | Rezzta member number |
| `SIRAMATIKNO` | integer |  | Queue number |
| `GETIR_SON_DURUM_TARIHI` | timestamp |  | Getir last status time |
| `KIOSK_INVOICEID` | smallint |  | Kiosk invoice ID |
| `KIOSK_INVOICENO` | varchar | 100 | Kiosk invoice number |
| `KIOSK_SALEUID` | varchar | 50 | Kiosk sale identifier |
| `KIOSK_DOCUMENTNO` | varchar | 50 | Kiosk document number |
| `ANDROIDPOS_ORDERNO` | bigint |  | Android POS order number |
| `ANDROIDPOS_ODEMELER` | blob |  | Android POS payments |
| `KIOSK` | smallint |  | Kiosk order option |
| `TSMGUID` | varchar | 40 | TSM record identifier |
| `TSMSEND` | smallint |  | Whether it was sent to TSM |
| `HH_INDIRIM` | double precision |  | Happy hour discount |
| `HH_INDIRIM_DVZ` | double precision |  | Happy hour discount, foreign currency |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLCRKODU` | [`CARI`](04-cari.md#cari) | matches BLKODU |
| `BLFTKODU` | [`FATURA`](06-fatura.md#fatura) | matches BLKODU |
| `BLRZVKODU` | [`ADISYON_REZERVASYON`](#adisyon_rezervasyon) | matches BLKODU |
| `KREDIKARTBLKODU` | [`KREDILIKART`](16-perakende.md#kredilikart) | matches BLKODU * |
| `FISTIPIKODU` | [`ADISYON_FISTIPI`](#adisyon_fistipi) | matches BLKODU * |

## ADISYONHAREKET

Item lines of a restaurant bill

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `BLFISKODU` | bigint |  | Number of the linked record (`ADISYONFIS.BLKODU`) |
| `BLSTKODU` | bigint |  | Number of the linked record (`STOK.BLKODU`) |
| `STOKKODU` | varchar | 30 | Item code |
| `URUNADI` | varchar | 250 | Product name |
| `FIYATI` | double precision |  | Price |
| `MIKTARI` | double precision |  | Quantity |
| `TOPLAM` | double precision |  | Total |
| `EKLEYEN` | varchar | 101 | User who added it |
| `TARIH` | timestamp |  | Date |
| `SIRALAMAKODU` | double precision |  | Sort value |
| `IPTAL` | smallint |  | Is cancelled? |
| `IPTALNEDENI` | varchar | 100 | Cancellation reason |
| `MENU` | smallint |  | Is a menu? |
| `GRUP_ADI` | varchar | 35 | Group name |
| `YAZDIRILDI` | smallint |  | Has it been printed? |
| `ACIKLAMA` | varchar | 100 | Description |
| `BIRIMI` | varchar | 15 | Unit |
| `TARIFE` | varchar | 30 | Tariff |
| `INDIRIMORANI` | double precision |  | Discount rate |
| `KDVORANI` | double precision |  | VAT rate |
| `MUH_KODU_GENEL` | varchar | 30 | Ledger account code |
| `BARKODU` | varchar | 100 | Barcode |
| `STOK_BIRIMI` | varchar | 15 | Item unit |
| `SERINO` | varchar | 40 | Serial number |
| `HAZIR` | smallint |  | Is it ready? |
| `DEPO_ADI` | varchar | 30 | Warehouse name |
| `GRUP_ADI_ARA` | varchar | 35 | Sub group name |
| `GRUP_ADI_ALT` | varchar | 35 | Lower group name |
| `SURE_MIKTARI` | integer |  | Duration quantity |
| `SURE_ACILIS_TOPLAM` | double precision |  | Duration opening total |
| `ACIKLAMAHRKODU` | bigint |  | Number of the line the note belongs to |
| `TEMELFIYAT` | double precision |  | Base price |
| `ACIKLAMABLKODU` | bigint |  | Number of the note record |
| `YAZDIRILAN_MIKTAR` | double precision |  | Printed quantity |
| `SUREBASLAMATARIHI` | timestamp |  | Start time of the duration |
| `SUREBITISTARIHI` | timestamp |  | End time of the duration |
| `BLONODEMEKODU` | bigint |  | Number of the linked record (`ONODEME_SATIS.BLKODU`) |
| `BLMUTFAKPRINTKODU` | bigint |  | Number of the linked record (`ADISYONMUTFAKPRINT.BLKODU`) |
| `IKRAMDURUM` | smallint |  | Complimentary status |
| `IKRAMFIYAT` | double precision |  | Complimentary price |
| `IPTALEDEN` | varchar | 101 | Who cancelled it |
| `IPTALZAMAN` | timestamp |  | Cancellation time |
| `TESLIMZAMAN` | timestamp |  | Delivery time |
| `SERVISSURESI` | integer |  | Service time |
| `TESLIMGECENSURE` | integer |  | Time until delivery |
| `ACIKLAMAHRKODU2` | bigint |  | Number of the second line the note belongs to |
| `BLGARSONKODU` | bigint |  | Record number of the waiter |
| `BLPRINTHRKODU` | bigint |  | Number of the linked record (`ADISYONHAREKETPRINT.BLKODU`) |
| `URUNADI_YD` | varchar | 250 | Product name in a foreign language |
| `MARSZAMAN` | timestamp |  | Time the kitchen was told to start |
| `PRINTSESSIONID` | bigint |  | Print session number |
| `HRTIPI` | smallint |  | Movement type |
| `MIKTARGIRISIPASIF` | smallint |  | Option to turn off quantity entry |
| `KDV_ISTISNA_KODU` | varchar | 6 | VAT exemption code |
| `EKSTRAMI` | smallint |  | Extra option |
| `INDIRIMACIKLAMA` | varchar | 400 | Discount note |
| `MASAAKTARIM` | smallint |  | Table transfer status |
| `IKRAMTARIHI` | timestamp |  | Time it was made complimentary |
| `SRVROBOT_MIKTARI` | double precision |  | Quantity given to the service robot |
| `HH_INDIRIMORANI` | double precision |  | Happy hour discount rate |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLFISKODU` | [`ADISYONFIS`](#adisyonfis) | matches BLKODU |
| `BLSTKODU` | [`STOK`](01-stok-kart.md#stok) | matches BLKODU |
| `BLONODEMEKODU` | [`ONODEME_SATIS`](16-perakende.md#onodeme_satis) | matches BLKODU * |
| `BLMUTFAKPRINTKODU` | [`ADISYONMUTFAKPRINT`](#adisyonmutfakprint) | matches BLKODU * |
| `BLPRINTHRKODU` | [`ADISYONHAREKETPRINT`](#adisyonhareketprint) | matches BLKODU * |

## ADISYONODEME

Restaurant bill payments

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `BLFISKODU` | bigint |  | Number of the linked record (`ADISYONFIS.BLKODU`) |
| `ISLEM_TURU` | smallint |  | Transaction type |
| `BANKA_ADI` | varchar | 50 | Bank name |
| `BLBNHSKODU` | bigint |  | Number of the linked record (`BANKA_HESAP.BLKODU`) |
| `POS_DETAY` | varchar | 50 | POS detail |
| `KASA_ADI` | varchar | 50 | Cash account name |
| `TUTAR` | double precision |  | Amount |
| `KOMISYON_ORANI` | double precision |  | Commission rate |
| `PARAUSTUTUTAR` | double precision |  | Change amount |
| `PARAUSTUSIMGE` | varchar | 5 | Currency of the change |
| `PARAUSTUTUTAR_KPB` | double precision |  | Change amount (local currency) |
| `TUTAR_KPB` | double precision |  | Amount (local currency) |
| `SIMGE` | varchar | 4 | Symbol |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLFISKODU` | [`ADISYONFIS`](#adisyonfis) | matches BLKODU |
| `BLBNHSKODU` | [`BANKA_HESAP`](10-kasa-banka.md#banka_hesap) | matches BLKODU |

## ADISYONODEMEHR

Lines of a restaurant bill payment

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `BLFISKODU` | bigint |  | Number of the linked record (`ADISYONFIS.BLKODU`) |
| `MIKTAR` | double precision |  | Quantity |
| `ODEMEBLKODU` | bigint |  | Number of the linked record (`ADISYONODEME.BLKODU`) |
| `FISHRBLKODU` | bigint |  | Number of the linked record (`ADISYONHAREKET.BLKODU`) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLFISKODU` | [`ADISYONFIS`](#adisyonfis) | matches BLKODU |
| `ODEMEBLKODU` | [`ADISYONODEME`](#adisyonodeme) | matches BLKODU * |
| `FISHRBLKODU` | [`ADISYONHAREKET`](#adisyonhareket) | matches BLKODU * |

## ADISYONCARIHR

Account movements of a restaurant bill

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `BLCRKODU` | bigint |  | Number of the linked record (`CARI.BLKODU`) |
| `BLFISKODU` | bigint |  | Number of the linked record (`ADISYONFIS.BLKODU`) |
| `TARIHI` | timestamp |  | Date |
| `DOVIZ_KULLAN` | smallint |  | Uses foreign currency? |
| `KPBDVZ` | smallint |  | Whether the document is in local or foreign currency |
| `DOVIZ_BIRIMI` | varchar | 4 | Currency |
| `KASA_ADI` | varchar | 20 | Cash account name |
| `BANKA_ADI` | varchar | 70 | Bank name |
| `KPB_ATUT` | double precision |  | Credit amount (local currency) |
| `DVZ_ATUT` | double precision |  | Credit amount (foreign currency) |
| `ISLEM_TURU` | smallint |  | Transaction type |
| `BLBNHSKODU` | bigint |  | Number of the linked record (`BANKA_HESAP.BLKODU`) |
| `POS_DETAY` | varchar | 25 | POS detail |
| `SUBE_KODU` | varchar | 30 | Branch code |
| `KAYIT_TARIHI` | timestamp |  | Creation time |
| `ENTEGRASYON` | varchar | 30 | Link to the module that created the movement |
| `PARAUSTUTUTAR` | double precision |  | Change amount |
| `PARAUSTUSIMGE` | varchar | 5 | Currency of the change |
| `PARAUSTUTUTAR_KPB` | double precision |  | Change amount (local currency) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLCRKODU` | [`CARI`](04-cari.md#cari) | matches BLKODU |
| `BLFISKODU` | [`ADISYONFIS`](#adisyonfis) | matches BLKODU |
| `BLBNHSKODU` | [`BANKA_HESAP`](10-kasa-banka.md#banka_hesap) | matches BLKODU |

## ADISYONSTOKDETAY

Details of restaurant items

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `BLSTKODU` | bigint |  | Number of the linked record (`STOK.BLKODU`) |
| `CINSI` | varchar | 250 | Kind |
| `FIYATI` | double precision |  | Price |
| `MIKTAR` | double precision |  | Quantity |
| `DEPARTMAN` | varchar | 20 | Department |
| `DEPO_ADI` | varchar | 30 | Warehouse name |
| `SUBE_KODU` | varchar | 30 | Branch code |
| `SIRALAMA` | smallint |  | Sort order |
| `URUN_BIRIMI` | varchar | 15 | Product unit |
| `GRUP_MIKTARI` | double precision |  | Group quantity |
| `OFFLINE_GUID` | varchar | 40 | Offline synchronisation ID |
| `BLSTKODU2` | bigint |  | Number of the linked record (`STOK.BLKODU`) |
| `OTOMATIK` | smallint |  | Automatic option |
| `DONUSUM` | smallint |  | Conversion |
| `DUSULECEKMIKTAR` | double precision |  | Quantity to deduct |
| `DUSULECEKBIRIM` | varchar | 15 | Unit to deduct |
| `EKLERKENSOR` | smallint |  | Option to ask when adding |
| `MENUBLSTKODU` | bigint |  | Number of the linked record (`STOK.BLKODU`) |
| `AYNIDEPOYUKULLAN` | smallint |  | Option to use the same warehouse |
| `MIKTARGIRISIPASIF` | smallint |  | Option to turn off quantity entry |
| `TABLETMENUDEGOSTERME` | smallint |  | Option to hide it on the tablet menu |
| `GRUPLAMA` | varchar | 50 | Grouping |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLSTKODU` | [`STOK`](01-stok-kart.md#stok) | matches BLKODU |
| `BLSTKODU2` | [`STOK`](01-stok-kart.md#stok) | matches BLKODU * |
| `MENUBLSTKODU` | [`STOK`](01-stok-kart.md#stok) | matches BLKODU * |

## ADISYONBUTON

Item buttons on the sales screen

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `BLSTKODU` | bigint |  | Number of the linked record (`STOK.BLKODU`) |
| `SOL` | integer |  | Left position |
| `UST` | integer |  | Upper |
| `BIRIMI` | varchar | 15 | Unit |
| `GENISLIK` | integer |  | Width |
| `YUKSEKLIK` | integer |  | Height |
| `SUBE_KODU` | varchar | 30 | Branch code |
| `GRUBU` | varchar | 35 | Main group |
| `OFFLINE_ID` | varchar | 32 | Offline synchronisation ID |
| `BLOKEZAMAN` | timestamp |  | Time it was locked |
| `ARA_GRUBU` | varchar | 35 | Middle group |
| `ALT_GRUBU` | varchar | 35 | Sub group |
| `OFFLINE_GUID` | varchar | 40 | Offline synchronisation ID |
| `BLGRUPKODU` | bigint |  | Number of the linked group record |
| `PDASIRA` | smallint |  | Order on the handheld terminal |
| `IKRAM` | smallint |  | Complimentary option |
| `BACKGROUND_COLOR` | integer |  | Background colour |
| `FONT_COLOR` | integer |  | Font colour |
| `FONT_SIZE` | smallint |  | Font size |
| `BIRIM_SORMA` | smallint |  | Option not to ask for the unit |
| `ISKONTO_YAPAMAZ` | smallint |  | No discount option |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLSTKODU` | [`STOK`](01-stok-kart.md#stok) | matches BLKODU |

## ADISYONHAREKETPRINT

Print queue of restaurant bill lines

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `BLFISKODU` | bigint |  | Number of the linked record (`ADISYONFIS.BLKODU`) |
| `URUNADI` | varchar | 250 | Product name |
| `FIYATI` | double precision |  | Price |
| `MIKTARI` | double precision |  | Quantity |
| `TOPLAM` | double precision |  | Total |
| `SIRALAMAKODU` | double precision |  | Sort value |
| `IPTAL` | smallint |  | Is cancelled? |
| `GRUP_ADI` | varchar | 35 | Group name |
| `BLKODU2` | bigint |  | Second record number |
| `PRINTTIP` | smallint |  | Print type |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLFISKODU` | [`ADISYONFIS`](#adisyonfis) | matches BLKODU |

## ADISYONMUTFAKPRINT

Kitchen printer definitions

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `BLFISKODU` | bigint |  | Number of the linked record (`ADISYONFIS.BLKODU`) |
| `TARIH` | timestamp |  | Date |
| `DURUM` | smallint |  | Status |
| `SUBE_KODU` | varchar | 30 | Branch code |
| `EKRAN_TANIMI` | varchar | 50 | Screen name |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLFISKODU` | [`ADISYONFIS`](#adisyonfis) | matches BLKODU |

## ADISYON_MUTFAK

Kitchen screen records

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `BLFISKODU` | bigint |  | Number of the linked record (`ADISYONFIS.BLKODU`) |
| `TARIH` | timestamp |  | Date |
| `MIKTAR` | double precision |  | Quantity |
| `SIRALAMA` | smallint |  | Sort order |
| `IPTAL` | smallint |  | Is cancelled? |
| `BLHRKODU` | bigint |  | Number of the linked transaction line |
| `OKMIKTAR` | double precision |  | Completed quantity |
| `IPTALMIKTAR` | double precision |  | Quantity cancelled |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLFISKODU` | [`ADISYONFIS`](#adisyonfis) | matches BLKODU |

## ADISYON_MUTFAK_MESAJ

Messages sent to the kitchen

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `BLFISKODU` | bigint |  | Number of the linked record (`ADISYONFIS.BLKODU`) |
| `TESLIMEDILDI` | smallint |  | Has it been delivered? |
| `ZAMAN` | timestamp |  | Time |
| `MUTFAKNO` | smallint |  | Kitchen number |
| `KIME` | varchar | 50 | Message recipient |
| `BLFISHRKODU` | bigint |  | Number of the linked record (`ADISYONHAREKET.BLKODU`) |
| `BLORJFISHRKODU` | bigint |  | Number of the linked record (`ADISYONHAREKET.BLKODU`) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLFISKODU` | [`ADISYONFIS`](#adisyonfis) | matches BLKODU |
| `BLFISHRKODU` | [`ADISYONHAREKET`](#adisyonhareket) | matches BLKODU * |
| `BLORJFISHRKODU` | [`ADISYONHAREKET`](#adisyonhareket) | matches BLKODU * |

## ADISYON_FISTIPI

Restaurant bill types

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `TANIMI` | varchar | 50 | Definition |
| `BLCRKODU` | bigint |  | Number of the linked record (`CARI.BLKODU`) |
| `RENK` | integer |  | Colour |
| `FONT_RENK` | integer |  | Font colour |
| `INDIRIM` | double precision |  | Discount |
| `DOVIZ_BIRIMI` | varchar | 4 | Currency |
| `SERVIS_BEDELI` | double precision |  | Service charge |
| `SERVIS_BEDELI_TANIMI` | varchar | 250 | Service charge definition |
| `MASATIPI` | smallint |  | Table type |
| `TUTAR_YUZDE` | smallint |  | Amount percentage |
| `SUBE_KODU` | varchar | 30 | Branch code |
| `SERVIS_BEDELI_KULLAN` | smallint |  | Option to use a service charge |
| `KISIBASI_GENEL` | smallint |  | Whether it is per person or general |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLCRKODU` | [`CARI`](04-cari.md#cari) | matches BLKODU |

## ADISYON_BOLUM_ESLESME

Section matching

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `TIP` | varchar | 5 | Type |
| `SUBE_KODU` | varchar | 30 | Branch code |
| `BLKODU_MASTER` | bigint |  | Number of the main record |
| `BLKODU_BOLUM` | bigint |  | Number of the matched section |

## ADISYON_DISKO_FIYAT

Special prices by time or day

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `TANIMI` | varchar | 100 | Definition |
| `FATURA_ACIKLAMA` | varchar | 100 | Invoice description |
| `UCRET` | double precision |  | Fee |
| `SUBE_KODU` | varchar | 30 | Branch code |
| `SIRALAMA` | varchar | 10 | Sort order |
| `MUH_KODU_GENEL` | varchar | 30 | Ledger account code |
| `DOVIZ_BIRIMI` | varchar | 6 | Currency |
| `EKBILGI1` | varchar | 100 | Extra information 1 |
| `EKBILGI2` | varchar | 100 | Extra information 2 |
| `EKBILGI3` | varchar | 100 | Extra information 3 |
| `EKBILGI4` | varchar | 100 | Extra information 4 |
| `EKBILGI5` | varchar | 100 | Extra information 5 |
| `FIYAT_TIPI` | smallint |  | Price type |
| `GRUP_KODU` | varchar | 10 | Group code |
| `GECERLILIK_GUN` | smallint |  | Validity day |
| `GECERLILIK_SAAT` | timestamp |  | Validity time |
| `GRUP_1` | varchar | 20 | Group 1 |
| `GRUP_2` | varchar | 20 | Group 2 |
| `GRUP_3` | varchar | 20 | Group 3 |
| `GRUP_4` | varchar | 20 | Group 4 |
| `GRUP_5` | varchar | 20 | Group 5 |
| `GRUP_6` | varchar | 20 | Group 6 |
| `GRUP_7` | varchar | 20 | Group 7 |
| `GRUP_8` | varchar | 20 | Group 8 |
| `GRUP_9` | varchar | 20 | Group 9 |
| `GRUP_10` | varchar | 20 | Group 10 |
| `BLSTKODU` | bigint |  | Number of the linked record (`STOK.BLKODU`) * |
| `GIRISTEFISYAZ` | smallint |  | Option to print a slip on entry |
| `KISIBASIFISYAZ` | smallint |  | Option to print a slip per person |
| `VARSAYILANKISISAYISI` | smallint |  | Default number of people |
| `KREDILIKARTOLUSTUR` | smallint |  | Option to create a balance card |
| `KREDILIMITI` | double precision |  | Credit limit |
| `KARTNOBASAMAKSAYISI` | smallint |  | Number of digits in the card number |
| `PESINTUTAR_KDV` | double precision |  | VAT of the prepaid amount |
| `KAPIKREDI1` | integer |  | Credit for gate 1 |
| `KAPIKREDI2` | integer |  | Credit for gate 2 |
| `KAPIKREDI3` | integer |  | Credit for gate 3 |
| `KAPIKREDI4` | integer |  | Credit for gate 4 |
| `KAPIKREDI5` | integer |  | Credit for gate 5 |
| `GRUPLAR` | blob |  | Groups |
| `YEMEKKREDI` | integer |  | Meal credit |
| `PESINTUTAR_OZELKOD` | varchar | 30 | Special code of the prepaid amount |
| `PESINTUTAR_ACIKLAMA` | varchar | 100 | Description of the prepaid amount |
| `PESINTUTAR_MUHKODU` | varchar | 30 | Ledger code of the prepaid amount |
| `KAPIID1` | varchar | 100 | Identifier of gate 1 |
| `KAPIID2` | varchar | 100 | Identifier of gate 2 |
| `KAPIID3` | varchar | 100 | Identifier of gate 3 |
| `KAPIID4` | varchar | 100 | Identifier of gate 4 |
| `KAPIID5` | varchar | 100 | Identifier of gate 5 |
| `YEMEKKREDISTOKKODU` | varchar | 200 | Stock code of the meal credit |
| `ALTGRUP_KODU` | varchar | 10 | Subgroup code |
| `MALISORUMLUCARIKODU` | varchar | 30 | Account code of the financially responsible party |
| `MALISORUMLUUCRET` | double precision |  | Fee of the financially responsible party |
| `MALISORUMLUPARABIRIMI` | varchar | 6 | Currency of the financially responsible party fee |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLSTKODU` | [`STOK`](01-stok-kart.md#stok) | matches BLKODU |

## ADISYON_REZERVASYON

Table reservations

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `ADI` | varchar | 50 | Name |
| `SOYADI` | varchar | 50 | Last name |
| `TICARI_UNVANI` | varchar | 250 | Company name |
| `TEL_1` | varchar | 20 | Phone 1 |
| `TEL_2` | varchar | 20 | Phone 2 |
| `CEP_TEL` | varchar | 20 | Mobile phone |
| `ACIKLAMA` | varchar | 100 | Description |
| `KAYDEDEN` | varchar | 20 | User who created the record |
| `DEGISTIREN` | varchar | 20 | User who last changed the record |
| `DEGISTIRME_TARIHI` | timestamp |  | Last change time |
| `DURUMU` | varchar | 19 | Status |
| `BLCRKODU` | bigint |  | Number of the linked record (`CARI.BLKODU`) |
| `SUBE_KODU` | varchar | 30 | Branch code |
| `RZVTANIMI` | varchar | 50 | Reservation description |
| `RZVKAYITTARIHI` | timestamp |  | Time the reservation was recorded |
| `RZVTARIHI` | timestamp |  | Reservation date |
| `RZVSURESI` | integer |  | Reservation duration |
| `BLOKESURE` | integer |  | Blocking duration |
| `KACKISI` | integer |  | Number of people |
| `BARKULUPGIRISTIPI` | varchar | 30 | Bar or club entry type |
| `TAHMINIHASILAT` | double precision |  | Estimated takings |
| `ALARM_TARIH` | timestamp |  | Alarm time |
| `SMS_TARIH` | timestamp |  | SMS time |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLCRKODU` | [`CARI`](04-cari.md#cari) | matches BLKODU |

## ADISYON_REZERVASYON_MASA

Tables of a reservation

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `BLRZVKODU` | bigint |  | Number of the linked record (`ADISYON_REZERVASYON.BLKODU`) |
| `MASAADI` | varchar | 20 | Table name (restaurant) |
| `KACKISI` | integer |  | Number of people |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLRZVKODU` | [`ADISYON_REZERVASYON`](#adisyon_rezervasyon) | matches BLKODU |

## MASA

Tables in the restaurant

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `MASAADI` | varchar | 20 | Table name (restaurant) |
| `ACIKLAMA` | varchar | 100 | Description |
| `DURUMU` | integer |  | Status |
| `SOL` | integer |  | Left position |
| `UST` | integer |  | Upper |
| `BLRZVKODU` | bigint |  | Number of the linked record (`ADISYON_REZERVASYON.BLKODU`) |
| `SUBE_KODU` | varchar | 30 | Branch code |
| `OFFLINE_ID` | varchar | 32 | Offline synchronisation ID |
| `MASAGRUBU` | varchar | 20 | Table group |
| `KACKISILIK` | integer |  | Seating capacity |
| `VARSAYILANTARIFE` | varchar | 30 | Default tariff |
| `GIZLI` | smallint |  | Hidden option |
| `GARSONCAGRIDURUM` | integer |  | Waiter call status |
| `GARSONCAGRIID` | varchar | 50 | Waiter call identifier |
| `VIP` | smallint |  | VIP option |
| `MASAACILIS` | timestamp |  | Time the table was opened |
| `KUVERBLSTKODU` | bigint |  | Number of the linked record (`STOK.BLKODU`) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLRZVKODU` | [`ADISYON_REZERVASYON`](#adisyon_rezervasyon) | matches BLKODU |
| `KUVERBLSTKODU` | [`STOK`](01-stok-kart.md#stok) | matches BLKODU * |

## MASA_SURE_TARIFE

Time-based table tariffs

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `TANIMI` | varchar | 30 | Definition |
| `ACIKLAMA` | varchar | 100 | Description |
| `SUBE_KODU` | varchar | 30 | Branch code |
| `OFFLINE_ID` | varchar | 32 | Offline synchronisation ID |
| `BLSTKODU` | bigint |  | Number of the linked record (`STOK.BLKODU`) |
| `GUN` | smallint |  | Day |
| `BASLAMA` | timestamp |  | Start |
| `BITIS` | timestamp |  | End |
| `BIRIM_1` | integer |  | Unit 1 |
| `BIRIM_2` | integer |  | Second unit |
| `BIRIM_3` | integer |  | Unit 3 |
| `BIRIM_4` | integer |  | Unit 4 |
| `BIRIM_5` | integer |  | Unit 5 |
| `BIRIM_6` | integer |  | Unit 6 |
| `SURE01` | integer |  | Duration of slot 1 |
| `SURE02` | integer |  | Duration of slot 2 |
| `SURE03` | integer |  | Duration of slot 3 |
| `SURE04` | integer |  | Duration of slot 4 |
| `SURE05` | integer |  | Duration of slot 5 |
| `SURE06` | integer |  | Duration of slot 6 |
| `SURE07` | integer |  | Duration of slot 7 |
| `SURE08` | integer |  | Duration of slot 8 |
| `SURE09` | integer |  | Duration of slot 9 |
| `SURE10` | integer |  | Duration of slot 10 |
| `SURE11` | integer |  | Duration of slot 11 |
| `SURE12` | integer |  | Duration of slot 12 |
| `SURE13` | integer |  | Duration of slot 13 |
| `SURE14` | integer |  | Duration of slot 14 |
| `SURE15` | integer |  | Duration of slot 15 |
| `SURE16` | integer |  | Duration of slot 16 |
| `SURE17` | integer |  | Duration of slot 17 |
| `SURE18` | integer |  | Duration of slot 18 |
| `SURE19` | integer |  | Duration of slot 19 |
| `SURE20` | integer |  | Duration of slot 20 |
| `SURE21` | integer |  | Duration of slot 21 |
| `SURE22` | integer |  | Duration of slot 22 |
| `SURE23` | integer |  | Duration of slot 23 |
| `SURE24` | integer |  | Duration of slot 24 |
| `UCRET01` | double precision |  | Charge of slot 1 |
| `UCRET02` | double precision |  | Charge of slot 2 |
| `UCRET03` | double precision |  | Charge of slot 3 |
| `UCRET04` | double precision |  | Charge of slot 4 |
| `UCRET05` | double precision |  | Charge of slot 5 |
| `UCRET06` | double precision |  | Charge of slot 6 |
| `UCRET07` | double precision |  | Charge of slot 7 |
| `UCRET08` | double precision |  | Charge of slot 8 |
| `UCRET09` | double precision |  | Charge of slot 9 |
| `UCRET10` | double precision |  | Charge of slot 10 |
| `UCRET11` | double precision |  | Charge of slot 11 |
| `UCRET12` | double precision |  | Charge of slot 12 |
| `UCRET13` | double precision |  | Charge of slot 13 |
| `UCRET14` | double precision |  | Charge of slot 14 |
| `UCRET15` | double precision |  | Charge of slot 15 |
| `UCRET16` | double precision |  | Charge of slot 16 |
| `UCRET17` | double precision |  | Charge of slot 17 |
| `UCRET18` | double precision |  | Charge of slot 18 |
| `UCRET19` | double precision |  | Charge of slot 19 |
| `UCRET20` | double precision |  | Charge of slot 20 |
| `UCRET21` | double precision |  | Charge of slot 21 |
| `UCRET22` | double precision |  | Charge of slot 22 |
| `UCRET23` | double precision |  | Charge of slot 23 |
| `UCRET24` | double precision |  | Charge of slot 24 |
| `SONRAKIHERSAAT` | double precision |  | Charge for each further hour |
| `SONRAKIDILIM` | smallint |  | Next time slot |
| `BLMASTERKODU` | bigint |  | Number of the main tariff |
| `TARIFETIPI` | smallint |  | Tariff type |
| `ACILISUCRETI` | double precision |  | Opening charge |
| `ARTISUCRETI` | double precision |  | Increment charge |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLSTKODU` | [`STOK`](01-stok-kart.md#stok) | matches BLKODU |

## HHOURS_TANIM

Happy hour definitions

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `TANIMI` | varchar | 100 | Definition |
| `HESAP` | varchar | 4 | Account |
| `TURU` | smallint |  | Type |
| `DURUMU` | smallint |  | Status |
| `BSL_TARIHI` | timestamp |  | Start date |
| `BTS_TARIHI` | timestamp |  | End date |
| `GECERLI_SUBELER` | blob |  | Branches it applies to |
| `SIRA` | integer |  | Order |
| `ACIKLAMA` | varchar | 200 | Description |
| `CARI_GRUBU` | varchar | 35 | Account main group |
| `CARI_ARA_GRUBU` | varchar | 35 | Account middle group |
| `CARI_ALT_GRUBU` | varchar | 35 | Account sub group |
| `CARI_OZEL_KODU1` | varchar | 20 | Account special code 1 |
| `ZAMAN_TURU` | smallint |  | Time type |
| `GUN_PTS` | smallint |  | Valid on Monday? |
| `GUN_SAL` | smallint |  | Valid on Tuesday? |
| `GUN_CAR` | smallint |  | Valid on Wednesday? |
| `GUN_PER` | smallint |  | Valid on Thursday? |
| `GUN_CUM` | smallint |  | Valid on Friday? |
| `GUN_CTS` | smallint |  | Valid on Saturday? |
| `GUN_PAZ` | smallint |  | Valid on Sunday? |
| `SAAT_PTS_1` | timestamp |  | Monday time 1 |
| `SAAT_PTS_2` | timestamp |  | Monday time 2 |
| `SAAT_SAL_1` | timestamp |  | Tuesday time 1 |
| `SAAT_SAL_2` | timestamp |  | Tuesday time 2 |
| `SAAT_CAR_1` | timestamp |  | Wednesday time 1 |
| `SAAT_CAR_2` | timestamp |  | Wednesday time 2 |
| `SAAT_PER_1` | timestamp |  | Thursday time 1 |
| `SAAT_PER_2` | timestamp |  | Thursday time 2 |
| `SAAT_CUM_1` | timestamp |  | Friday time 1 |
| `SAAT_CUM_2` | timestamp |  | Friday time 2 |
| `SAAT_CTS_1` | timestamp |  | Saturday time 1 |
| `SAAT_CTS_2` | timestamp |  | Saturday time 2 |
| `SAAT_PAZ_1` | timestamp |  | Sunday time 1 |
| `SAAT_PAZ_2` | timestamp |  | Sunday time 2 |
| `OFFLINE_GUID` | varchar | 40 | Offline synchronisation ID |
| `GECERLI_MASA_GRUPLAR` | blob |  | Table groups it applies to |
| `GECERLI_MASALAR` | blob |  | Tables it applies to |
| `CARI_BLKODU` | bigint |  | Number of the linked record (`CARI.BLKODU`) |
| `HHOURS_BIRLESTIR` | smallint |  | Option to combine happy hours |
| `CRON_FORMUL` | varchar | 100 | Schedule formula (cron) |
| `FISKOSUL_ANDOR` | smallint |  | And/or link between slip conditions |
| `KAMPKOSUL_ANDOR` | smallint |  | And/or link between campaign conditions |
| `KAMPKOSUL_TEKRARLI` | smallint |  | Option to repeat the campaign condition |
| `KAMPKOSUL_MAXTEKRAR` | integer |  | Maximum repeats of the campaign condition |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CARI_BLKODU` | [`CARI`](04-cari.md#cari) | matches BLKODU * |

## HHOURS_INDIRIM

Happy hour discounts

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `BLMASKODU` | bigint |  | Number of the parent record |
| `TURU` | smallint |  | Type |
| `INDIRIM_TIPI` | smallint |  | Discount type |
| `DEGER1` | double precision |  | Value 1 |
| `OFFLINE_GUID` | varchar | 40 | Offline synchronisation ID |
| `K_SUBE_KODU` | varchar | 30 | Branch code in the condition |
| `K_ADISYON_GRUBU` | varchar | 35 | Check group in the condition |
| `K_ADISYON_GRUBU_ARA` | varchar | 35 | Check middle group in the condition |
| `K_ADISYON_GRUBU_ALT` | varchar | 35 | Check subgroup in the condition |
| `K_BLSTKODU` | bigint |  | Number of the linked record (`STOK.BLKODU`) |
| `K_BIRIMI` | varchar | 15 | Unit in the condition |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `K_BLSTKODU` | [`STOK`](01-stok-kart.md#stok) | matches BLKODU * |

## HHOURS_FISKOSUL

Bill conditions of a happy hour

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `BLMASKODU` | bigint |  | Number of the parent record |
| `SART_TURU` | smallint |  | Condition type |
| `DEGER1` | double precision |  | Value 1 |
| `DEGER2` | double precision |  | Value 2 |
| `OFFLINE_GUID` | varchar | 40 | Offline synchronisation ID |
| `K_SUBE_KODU` | varchar | 30 | Branch code in the condition |
| `K_ADISYON_GRUBU` | varchar | 35 | Check group in the condition |
| `K_ADISYON_GRUBU_ARA` | varchar | 35 | Check middle group in the condition |
| `K_ADISYON_GRUBU_ALT` | varchar | 35 | Check subgroup in the condition |
| `K_BLSTKODU` | bigint |  | Number of the linked record (`STOK.BLKODU`) |
| `K_BIRIMI` | varchar | 15 | Unit in the condition |
| `ZAMAN_ARALIK` | smallint |  | Time interval |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `K_BLSTKODU` | [`STOK`](01-stok-kart.md#stok) | matches BLKODU * |

## HHOURS_KAMPKOSUL

Campaign conditions of a happy hour

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `BLMASKODU` | bigint |  | Number of the parent record |
| `SART_TURU` | smallint |  | Condition type |
| `DEGER1` | double precision |  | Value 1 |
| `OFFLINE_GUID` | varchar | 40 | Offline synchronisation ID |
| `K_SUBE_KODU` | varchar | 30 | Branch code in the condition |
| `K_ADISYON_GRUBU` | varchar | 35 | Check group in the condition |
| `K_ADISYON_GRUBU_ARA` | varchar | 35 | Check middle group in the condition |
| `K_ADISYON_GRUBU_ALT` | varchar | 35 | Check subgroup in the condition |
| `K_BLSTKODU` | bigint |  | Number of the linked record (`STOK.BLKODU`) |
| `K_BIRIMI` | varchar | 15 | Unit in the condition |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `K_BLSTKODU` | [`STOK`](01-stok-kart.md#stok) | matches BLKODU * |

## HHOURS_HAREKET

Happy hour movements

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `ISLEMTURU` | smallint |  | Transaction type |
| `BLFISKODU` | bigint |  | Number of the linked record (`ADISYONFIS.BLKODU`) |
| `INDIRIM_TUTARI` | double precision |  | Discount amount |
| `INDIRIM_TUTARI_DVZ` | double precision |  | Discount amount (foreign currency) |
| `YENI_FIYATI` | double precision |  | New price |
| `OFFLINE_GUID` | varchar | 40 | Offline synchronisation ID |
| `BLHRKODU` | bigint |  | Number of the linked transaction line |
| `BLHHKODU` | bigint |  | Number of the linked record (`HHOURS_TANIM.BLKODU`) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLFISKODU` | [`ADISYONFIS`](#adisyonfis) | matches BLKODU |
| `BLHHKODU` | [`HHOURS_TANIM`](#hhours_tanim) | matches BLKODU * |

## EADISYONHR

E-bill movements

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `BLFISKODU` | bigint |  | Number of the linked record (`ADISYONFIS.BLKODU`) |
| `BLCRKODU` | bigint |  | Number of the linked record (`CARI.BLKODU`) |
| `BLFTKODU` | bigint |  | Number of the linked record (`FATURA.BLKODU`) |
| `ADI` | varchar | 50 | Name |
| `SOYADI` | varchar | 50 | Last name |
| `TICARI_UNVANI` | varchar | 250 | Company name |
| `VERGI_DAIRESI` | varchar | 250 | Tax office |
| `VERGI_NO` | varchar | 20 | Tax number |
| `TELEFON` | varchar | 20 | Phone |
| `OKC_SERI_NO` | varchar | 30 | Cash register serial number |
| `EADISYON_KULLAN` | smallint |  | Option to use e-Adisyon |
| `EADISYON_DURUMU` | smallint |  | e-Adisyon status |
| `EADISYON_GUID` | varchar | 60 | e-Adisyon identifier |
| `EADISYON_ADISYONNO` | varchar | 30 | e-Adisyon number |
| `EADISYON_ADISYONNO_GIB` | varchar | 30 | Revenue administration number of the e-Adisyon |
| `EADISYON_GOND_TARIHI` | timestamp |  | Time the e-Adisyon was sent |
| `EADISYON_ACIKLAMA` | varchar | 250 | e-Adisyon note |
| `EADISYON_ENTEGRATOR` | smallint |  | e-Adisyon integrator |
| `EADISYON_BLSAYACKODU` | bigint |  | Number of the linked record (`FATURAFISSAYAC.BLKODU`) |
| `EADISYON_OTO_GONDERIMI` | smallint |  | Option to send the e-Adisyon automatically |
| `EADISYON_OTO_GONDERIM_HATA` | varchar | 500 | Automatic sending error of the e-Adisyon |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLFISKODU` | [`ADISYONFIS`](#adisyonfis) | matches BLKODU |
| `BLCRKODU` | [`CARI`](04-cari.md#cari) | matches BLKODU |
| `BLFTKODU` | [`FATURA`](06-fatura.md#fatura) | matches BLKODU |
| `EADISYON_BLSAYACKODU` | [`FATURAFISSAYAC`](06-fatura.md#faturafissayac) | matches BLKODU * |

## KURYEHAKEDIS

Courier earnings

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `ACIKLAMA` | varchar | 250 | Description |
| `SUBE_KODU` | varchar | 30 | Branch code |
| `OFFLINE_ID` | varchar | 32 | Offline synchronisation ID |
| `BLGRKODU` | bigint |  | Number of the linked group record |
| `SAATUCRET1` | double precision |  | Hourly fee 1 |
| `PADET1` | integer |  | Number of deliveries in tier 1 |
| `PUCRET1` | double precision |  | Fee per delivery in tier 1 |
| `PADET2` | integer |  | Number of deliveries in tier 2 |
| `PUCRET2` | double precision |  | Fee per delivery in tier 2 |
| `PADET3` | integer |  | Number of deliveries in tier 3 |
| `PUCRET3` | double precision |  | Fee per delivery in tier 3 |
| `PADET4` | integer |  | Number of deliveries in tier 4 |
| `PUCRET4` | double precision |  | Fee per delivery in tier 4 |
| `PADET5` | integer |  | Number of deliveries in tier 5 |
| `PUCRET5` | double precision |  | Fee per delivery in tier 5 |
| `PADET6` | integer |  | Number of deliveries in tier 6 |
| `PUCRET6` | double precision |  | Fee per delivery in tier 6 |
| `PADET7` | integer |  | Number of deliveries in tier 7 |
| `PUCRET7` | double precision |  | Fee per delivery in tier 7 |
| `PADET8` | integer |  | Number of deliveries in tier 8 |
| `PUCRET8` | double precision |  | Fee per delivery in tier 8 |
| `PADET9` | integer |  | Number of deliveries in tier 9 |
| `PUCRET9` | double precision |  | Fee per delivery in tier 9 |
| `PADET10` | integer |  | Number of deliveries in tier 10 |
| `PUCRET10` | double precision |  | Fee per delivery in tier 10 |
| `PSONRAKIUCRET` | double precision |  | Fee for further deliveries |

## KURYEPARATESLIM

Cash handed over by couriers

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `TARIHI` | timestamp |  | Date |
| `TUTAR` | double precision |  | Amount |
| `ACIKLAMA` | varchar | 150 | Description |
| `BLGRKODU` | bigint |  | Number of the linked group record |

## YSURUN

Food delivery site items

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `TIPI` | smallint |  | Type |
| `ADI` | varchar | 250 | Name |
| `ACIKLAMA` | varchar | 500 | Description |
| `SIRA` | integer |  | Order |
| `GUNLER` | varchar | 50 | Days |
| `FIYATI` | double precision |  | Price |
| `REMOTEID` | varchar | 50 | Identifier in the remote system |
| `BASSAAT` | varchar | 5 | Start time |
| `BITSAAT` | varchar | 5 | End time |
| `MINMIKTAR` | double precision |  | Minimum quantity |
| `MAXMIKTAR` | double precision |  | Maximum quantity |
| `PRODUCTACTIVE` | varchar | 1 | Whether the product is active |
| `PRODUCTVARIANT` | varchar | 1 | Whether the product has variants |
| `MENUTIPI` | smallint |  | Menu type |
| `YSGUID` | varchar | 40 | Yemeksepeti identifier |
| `YSREFERENCEGUID` | varchar | 50 | Yemeksepeti reference identifier |
| `YSREFERENCEGUID2` | varchar | 50 | Second Yemeksepeti reference identifier |

## YSURUNDETAY

Food delivery site item details

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `BLMASKODU` | bigint |  | Number of the parent record |
| `SIRA` | integer |  | Order |
| `FIYATI` | double precision |  | Price |
| `REFERANSTIPI` | smallint |  | Reference type |
| `REFERANSBLKODU` | bigint |  | Number of the referenced record; its type is in the `REFERANSTIPI` field |
| `REFERANSADI` | varchar | 250 | Reference name |
| `YSGUID` | varchar | 40 | Yemeksepeti identifier |
| `YSREFERENCEGUID` | varchar | 50 | Yemeksepeti reference identifier |
| `YSREFERENCEGUID2` | varchar | 50 | Second Yemeksepeti reference identifier |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLMASKODU` | [`YSURUN`](#ysurun) | matches BLKODU * |

## YSURUNESLESME

Food delivery site item matching

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `MENU` | smallint |  | Is a menu? |
| `BLSTKODU` | bigint |  | Number of the linked record (`STOK.BLKODU`) |
| `STOK_BIRIMI2` | varchar | 15 | Item second unit |
| `BIRIM_ISLEM` | smallint |  | Unit transaction |
| `BIRIM_KATSAYI` | double precision |  | Unit factor |
| `REMOTEID` | varchar | 50 | Identifier in the remote system |
| `YSGUID` | varchar | 40 | Yemeksepeti identifier |
| `YSGUID2` | varchar | 40 | Second Yemeksepeti identifier |
| `YSGUID3` | varchar | 40 | Third Yemeksepeti identifier |
| `URUN_ERPTIPI` | smallint |  | Product type in the program |
| `DETAY_BLKODU` | bigint |  | Number of the linked record (`YSURUNDETAY.BLKODU`) |
| `DETAY_ACKBLKODU` | bigint |  | Record number of the detail note |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLSTKODU` | [`STOK`](01-stok-kart.md#stok) | matches BLKODU |
| `DETAY_BLKODU` | [`YSURUNDETAY`](#ysurundetay) | matches BLKODU * |

## TSMLOG

Cash register (TSM) transaction log

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `KAYIT_TARIHI` | timestamp |  | Creation time |
| `BLFISKODU` | bigint |  | Number of the linked record (`ADISYONFIS.BLKODU`) |
| `MASAADI` | varchar | 20 | Table name (restaurant) |
| `SICILNO` | varchar | 50 | Cash register registration number |
| `LOGTIPI` | smallint |  | Log type |
| `ODEMENO` | bigint |  | Payment number |
| `ODEMETUTAR` | double precision |  | Payment amount |
| `ACIKLAMA` | varchar | 250 | Description |
| `OKUNDU` | smallint |  | Whether it was read |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLFISKODU` | [`ADISYONFIS`](#adisyonfis) | matches BLKODU * |
