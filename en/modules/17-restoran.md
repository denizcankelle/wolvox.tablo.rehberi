# Restaurant

[← Home](../README.md) · [Türkçe](../../moduller/17-restoran.md) · 29 tables

| Table | Description |
|---|---|
| [`ADISYONFIS`](#adisyonfis) | Restaurant bills * |
| [`ADISYONHAREKET`](#adisyonhareket) | Item lines of a restaurant bill * |
| [`ADISYONODEME`](#adisyonodeme) | Restaurant bill payments * |
| [`ADISYONODEMEHR`](#adisyonodemehr) | Lines of a restaurant bill payment * |
| [`ADISYONCARIHR`](#adisyoncarihr) | Account movements of a restaurant bill * |
| [`ADISYONSTOKDETAY`](#adisyonstokdetay) | Details of restaurant items * |
| [`ADISYONBUTON`](#adisyonbuton) | Item buttons on the sales screen * |
| [`ADISYONHAREKETPRINT`](#adisyonhareketprint) | Print queue of restaurant bill lines * |
| [`ADISYONMUTFAKPRINT`](#adisyonmutfakprint) | Kitchen printer definitions * |
| [`ADISYON_MUTFAK`](#adisyon_mutfak) | Kitchen screen records * |
| [`ADISYON_MUTFAK_MESAJ`](#adisyon_mutfak_mesaj) | Messages sent to the kitchen * |
| [`ADISYON_FISTIPI`](#adisyon_fistipi) | Restaurant bill types * |
| [`ADISYON_BOLUM_ESLESME`](#adisyon_bolum_eslesme) | Section matching * |
| [`ADISYON_DISKO_FIYAT`](#adisyon_disko_fiyat) | Special prices by time or day * |
| [`ADISYON_REZERVASYON`](#adisyon_rezervasyon) | Table reservations * |
| [`ADISYON_REZERVASYON_MASA`](#adisyon_rezervasyon_masa) | Tables of a reservation * |
| [`MASA`](#masa) | Tables in the restaurant * |
| [`MASA_SURE_TARIFE`](#masa_sure_tarife) | Time-based table tariffs * |
| [`HHOURS_TANIM`](#hhours_tanim) | Happy hour definitions * |
| [`HHOURS_INDIRIM`](#hhours_indirim) | Happy hour discounts * |
| [`HHOURS_FISKOSUL`](#hhours_fiskosul) | Bill conditions of a happy hour * |
| [`HHOURS_KAMPKOSUL`](#hhours_kampkosul) | Campaign conditions of a happy hour * |
| [`HHOURS_HAREKET`](#hhours_hareket) | Happy hour movements * |
| [`EADISYONHR`](#eadisyonhr) | E-bill movements * |
| [`KURYEHAKEDIS`](#kuryehakedis) | Courier earnings * |
| [`KURYEPARATESLIM`](#kuryeparateslim) | Cash handed over by couriers * |
| [`YSURUN`](#ysurun) | Food delivery site items * |
| [`YSURUNDETAY`](#ysurundetay) | Food delivery site item details * |
| [`YSURUNESLESME`](#ysuruneslesme) | Food delivery site item matching * |

## ADISYONFIS

Restaurant bills *

> This table was seen in only one source; check its name and fields in your installation.

> The field list is not complete; only fields with a clear meaning are listed.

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

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLCRKODU` | [`CARI`](04-cari.md#cari) | matches BLKODU |
| `BLFTKODU` | [`FATURA`](06-fatura.md#fatura) | matches BLKODU |
| `BLRZVKODU` | [`ADISYON_REZERVASYON`](#adisyon_rezervasyon) | matches BLKODU |

## ADISYONHAREKET

Item lines of a restaurant bill *

> This table was seen in only one source; check its name and fields in your installation.

> The field list is not complete; only fields with a clear meaning are listed.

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

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLFISKODU` | [`ADISYONFIS`](#adisyonfis) | matches BLKODU |
| `BLSTKODU` | [`STOK`](01-stok-kart.md#stok) | matches BLKODU |

## ADISYONODEME

Restaurant bill payments *

> This table was seen in only one source; check its name and fields in your installation.

> The field list is not complete; only fields with a clear meaning are listed.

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

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLFISKODU` | [`ADISYONFIS`](#adisyonfis) | matches BLKODU |
| `BLBNHSKODU` | [`BANKA_HESAP`](10-kasa-banka.md#banka_hesap) | matches BLKODU |

## ADISYONODEMEHR

Lines of a restaurant bill payment *

> This table was seen in only one source; check its name and fields in your installation.

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `BLFISKODU` | bigint |  | Number of the linked record (`ADISYONFIS.BLKODU`) |
| `MIKTAR` | double precision |  | Quantity |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLFISKODU` | [`ADISYONFIS`](#adisyonfis) | matches BLKODU |

## ADISYONCARIHR

Account movements of a restaurant bill *

> This table was seen in only one source; check its name and fields in your installation.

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

Details of restaurant items *

> This table was seen in only one source; check its name and fields in your installation.

> The field list is not complete; only fields with a clear meaning are listed.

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

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLSTKODU` | [`STOK`](01-stok-kart.md#stok) | matches BLKODU |

## ADISYONBUTON

Item buttons on the sales screen *

> This table was seen in only one source; check its name and fields in your installation.

> The field list is not complete; only fields with a clear meaning are listed.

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

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLSTKODU` | [`STOK`](01-stok-kart.md#stok) | matches BLKODU |

## ADISYONHAREKETPRINT

Print queue of restaurant bill lines *

> This table was seen in only one source; check its name and fields in your installation.

> The field list is not complete; only fields with a clear meaning are listed.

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

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLFISKODU` | [`ADISYONFIS`](#adisyonfis) | matches BLKODU |

## ADISYONMUTFAKPRINT

Kitchen printer definitions *

> This table was seen in only one source; check its name and fields in your installation.

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `BLFISKODU` | bigint |  | Number of the linked record (`ADISYONFIS.BLKODU`) |
| `TARIH` | timestamp |  | Date |
| `DURUM` | smallint |  | Status |
| `SUBE_KODU` | varchar | 30 | Branch code |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLFISKODU` | [`ADISYONFIS`](#adisyonfis) | matches BLKODU |

## ADISYON_MUTFAK

Kitchen screen records *

> This table was seen in only one source; check its name and fields in your installation.

> The field list is not complete; only fields with a clear meaning are listed.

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

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLFISKODU` | [`ADISYONFIS`](#adisyonfis) | matches BLKODU |

## ADISYON_MUTFAK_MESAJ

Messages sent to the kitchen *

> This table was seen in only one source; check its name and fields in your installation.

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `BLFISKODU` | bigint |  | Number of the linked record (`ADISYONFIS.BLKODU`) |
| `TESLIMEDILDI` | smallint |  | Has it been delivered? |
| `ZAMAN` | timestamp |  | Time |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLFISKODU` | [`ADISYONFIS`](#adisyonfis) | matches BLKODU |

## ADISYON_FISTIPI

Restaurant bill types *

> This table was seen in only one source; check its name and fields in your installation.

> The field list is not complete; only fields with a clear meaning are listed.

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

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLCRKODU` | [`CARI`](04-cari.md#cari) | matches BLKODU |

## ADISYON_BOLUM_ESLESME

Section matching *

> This table was seen in only one source; check its name and fields in your installation.

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `TIP` | varchar | 5 | Type |
| `SUBE_KODU` | varchar | 30 | Branch code |

## ADISYON_DISKO_FIYAT

Special prices by time or day *

> This table was seen in only one source; check its name and fields in your installation.

> The field list is not complete; only fields with a clear meaning are listed.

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
| `BLSTKODU` | bigint |  | Number of the linked record (`STOK.BLKODU`) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLSTKODU` | [`STOK`](01-stok-kart.md#stok) | matches BLKODU |

## ADISYON_REZERVASYON

Table reservations *

> This table was seen in only one source; check its name and fields in your installation.

> The field list is not complete; only fields with a clear meaning are listed.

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

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLCRKODU` | [`CARI`](04-cari.md#cari) | matches BLKODU |

## ADISYON_REZERVASYON_MASA

Tables of a reservation *

> This table was seen in only one source; check its name and fields in your installation.

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `BLRZVKODU` | bigint |  | Number of the linked record (`ADISYON_REZERVASYON.BLKODU`) |
| `MASAADI` | varchar | 20 | Table name (restaurant) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLRZVKODU` | [`ADISYON_REZERVASYON`](#adisyon_rezervasyon) | matches BLKODU |

## MASA

Tables in the restaurant *

> This table was seen in only one source; check its name and fields in your installation.

> The field list is not complete; only fields with a clear meaning are listed.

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

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLRZVKODU` | [`ADISYON_REZERVASYON`](#adisyon_rezervasyon) | matches BLKODU |

## MASA_SURE_TARIFE

Time-based table tariffs *

> This table was seen in only one source; check its name and fields in your installation.

> The field list is not complete; only fields with a clear meaning are listed.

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

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLSTKODU` | [`STOK`](01-stok-kart.md#stok) | matches BLKODU |

## HHOURS_TANIM

Happy hour definitions *

> This table was seen in only one source; check its name and fields in your installation.

> The field list is not complete; only fields with a clear meaning are listed.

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

## HHOURS_INDIRIM

Happy hour discounts *

> This table was seen in only one source; check its name and fields in your installation.

> The field list is not complete; only fields with a clear meaning are listed.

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

## HHOURS_FISKOSUL

Bill conditions of a happy hour *

> This table was seen in only one source; check its name and fields in your installation.

> The field list is not complete; only fields with a clear meaning are listed.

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

## HHOURS_KAMPKOSUL

Campaign conditions of a happy hour *

> This table was seen in only one source; check its name and fields in your installation.

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `BLMASKODU` | bigint |  | Number of the parent record |
| `SART_TURU` | smallint |  | Condition type |
| `DEGER1` | double precision |  | Value 1 |
| `OFFLINE_GUID` | varchar | 40 | Offline synchronisation ID |

## HHOURS_HAREKET

Happy hour movements *

> This table was seen in only one source; check its name and fields in your installation.

> The field list is not complete; only fields with a clear meaning are listed.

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

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLFISKODU` | [`ADISYONFIS`](#adisyonfis) | matches BLKODU |

## EADISYONHR

E-bill movements *

> This table was seen in only one source; check its name and fields in your installation.

> The field list is not complete; only fields with a clear meaning are listed.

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

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLFISKODU` | [`ADISYONFIS`](#adisyonfis) | matches BLKODU |
| `BLCRKODU` | [`CARI`](04-cari.md#cari) | matches BLKODU |
| `BLFTKODU` | [`FATURA`](06-fatura.md#fatura) | matches BLKODU |

## KURYEHAKEDIS

Courier earnings *

> This table was seen in only one source; check its name and fields in your installation.

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `ACIKLAMA` | varchar | 250 | Description |
| `SUBE_KODU` | varchar | 30 | Branch code |
| `OFFLINE_ID` | varchar | 32 | Offline synchronisation ID |

## KURYEPARATESLIM

Cash handed over by couriers *

> This table was seen in only one source; check its name and fields in your installation.

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `TARIHI` | timestamp |  | Date |
| `TUTAR` | double precision |  | Amount |
| `ACIKLAMA` | varchar | 150 | Description |

## YSURUN

Food delivery site items *

> This table was seen in only one source; check its name and fields in your installation.

> The field list is not complete; only fields with a clear meaning are listed.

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

## YSURUNDETAY

Food delivery site item details *

> This table was seen in only one source; check its name and fields in your installation.

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `BLMASKODU` | bigint |  | Number of the parent record |
| `SIRA` | integer |  | Order |
| `FIYATI` | double precision |  | Price |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLMASKODU` | [`YSURUN`](#ysurun) | matches BLKODU * |

## YSURUNESLESME

Food delivery site item matching *

> This table was seen in only one source; check its name and fields in your installation.

> The field list is not complete; only fields with a clear meaning are listed.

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

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLSTKODU` | [`STOK`](01-stok-kart.md#stok) | matches BLKODU |
