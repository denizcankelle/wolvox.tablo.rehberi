# Hotel

[← Home](../README.md) · [Türkçe](../../moduller/18-otel.md) · 57 tables

| Table | Description |
|---|---|
| [`OTEL_REZERVASYON`](#otel_rezervasyon) | Reservations * |
| [`OTEL_REZERVASYON_ODA`](#otel_rezervasyon_oda) | Rooms of a reservation * |
| [`OTEL_REZERVASYON_MUSTERI`](#otel_rezervasyon_musteri) | Guests of a reservation * |
| [`OTEL_REZERVASYON_EXTRAINDIRIM`](#otel_rezervasyon_extraindirim) | Extra charges and discounts of a reservation * |
| [`OTEL_GRUP_REZERVASYON`](#otel_grup_rezervasyon) | Group reservations * |
| [`OTEL_ONLINE_RZV`](#otel_online_rzv) | Online reservations * |
| [`OTEL_MUSTERI`](#otel_musteri) | Hotel guests * |
| [`OTEL_ODA`](#otel_oda) | Rooms * |
| [`OTEL_ODAUCRETHR`](#otel_odaucrethr) | Room charge movements * |
| [`OTEL_FOLIOHR`](#otel_foliohr) | Folio movements * |
| [`OTEL_FOLIO_FIS`](#otel_folio_fis) | Folio slips * |
| [`OTEL_HARCAMA`](#otel_harcama) | Guest spending slips * |
| [`OTEL_HARCAMAHR`](#otel_harcamahr) | Lines of a guest spending slip * |
| [`OTEL_ACENTA`](#otel_acenta) | Travel agencies * |
| [`OTEL_ACENTA_KONTENJAN`](#otel_acenta_kontenjan) | Agency allotments * |
| [`OTEL_ACENTA_STOPSALE`](#otel_acenta_stopsale) | Agency stop sales * |
| [`OTEL_AKSIYON`](#otel_aksiyon) | Special offer definitions * |
| [`OTEL_BLOKAJ`](#otel_blokaj) | Room blocks * |
| [`OTEL_BLOKAJHR`](#otel_blokajhr) | Lines of a room block * |
| [`OTEL_BLOKAJ_ODA`](#otel_blokaj_oda) | Rooms in a block * |
| [`OTEL_DONEM`](#otel_donem) | Price periods * |
| [`OTEL_DONEM_UCRET`](#otel_donem_ucret) | Room rates of a period * |
| [`OTEL_DONEM_PAN_FARK`](#otel_donem_pan_fark) | Board type differences of a period * |
| [`OTEL_DONEM_EXTRA_INDIRIM`](#otel_donem_extra_indirim) | Extra charges and discounts of a period * |
| [`OTEL_EXTRA_INDIRIM`](#otel_extra_indirim) | Extra charge and discount definitions * |
| [`OTEL_TARIFE`](#otel_tarife) | Room tariffs * |
| [`OTEL_TARIFE_MUSTERI`](#otel_tarife_musteri) | Customers of a tariff * |
| [`OTEL_PANSIYON_KONSEPT`](#otel_pansiyon_konsept) | Board and concept definitions * |
| [`OTEL_PANSIYON_KONSEPT_STOK`](#otel_pansiyon_konsept_stok) | Items included in a concept * |
| [`OTEL_HESAP_DEPARTMAN`](#otel_hesap_departman) | Account departments * |
| [`OTEL_DOVIZ_HAREKET`](#otel_doviz_hareket) | Hotel currency exchange transactions * |
| [`OTEL_ENVANTER`](#otel_envanter) | Room inventory (minibar and so on) * |
| [`OTEL_ENVANTER_FIYAT`](#otel_envanter_fiyat) | Inventory prices * |
| [`OTEL_ENVANTER_HAREKET`](#otel_envanter_hareket) | Inventory movements * |
| [`OTEL_ETKINLIK`](#otel_etkinlik) | Events * |
| [`OTEL_GOREVLER`](#otel_gorevler) | Task definitions * |
| [`OTEL_GOREVHR`](#otel_gorevhr) | Task movements * |
| [`OTEL_GOREV_ATAMA`](#otel_gorev_atama) | Task assignments * |
| [`OTEL_GOREV_SABLON`](#otel_gorev_sablon) | Task templates * |
| [`OTEL_KAPIKILIT`](#otel_kapikilit) | Door lock records * |
| [`OTEL_KAYIP_ESYA`](#otel_kayip_esya) | Lost property records * |
| [`OTEL_KIMBIL`](#otel_kimbil) | Identity notification slips * |
| [`OTEL_KIMBILHR`](#otel_kimbilhr) | Lines of an identity notification * |
| [`OTEL_MESAJ`](#otel_mesaj) | Guest messages * |
| [`OTEL_PERSONEL`](#otel_personel) | Hotel staff * |
| [`OTEL_SALON`](#otel_salon) | Halls * |
| [`OTEL_SALONHR`](#otel_salonhr) | Hall usage movements * |
| [`OTEL_SALON_BAKIM`](#otel_salon_bakim) | Hall maintenance records * |
| [`OTEL_SALON_DUZEN`](#otel_salon_duzen) | Hall layouts * |
| [`OTEL_SALON_FIYAT`](#otel_salon_fiyat) | Hall prices * |
| [`OTEL_SALON_ILETISIM`](#otel_salon_iletisim) | Hall contact details * |
| [`OTEL_SANTRAL`](#otel_santral) | Switchboard call records * |
| [`OTEL_SERVIS`](#otel_servis) | Hotel shuttle (transfer) records * |
| [`OTEL_SIKAYET`](#otel_sikayet) | Complaints * |
| [`OTEL_UYANDIRMA`](#otel_uyandirma) | Wake-up calls * |
| [`OTEL_YEMEK_HIZMET`](#otel_yemek_hizmet) | Meal service records * |
| [`OTEL_LOG`](#otel_log) | Hotel transaction log * |

## OTEL_REZERVASYON

Reservations *

> This table was seen in only one source; check its name and fields in your installation.

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `BLACENTAKODU` | bigint |  | Number of the linked record (`OTEL_ACENTA.BLKODU`) |
| `KAYITTARIHI` | timestamp |  | Creation time |
| `GIRISTARIHI` | timestamp |  | Entry date |
| `CIKISTARIHI` | timestamp |  | Exit date |
| `YETISKIN` | smallint |  | Adult |
| `UCRETLICOCUK` | smallint |  | Number of paying children |
| `COCUK1` | smallint |  | Child 1 |
| `COCUK2` | smallint |  | Child 2 |
| `ODATIPI` | varchar | 100 | Room type |
| `PANSIYON` | smallint |  | Board type |
| `BLTARIFEKODU` | bigint |  | Number of the linked record (`OTEL_TARIFE.BLKODU`) |
| `GECELIKUCRET` | double precision |  | Nightly rate |
| `DOVIZ_BIRIMI` | varchar | 6 | Currency |
| `KAYDEDEN` | varchar | 20 | User who created the record |
| `DEGISTIREN` | varchar | 20 | User who last changed the record |
| `NOT1` | varchar | 150 | Note 1 |
| `NOT2` | varchar | 150 | Note 2 |
| `DURUMU` | smallint |  | Status |
| `SILINDI` | smallint |  | Is deleted? Filter with `SILINDI = 0` in reports |
| `DEGISTIRME_TARIHI` | timestamp |  | Last change time |
| `OZELKODU1` | varchar | 30 | Special code 1 |
| `OZELKODU2` | varchar | 30 | Special code 2 |
| `OZELKODU3` | varchar | 30 | Special code 3 |
| `YATAK_TIPI` | varchar | 25 | Bed type |
| `ARIZA` | smallint |  | Fault |
| `RENK` | integer |  | Colour |
| `KOMISYON_ODA` | double precision |  | Room commission |
| `SUBE_KODU` | varchar | 30 | Branch code |
| `BLBLOKAJKODU` | bigint |  | Number of the linked record (`OTEL_BLOKAJ.BLKODU`) |
| `COCUK3` | smallint |  | Child 3 |
| `MUSTERI_TURU` | varchar | 25 | Customer type |
| `PERSONEL` | smallint |  | Staff |
| `ODASAYISI` | smallint |  | Number of rooms |
| `BLODAKODU` | bigint |  | Number of the linked record (`OTEL_ODA.BLKODU`) |
| `KALAN_KISI` | integer |  | Remaining person |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLACENTAKODU` | [`OTEL_ACENTA`](#otel_acenta) | matches BLKODU |
| `BLTARIFEKODU` | [`OTEL_TARIFE`](#otel_tarife) | matches BLKODU |
| `BLBLOKAJKODU` | [`OTEL_BLOKAJ`](#otel_blokaj) | matches BLKODU |
| `BLODAKODU` | [`OTEL_ODA`](#otel_oda) | matches BLKODU |

## OTEL_REZERVASYON_ODA

Rooms of a reservation *

> This table was seen in only one source; check its name and fields in your installation.

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `BLREZERVASYONKODU` | bigint |  | Number of the linked record (`OTEL_REZERVASYON.BLKODU`) |
| `BLODAKODU` | bigint |  | Number of the linked record (`OTEL_ODA.BLKODU`) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLREZERVASYONKODU` | [`OTEL_REZERVASYON`](#otel_rezervasyon) | matches BLKODU |
| `BLODAKODU` | [`OTEL_ODA`](#otel_oda) | matches BLKODU |

## OTEL_REZERVASYON_MUSTERI

Guests of a reservation *

> This table was seen in only one source; check its name and fields in your installation.

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `BLREZERVASYONKODU` | bigint |  | Number of the linked record (`OTEL_REZERVASYON.BLKODU`) |
| `BLODAKODU` | bigint |  | Number of the linked record (`OTEL_ODA.BLKODU`) |
| `GIRISTARIHI` | timestamp |  | Entry date |
| `CIKISTARIHI` | timestamp |  | Exit date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLREZERVASYONKODU` | [`OTEL_REZERVASYON`](#otel_rezervasyon) | matches BLKODU |
| `BLODAKODU` | [`OTEL_ODA`](#otel_oda) | matches BLKODU |

## OTEL_REZERVASYON_EXTRAINDIRIM

Extra charges and discounts of a reservation *

> This table was seen in only one source; check its name and fields in your installation.

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `BLREZERVASYONKODU` | bigint |  | Number of the linked record (`OTEL_REZERVASYON.BLKODU`) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLREZERVASYONKODU` | [`OTEL_REZERVASYON`](#otel_rezervasyon) | matches BLKODU |

## OTEL_GRUP_REZERVASYON

Group reservations *

> This table was seen in only one source; check its name and fields in your installation.

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `BLACENTAKODU` | bigint |  | Number of the linked record (`OTEL_ACENTA.BLKODU`) |
| `GIRISTARIHI` | timestamp |  | Entry date |
| `CIKISTARIHI` | timestamp |  | Exit date |
| `BLTARIFEKODU` | bigint |  | Number of the linked record (`OTEL_TARIFE.BLKODU`) |
| `KAYITTARIHI` | timestamp |  | Creation time |
| `NOTLAR` | varchar | 1000 | Notes |
| `KAYDEDEN` | varchar | 20 | User who created the record |
| `DEGISTIREN` | varchar | 20 | User who last changed the record |
| `DEGISTIRME_TARIHI` | timestamp |  | Last change time |
| `SUBE_KODU` | varchar | 30 | Branch code |
| `OZELKODU1` | varchar | 30 | Special code 1 |
| `OZELKODU2` | varchar | 30 | Special code 2 |
| `OZELKODU3` | varchar | 30 | Special code 3 |
| `RENK` | integer |  | Colour |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLACENTAKODU` | [`OTEL_ACENTA`](#otel_acenta) | matches BLKODU |
| `BLTARIFEKODU` | [`OTEL_TARIFE`](#otel_tarife) | matches BLKODU |

## OTEL_ONLINE_RZV

Online reservations *

> This table was seen in only one source; check its name and fields in your installation.

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `BLREZERVASYONKODU` | bigint |  | Number of the linked record (`OTEL_REZERVASYON.BLKODU`) |
| `GIRISTARIHI` | timestamp |  | Entry date |
| `CIKISTARIHI` | timestamp |  | Exit date |
| `ODA_TIPI` | varchar | 1000 | Room type |
| `SUBE_KODU` | varchar | 30 | Branch code |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLREZERVASYONKODU` | [`OTEL_REZERVASYON`](#otel_rezervasyon) | matches BLKODU |

## OTEL_MUSTERI

Hotel guests *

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
| `VERGI_DAIRESI` | varchar | 250 | Tax office |
| `VERGI_NO` | varchar | 20 | Tax number |
| `TEL1` | varchar | 20 | Phone 1 |
| `TEL2` | varchar | 20 | Phone 2 |
| `CEPTEL` | varchar | 20 | Mobile phone |
| `CEPTEL2` | varchar | 20 | Mobile phone 2 |
| `ADRESI` | varchar | 250 | Address |
| `OZELKOD1` | varchar | 20 | Special code 1 |
| `OZELKOD2` | varchar | 20 | Special code 2 |
| `OZELKOD3` | varchar | 20 | Special code 3 |
| `ACIKLAMA1` | varchar | 100 | Description 1 |
| `ACIKLAMA2` | varchar | 100 | Description 2 |
| `MESLEGI` | varchar | 20 | Occupation |
| `IL` | varchar | 15 | Province |
| `ILCE` | varchar | 15 | District |
| `SERINO` | varchar | 10 | Serial number |
| `UYRUGU` | varchar | 20 | Nationality |
| `CINSIYET` | smallint |  | Gender |
| `KAYDEDEN` | varchar | 20 | User who created the record |
| `DEGISTIREN` | varchar | 20 | User who last changed the record |
| `DEGISTIRME_TARIHI` | timestamp |  | Last change time |
| `KARTTIPI` | smallint |  | Card type |
| `EMAIL` | varchar | 60 | E-mail |
| `KARALISTE` | smallint |  | Is blacklisted? |
| `KARALISTEACIKLAMA` | varchar | 150 | Blacklist note |
| `BLCRKODU` | bigint |  | Number of the linked record (`CARI.BLKODU`) |
| `KAYITTARIHI` | timestamp |  | Creation time |
| `MUHKODU_ALIS` | varchar | 30 | Purchase ledger account code |
| `MUHKODU_SATIS` | varchar | 30 | Sales ledger account code |
| `ADRES_IL` | varchar | 15 | Address province |
| `ADRES_ILCE` | varchar | 15 | Address district |
| `SUBE_KODU` | varchar | 30 | Branch code |
| `MUSTERI_TURU` | varchar | 25 | Customer type |
| `GRUBU` | varchar | 35 | Main group |
| `ADI_SOYADI` | varchar |  | Full name |
| `DOVIZ_KULLAN` | smallint |  | Uses foreign currency? |
| `DOVIZ_BIRIMI` | varchar | 6 | Currency |
| `EFATURA_KULLAN` | smallint |  | Uses e-invoice? |
| `EFATURA_SENARYO` | smallint |  | E-invoice scenario (1 basic, 2 commercial) |
| `EFATURA_ADR_CADDE` | varchar | 30 | E-invoice address, street |
| `EFATURA_ADR_KOY` | varchar | 30 | E-invoice address, village |
| `EFATURA_ADR_BINAADI` | varchar | 30 | E-invoice address, building name |
| `EFATURA_ADR_DISNO` | varchar | 10 | E-invoice address, building number |
| `EFATURA_ADR_ICNO` | varchar | 10 | E-invoice address, door number |
| `EFATURA_ADR_PKODU` | varchar | 10 | E-invoice address, postcode |
| `EFATURA_ADR_MAHALLE` | varchar | 30 | E-invoice address, neighbourhood |
| `EFATURA_ADR_BLOKADI` | varchar | 30 | E-invoice address, block name |
| `EFATURA_GONDTIPI` | smallint |  | E-invoice sending type |
| `EFATURA_HESAP` | smallint |  | E-invoice account |
| `EFATURA_POSTA_KUTUSU` | varchar | 100 | E-invoice mailbox alias |
| `AKTIF` | smallint |  | Is active? (1 active, 0 inactive) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLCRKODU` | [`CARI`](04-cari.md#cari) | matches BLKODU |

## OTEL_ODA

Rooms *

> This table was seen in only one source; check its name and fields in your installation.

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `ODAADI` | varchar | 25 | Room name |
| `ODATIPI` | varchar | 100 | Room type |
| `MANZARA` | varchar | 25 | View |
| `BLOK` | varchar | 25 | Block |
| `DAHILI_TEL` | varchar | 15 | Extension number |
| `ACIKLAMA` | varchar | 250 | Description |
| `TEMIZLIKDURUM` | smallint |  | Cleaning status |
| `KISISAYISI` | smallint |  | Number of people |
| `YATAKTIPI` | varchar | 25 | Bed type |
| `KAT` | smallint |  | Floor |
| `SUBE_KODU` | varchar | 30 | Branch code |
| `RENK` | integer |  | Colour |
| `AKTIF` | smallint |  | Is active? (1 active, 0 inactive) |

## OTEL_ODAUCRETHR

Room charge movements *

> This table was seen in only one source; check its name and fields in your installation.

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `BLREZERVASYONKODU` | bigint |  | Number of the linked record (`OTEL_REZERVASYON.BLKODU`) |
| `TARIH` | timestamp |  | Date |
| `NET_TUTAR` | double precision |  | Net amount |
| `DOVIZ_BIRIMI` | varchar | 6 | Currency |
| `ACIKLAMA` | varchar | 500 | Description |
| `ISLENDI` | smallint |  | Has it been processed? |
| `KAYDEDEN` | varchar | 20 | User who created the record |
| `KAYIT_TARIHI` | timestamp |  | Creation time |
| `DEGISTIREN` | varchar | 20 | User who last changed the record |
| `DEGISTIRME_TARIHI` | timestamp |  | Last change time |
| `KDV_ORANI` | double precision |  | VAT rate |
| `PANSIYON_FARK` | double precision |  | Board type difference |
| `ODATIPI` | varchar | 100 | Room type |
| `BLODAKODU` | bigint |  | Number of the linked record (`OTEL_ODA.BLKODU`) |
| `PANSIYON` | smallint |  | Board type |
| `YETISKIN` | smallint |  | Adult |
| `COCUK1` | smallint |  | Child 1 |
| `COCUK2` | smallint |  | Child 2 |
| `COCUK3` | smallint |  | Child 3 |
| `UCRETLICOCUK` | smallint |  | Number of paying children |
| `ISKONTO` | double precision |  | Discount |
| `ISKONTO_TUTAR` | double precision |  | Discount amount |
| `DOVIZ_TUTAR` | double precision |  | Amount in foreign currency |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLREZERVASYONKODU` | [`OTEL_REZERVASYON`](#otel_rezervasyon) | matches BLKODU |
| `BLODAKODU` | [`OTEL_ODA`](#otel_oda) | matches BLKODU |

## OTEL_FOLIOHR

Folio movements *

> This table was seen in only one source; check its name and fields in your installation.

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `BLREZERVASYONKODU` | bigint |  | Number of the linked record (`OTEL_REZERVASYON.BLKODU`) |
| `HESAPKODU` | integer |  | Account code |
| `KAYDEDEN` | varchar | 20 | User who created the record |
| `BORC` | double precision |  | Debit |
| `BORC2` | double precision |  | Debit 2 |
| `ALACAK` | double precision |  | Credit |
| `ALACAK2` | double precision |  | Credit 2 |
| `DOVIZ_BIRIMI` | varchar | 6 | Currency |
| `KUR` | double precision |  | Exchange rate |
| `KAYITTARIHI` | timestamp |  | Creation time |
| `ACIKLAMA` | varchar | 500 | Description |
| `KDV_ORANI` | double precision |  | VAT rate |
| `BLFTKODU` | bigint |  | Number of the linked record (`FATURA.BLKODU`) |
| `SUBE_KODU` | varchar | 30 | Branch code |
| `BLCHKODU` | bigint |  | Number of the linked record (`CARIHR.BLKODU`) |
| `SILINDI` | smallint |  | Is deleted? Filter with `SILINDI = 0` in reports |
| `DEGISTIREN` | varchar | 20 | User who last changed the record |
| `DEGISTIRME_TARIHI` | timestamp |  | Last change time |
| `ENTEGRASYON_KODU` | bigint |  | Integration code |
| `ENTEGRASYON_ADI` | varchar | 30 | Integration name |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLREZERVASYONKODU` | [`OTEL_REZERVASYON`](#otel_rezervasyon) | matches BLKODU |
| `BLFTKODU` | [`FATURA`](06-fatura.md#fatura) | matches BLKODU |
| `BLCHKODU` | [`CARIHR`](04-cari.md#carihr) | matches BLKODU |

## OTEL_FOLIO_FIS

Folio slips *

> This table was seen in only one source; check its name and fields in your installation.

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `BLREZERVASYONKODU` | bigint |  | Number of the linked record (`OTEL_REZERVASYON.BLKODU`) |
| `KODU` | integer |  | Code |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLREZERVASYONKODU` | [`OTEL_REZERVASYON`](#otel_rezervasyon) | matches BLKODU |

## OTEL_HARCAMA

Guest spending slips *

> This table was seen in only one source; check its name and fields in your installation.

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `TANIM` | varchar | 30 | Definition |
| `TUTAR` | double precision |  | Amount |
| `SUBE_KODU` | varchar | 30 | Branch code |
| `AKTIF` | smallint |  | Is active? (1 active, 0 inactive) |

## OTEL_HARCAMAHR

Lines of a guest spending slip *

> This table was seen in only one source; check its name and fields in your installation.

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `BLREZERVASYONKODU` | bigint |  | Number of the linked record (`OTEL_REZERVASYON.BLKODU`) |
| `TARIH` | timestamp |  | Date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLREZERVASYONKODU` | [`OTEL_REZERVASYON`](#otel_rezervasyon) | matches BLKODU |

## OTEL_ACENTA

Travel agencies *

> This table was seen in only one source; check its name and fields in your installation.

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `BLCRKODU` | bigint |  | Number of the linked record (`CARI.BLKODU`) |
| `ADI` | varchar | 50 | Name |
| `SOYADI` | varchar | 50 | Last name |
| `TICARI_UNVANI` | varchar | 250 | Company name |
| `VERGI_DAIRESI` | varchar | 250 | Tax office |
| `VERGI_NO` | varchar | 20 | Tax number |
| `TEL1` | varchar | 20 | Phone 1 |
| `TEL2` | varchar | 20 | Phone 2 |
| `CEP_TEL` | varchar | 20 | Mobile phone |
| `FAKS` | varchar | 20 | Fax |
| `E_MAIL` | varchar | 60 | E-mail |
| `ADRESI_1` | varchar | 250 | Address 1 |
| `ILI_1` | varchar | 25 | Province 1 |
| `ILCESI_1` | varchar | 25 | District 1 |
| `NOT_1` | varchar | 60 | Note 1 |
| `NOT_2` | varchar | 60 | Note 2 |
| `NOT_3` | varchar | 60 | Note 3 |
| `KAYDEDEN` | varchar | 20 | User who created the record |
| `DEGISTIREN` | varchar | 20 | User who last changed the record |
| `DEGISTIRME_TARIHI` | timestamp |  | Last change time |
| `SUBE_KODU` | varchar | 30 | Branch code |
| `KARALISTE` | smallint |  | Is blacklisted? |
| `KARALISTEACIKLAMA` | varchar | 150 | Blacklist note |
| `ULKESI_1` | varchar | 25 | Country 1 |
| `EFATURA_KULLAN` | smallint |  | Uses e-invoice? |
| `EFATURA_SENARYO` | smallint |  | E-invoice scenario (1 basic, 2 commercial) |
| `EFATURA_ADR_CADDE` | varchar | 30 | E-invoice address, street |
| `EFATURA_ADR_KOY` | varchar | 30 | E-invoice address, village |
| `EFATURA_ADR_BINAADI` | varchar | 30 | E-invoice address, building name |
| `EFATURA_ADR_DISNO` | varchar | 10 | E-invoice address, building number |
| `EFATURA_ADR_ICNO` | varchar | 10 | E-invoice address, door number |
| `EFATURA_ADR_PKODU` | varchar | 10 | E-invoice address, postcode |
| `EFATURA_ADR_MAHALLE` | varchar | 30 | E-invoice address, neighbourhood |
| `EFATURA_ADR_BLOKADI` | varchar | 30 | E-invoice address, block name |
| `EFATURA_GONDTIPI` | smallint |  | E-invoice sending type |
| `EFATURA_HESAP` | smallint |  | E-invoice account |
| `EFATURA_POSTA_KUTUSU` | varchar | 100 | E-invoice mailbox alias |
| `RENK_REZERVASYON` | integer |  | Reservation colour |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLCRKODU` | [`CARI`](04-cari.md#cari) | matches BLKODU |

## OTEL_ACENTA_KONTENJAN

Agency allotments *

> This table was seen in only one source; check its name and fields in your installation.

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `BLACENTAKODU` | bigint |  | Number of the linked record (`OTEL_ACENTA.BLKODU`) |
| `BASLANGIC_TARIHI` | timestamp |  | Start date |
| `BITIS_TARIHI` | timestamp |  | End date |
| `ODATIPI` | varchar | 100 | Room type |
| `KONTENJAN` | integer |  | Allotment |
| `OZELKODU1` | varchar | 30 | Special code 1 |
| `OZELKODU2` | varchar | 30 | Special code 2 |
| `OZELKODU3` | varchar | 30 | Special code 3 |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLACENTAKODU` | [`OTEL_ACENTA`](#otel_acenta) | matches BLKODU |

## OTEL_ACENTA_STOPSALE

Agency stop sales *

> This table was seen in only one source; check its name and fields in your installation.

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `BLACENTAKODU` | bigint |  | Number of the linked record (`OTEL_ACENTA.BLKODU`) |
| `BASLANGIC_TARIHI` | timestamp |  | Start date |
| `BITIS_TARIHI` | timestamp |  | End date |
| `ODATIPI` | varchar | 100 | Room type |
| `AKTIF` | smallint |  | Is active? (1 active, 0 inactive) |
| `ACIKLAMA1` | varchar | 250 | Description 1 |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLACENTAKODU` | [`OTEL_ACENTA`](#otel_acenta) | matches BLKODU |

## OTEL_AKSIYON

Special offer definitions *

> This table was seen in only one source; check its name and fields in your installation.

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `BLACENTAKODU` | integer |  | Number of the linked record (`OTEL_ACENTA.BLKODU`) |
| `TANIM` | varchar | 50 | Definition |
| `ONCELIK` | integer |  | Priority |
| `BASLANGIC` | timestamp |  | Start |
| `BITIS` | timestamp |  | End |
| `IND_TUTAR` | integer |  | Discounted amount |
| `KAYDEDEN` | varchar | 20 | User who created the record |
| `KAYIT_TARIHI` | timestamp |  | Creation time |
| `DEGISTIREN` | varchar | 20 | User who last changed the record |
| `DEGISTIRME_TARIHI` | timestamp |  | Last change time |
| `SUBE_KODU` | varchar | 20 | Branch code |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLACENTAKODU` | [`OTEL_ACENTA`](#otel_acenta) | matches BLKODU |

## OTEL_BLOKAJ

Room blocks *

> This table was seen in only one source; check its name and fields in your installation.

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `TURU` | smallint |  | Type |
| `DURUMU` | smallint |  | Status |
| `GIRIS_TARIHI` | timestamp |  | Entry date |
| `CIKIS_TARIHI` | timestamp |  | Exit date |
| `ACIKLAMA` | varchar | 250 | Description |
| `KAYDEDEN` | varchar | 20 | User who created the record |
| `KAYIT_TARIHI` | timestamp |  | Creation time |
| `DEGISTIREN` | varchar | 20 | User who last changed the record |
| `DEGISTIRME_TARIHI` | timestamp |  | Last change time |
| `SUBE_KODU` | varchar | 30 | Branch code |

## OTEL_BLOKAJHR

Lines of a room block *

> This table was seen in only one source; check its name and fields in your installation.

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `BLBLOKAJKODU` | bigint |  | Number of the linked record (`OTEL_BLOKAJ.BLKODU`) |
| `TURU` | smallint |  | Type |
| `GIRIS_TARIHI` | timestamp |  | Entry date |
| `CIKIS_TARIHI` | timestamp |  | Exit date |
| `BLODAKODU` | bigint |  | Number of the linked record (`OTEL_ODA.BLKODU`) |
| `ODASAYISI` | smallint |  | Number of rooms |
| `ODATIPI` | varchar | 100 | Room type |
| `YATAKTIPI` | varchar | 25 | Bed type |
| `KISISAYISI` | smallint |  | Number of people |
| `BLOK` | varchar | 25 | Block |
| `KAT` | smallint |  | Floor |
| `MANZARA` | varchar | 25 | View |
| `ACIKLAMA` | varchar | 250 | Description |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLBLOKAJKODU` | [`OTEL_BLOKAJ`](#otel_blokaj) | matches BLKODU |
| `BLODAKODU` | [`OTEL_ODA`](#otel_oda) | matches BLKODU |

## OTEL_BLOKAJ_ODA

Rooms in a block *

> This table was seen in only one source; check its name and fields in your installation.

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `BLBLOKAJKODU` | bigint |  | Number of the linked record (`OTEL_BLOKAJ.BLKODU`) |
| `BLODAKODU` | bigint |  | Number of the linked record (`OTEL_ODA.BLKODU`) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLBLOKAJKODU` | [`OTEL_BLOKAJ`](#otel_blokaj) | matches BLKODU |
| `BLODAKODU` | [`OTEL_ODA`](#otel_oda) | matches BLKODU |

## OTEL_DONEM

Price periods *

> This table was seen in only one source; check its name and fields in your installation.

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `BLTARIFEKODU` | bigint |  | Number of the linked record (`OTEL_TARIFE.BLKODU`) |
| `TANIMI` | varchar | 50 | Definition |
| `BASLANGIC` | timestamp |  | Start |
| `BITIS` | timestamp |  | End |
| `ODATIPI` | varchar | 100 | Room type |
| `GECELIKUCRET` | double precision |  | Nightly rate |
| `COCUK_1` | double precision |  | Child 1 |
| `COCUK_2` | double precision |  | Child 2 |
| `COCUK_3` | double precision |  | Child 3 |
| `MIN_GUN` | smallint |  | Minimum day |
| `MAX_GUN` | smallint |  | Maximum day |
| `MIN_GELIS` | smallint |  | Minimum arrival |
| `MAX_GELIS` | smallint |  | Maximum arrival |
| `MIN_KISI` | smallint |  | Minimum person |
| `MAX_KISI` | smallint |  | Maximum person |
| `KDV_ORANI` | double precision |  | VAT rate |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLTARIFEKODU` | [`OTEL_TARIFE`](#otel_tarife) | matches BLKODU |

## OTEL_DONEM_UCRET

Room rates of a period *

> This table was seen in only one source; check its name and fields in your installation.

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `KISI` | integer |  | Person |
| `UCRET` | double precision |  | Fee |

## OTEL_DONEM_PAN_FARK

Board type differences of a period *

> This table was seen in only one source; check its name and fields in your installation.

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `YETISKIN` | double precision |  | Adult |
| `COCUK1` | double precision |  | Child 1 |
| `COCUK2` | double precision |  | Child 2 |
| `COCUK3` | double precision |  | Child 3 |

## OTEL_DONEM_EXTRA_INDIRIM

Extra charges and discounts of a period *

> This table was seen in only one source; check its name and fields in your installation.

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `DEGER` | double precision |  | Value |

## OTEL_EXTRA_INDIRIM

Extra charge and discount definitions *

> This table was seen in only one source; check its name and fields in your installation.

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `TANIMI` | varchar | 50 | Definition |
| `TUTAR_YUZDE` | smallint |  | Amount percentage |
| `KISI_ODA` | smallint |  | People per room |
| `SUBE_KODU` | varchar | 30 | Branch code |

## OTEL_TARIFE

Room tariffs *

> This table was seen in only one source; check its name and fields in your installation.

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `TANIMI` | varchar | 50 | Definition |
| `DOVIZ_BIRIMI` | varchar | 6 | Currency |
| `AKTIF` | smallint |  | Is active? (1 active, 0 inactive) |
| `BLACENTAKODU` | bigint |  | Number of the linked record (`OTEL_ACENTA.BLKODU`) |
| `BASLANGIC` | timestamp |  | Start |
| `BITIS` | timestamp |  | End |
| `KONTENJAN` | integer |  | Allotment |
| `COCUK1` | varchar | 20 | Child 1 |
| `COCUK2` | varchar | 20 | Child 2 |
| `ACENTA_YETKILI` | varchar | 101 | Agency contact person |
| `SUBE_KODU` | varchar | 30 | Branch code |
| `COCUK_1` | integer |  | Child 1 |
| `COCUK_2` | integer |  | Child 2 |
| `COCUK_3` | integer |  | Child 3 |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLACENTAKODU` | [`OTEL_ACENTA`](#otel_acenta) | matches BLKODU |

## OTEL_TARIFE_MUSTERI

Customers of a tariff *

> This table was seen in only one source; check its name and fields in your installation.

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `BLTARIFEKODU` | bigint |  | Number of the linked record (`OTEL_TARIFE.BLKODU`) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLTARIFEKODU` | [`OTEL_TARIFE`](#otel_tarife) | matches BLKODU |

## OTEL_PANSIYON_KONSEPT

Board and concept definitions *

> This table was seen in only one source; check its name and fields in your installation.

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `BLREZERVASYONKODU` | bigint |  | Number of the linked record (`OTEL_REZERVASYON.BLKODU`) |
| `PANSIYON` | smallint |  | Board type |
| `TANIM` | varchar | 20 | Definition |
| `ACIKLAMA` | varchar | 500 | Description |
| `BASLANGIC_TARIHI` | timestamp |  | Start date |
| `BITIS_TARIHI` | timestamp |  | End date |
| `BASLANGIC_SAATI` | timestamp |  | Start time |
| `BITIS_SAATI` | timestamp |  | End time |
| `YUZDE_TUTAR` | smallint |  | Percentage or amount |
| `DEGER` | double precision |  | Value |
| `PAZARTESI` | smallint |  | Valid on Monday? |
| `SALI` | smallint |  | Valid on Tuesday? |
| `CARSAMBA` | smallint |  | Valid on Wednesday? |
| `PERSEMBE` | smallint |  | Valid on Thursday? |
| `CUMA` | smallint |  | Valid on Friday? |
| `CUMARTESI` | smallint |  | Valid on Saturday? |
| `PAZAR` | smallint |  | Valid on Sunday? |
| `AKTIF` | smallint |  | Is active? (1 active, 0 inactive) |
| `KAYDEDEN` | varchar | 20 | User who created the record |
| `KAYITTARIHI` | timestamp |  | Creation time |
| `DEGISTIREN` | varchar | 20 | User who last changed the record |
| `DEGISTIRME_TARIHI` | timestamp |  | Last change time |
| `SUBE_KODU` | varchar | 30 | Branch code |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLREZERVASYONKODU` | [`OTEL_REZERVASYON`](#otel_rezervasyon) | matches BLKODU |

## OTEL_PANSIYON_KONSEPT_STOK

Items included in a concept *

> This table was seen in only one source; check its name and fields in your installation.

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `STOK_TIPI` | integer |  | Item type |
| `GRUBU` | varchar | 35 | Main group |
| `ARA_GRUBU` | varchar | 35 | Middle group |
| `ALT_GRUBU` | varchar | 35 | Sub group |
| `AKTIF` | smallint |  | Is active? (1 active, 0 inactive) |

## OTEL_HESAP_DEPARTMAN

Account departments *

> This table was seen in only one source; check its name and fields in your installation.

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `KODU` | double precision |  | Code |
| `TANIMI` | varchar | 50 | Definition |
| `GELIR_ODEME` | smallint |  | Income payment |
| `KDVORANI` | double precision |  | VAT rate |
| `SUBE_KODU` | varchar | 30 | Branch code |
| `KASA_ADI` | varchar | 20 | Cash account name |
| `BANKA_ADI` | varchar | 70 | Bank name |
| `BLBNHSKODU` | bigint |  | Number of the linked record (`BANKA_HESAP.BLKODU`) |
| `POS_DETAY` | varchar | 25 | POS detail |
| `KUR_TURU` | smallint |  | Exchange rate type |
| `AKTIF` | smallint |  | Is active? (1 active, 0 inactive) |
| `KONAKLAMA_VERGISI` | smallint |  | Accommodation tax |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLBNHSKODU` | [`BANKA_HESAP`](10-kasa-banka.md#banka_hesap) | matches BLKODU |

## OTEL_DOVIZ_HAREKET

Hotel currency exchange transactions *

> This table was seen in only one source; check its name and fields in your installation.

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `DOVIZ_BIRIMI` | varchar | 4 | Currency |
| `ALIS_FIYATI` | double precision |  | Purchase price |
| `SATIS_FIYATI` | double precision |  | Sales price |
| `TARIHI` | timestamp |  | Date |
| `OZEL_KODU` | varchar | 20 | Special code |
| `ACIKLAMA` | varchar | 60 | Description |
| `KAYDEDEN` | varchar | 20 | User who created the record |
| `DEGISTIREN` | varchar | 20 | User who last changed the record |
| `DEGISTIRME_TARIHI` | timestamp |  | Last change time |
| `SUBE_KODU` | varchar | 30 | Branch code |
| `KAYIT_TARIHI` | timestamp |  | Creation time |

## OTEL_ENVANTER

Room inventory (minibar and so on) *

> This table was seen in only one source; check its name and fields in your installation.

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `KAYIT_TARIHI` | timestamp |  | Creation time |
| `DEGISTIRME_TARIHI` | timestamp |  | Last change time |
| `AKTIF` | smallint |  | Is active? (1 active, 0 inactive) |
| `ACIKLAMA` | varchar | 500 | Description |
| `KAYDEDEN` | varchar | 20 | User who created the record |
| `DEGISTIREN` | varchar | 20 | User who last changed the record |
| `SUBE_KODU` | varchar | 30 | Branch code |

## OTEL_ENVANTER_FIYAT

Inventory prices *

> This table was seen in only one source; check its name and fields in your installation.

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `BLENVANTERKODU` | bigint |  | Number of the linked record (`OTEL_ENVANTER.BLKODU`) |
| `BASLANGIC_TARIHI` | timestamp |  | Start date |
| `BITIS_TARIHI` | timestamp |  | End date |
| `FIYATI` | double precision |  | Price |
| `SAATLIK_CALISTIR` | smallint |  | Run hourly? |
| `AKTIF` | smallint |  | Is active? (1 active, 0 inactive) |
| `ACIKLAMA` | varchar | 500 | Description |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLENVANTERKODU` | [`OTEL_ENVANTER`](#otel_envanter) | matches BLKODU |

## OTEL_ENVANTER_HAREKET

Inventory movements *

> This table was seen in only one source; check its name and fields in your installation.

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `BLENVANTERKODU` | bigint |  | Number of the linked record (`OTEL_ENVANTER.BLKODU`) |
| `ADET` | integer |  | Quantity |
| `BASLAMA_TARIHI` | timestamp |  | Start date |
| `BITIS_TARIHI` | timestamp |  | End date |
| `ENTEGRASYON_KODU` | bigint |  | Integration code |
| `FIYATI` | double precision |  | Price |
| `SABIT` | smallint |  | Fixed |
| `SAATLIK_CALISTIR` | smallint |  | Run hourly? |
| `ENTEGRASYON_ADI` | varchar | 30 | Integration name |
| `ACIKLAMA` | varchar | 500 | Description |
| `TOPLAM_TUTAR` | double precision |  | Total amount |
| `ISK_ORANI` | double precision |  | Discount rate |
| `ISK_TUTARI` | double precision |  | Discount amount |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLENVANTERKODU` | [`OTEL_ENVANTER`](#otel_envanter) | matches BLKODU |

## OTEL_ETKINLIK

Events *

> This table was seen in only one source; check its name and fields in your installation.

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `AKTIF` | smallint |  | Is active? (1 active, 0 inactive) |
| `BLACENTAKODU` | bigint |  | Number of the linked record (`OTEL_ACENTA.BLKODU`) |
| `BASLANGIC_TARIHI` | timestamp |  | Start date |
| `BITIS_TARIHI` | timestamp |  | End date |
| `ETKINLIK_TURU` | smallint |  | Event type |
| `KAYIT_TARIHI` | timestamp |  | Creation time |
| `DEGISTIRME_TARIHI` | timestamp |  | Last change time |
| `PARA_BIRIMI` | varchar | 4 | Currency |
| `HAZIR` | smallint |  | Is it ready? |
| `HESAP_KODU` | blob |  | Account code |
| `ETKINLIK_ADI` | varchar | 100 | Event name |
| `KAYDEDEN` | varchar | 20 | User who created the record |
| `DEGISTIREN` | varchar | 20 | User who last changed the record |
| `SUBE_KODU` | varchar | 30 | Branch code |
| `ACIKLAMA` | varchar | 500 | Description |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLACENTAKODU` | [`OTEL_ACENTA`](#otel_acenta) | matches BLKODU |

## OTEL_GOREVLER

Task definitions *

> This table was seen in only one source; check its name and fields in your installation.

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `DURUM` | smallint |  | Status |
| `ACIKLAMA` | varchar | 100 | Description |
| `MAKSIMUM_KREDI` | double precision |  | Maximum credit |

## OTEL_GOREVHR

Task movements *

> This table was seen in only one source; check its name and fields in your installation.

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `BLODAKODU` | integer |  | Number of the linked record (`OTEL_ODA.BLKODU`) |
| `ODAADI` | varchar | 25 | Room name |
| `KREDI` | double precision |  | Credit |
| `TEMIZLIKDURUM` | smallint |  | Cleaning status |
| `ACIKLAMA` | varchar | 100 | Description |
| `BLREZERVASYONKODU` | bigint |  | Number of the linked record (`OTEL_REZERVASYON.BLKODU`) |
| `ODATIPI_KOD` | varchar | 10 | Room type code |
| `ODATIPI` | varchar | 100 | Room type |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLODAKODU` | [`OTEL_ODA`](#otel_oda) | matches BLKODU |
| `BLREZERVASYONKODU` | [`OTEL_REZERVASYON`](#otel_rezervasyon) | matches BLKODU |

## OTEL_GOREV_ATAMA

Task assignments *

> This table was seen in only one source; check its name and fields in your installation.

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `TARIHI` | timestamp |  | Date |
| `KAYDEDEN` | varchar | 20 | User who created the record |
| `KAYITTARIHI` | timestamp |  | Creation time |

## OTEL_GOREV_SABLON

Task templates *

> This table was seen in only one source; check its name and fields in your installation.

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `ADI` | varchar | 50 | Name |

## OTEL_KAPIKILIT

Door lock records *

> This table was seen in only one source; check its name and fields in your installation.

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `DURUMU` | smallint |  | Status |
| `ENTEGRASYON` | varchar | 500 | Link to the module that created the movement |

## OTEL_KAYIP_ESYA

Lost property records *

> This table was seen in only one source; check its name and fields in your installation.

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `TARIHI` | timestamp |  | Date |
| `BILDIREN` | varchar | 50 | Person who reported it |
| `ACIKLAMA` | varchar | 200 | Description |
| `TESLIMEDILDI` | smallint |  | Has it been delivered? |
| `SUBE_KODU` | varchar | 30 | Branch code |

## OTEL_KIMBIL

Identity notification slips *

> This table was seen in only one source; check its name and fields in your installation.

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `TURU` | smallint |  | Type |
| `SUBE_KODU` | varchar | 30 | Branch code |

## OTEL_KIMBILHR

Lines of an identity notification *

> This table was seen in only one source; check its name and fields in your installation.

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `ISLEM_TARIHI` | timestamp |  | Transaction date |
| `SUBE_KODU` | varchar | 30 | Branch code |

## OTEL_MESAJ

Guest messages *

> This table was seen in only one source; check its name and fields in your installation.

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `AKTIF` | smallint |  | Is active? (1 active, 0 inactive) |
| `MESAJ` | varchar | 250 | Message |
| `KAYDEDEN` | varchar | 20 | User who created the record |
| `KAYIT_TARIHI` | timestamp |  | Creation time |
| `DEGISTIREN` | varchar | 20 | User who last changed the record |
| `DEGISTIRME_TARIHI` | timestamp |  | Last change time |
| `SUBE_KODU` | varchar | 30 | Branch code |

## OTEL_PERSONEL

Hotel staff *

> This table was seen in only one source; check its name and fields in your installation.

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `OZEL_KODU` | varchar | 20 | Special code |
| `ADI` | varchar | 50 | Name |
| `SOYADI` | varchar | 50 | Last name |
| `DOGUM_YERI` | varchar | 20 | Place of birth |
| `DOGUM_TARIHI` | timestamp |  | Date of birth |
| `TC_KIMLIK_NO` | varchar | 11 | National ID number |
| `TELEFONU` | varchar | 20 | Phone |
| `CEP_TEL` | varchar | 20 | Mobile phone |
| `E_MAIL` | varchar | 60 | E-mail |
| `ADRESI` | varchar | 250 | Address |
| `ACIKLAMA` | varchar | 100 | Description |
| `UNVANI` | varchar | 10 | Company name |
| `VARDIYA` | smallint |  | Shift |
| `KAT` | smallint |  | Floor |
| `BLOK` | varchar | 25 | Block |
| `MAKSIMUM_KREDI` | double precision |  | Maximum credit |
| `AKTIF` | smallint |  | Is active? (1 active, 0 inactive) |

## OTEL_SALON

Halls *

> This table was seen in only one source; check its name and fields in your installation.

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `MIN_KAPASITE` | integer |  | Minimum capacity |
| `MAX_KAPASITE` | integer |  | Maximum capacity |
| `SALON_MAX_YUKSEKLIK` | integer |  | Highest point of the hall |
| `SALON_MIN_YUKSEKLIK` | integer |  | Lowest point of the hall |
| `SALON_GENISLIK` | integer |  | Width of the hall |
| `SALON_UZUNLUK` | integer |  | Length of the hall |
| `AKTIF` | smallint |  | Is active? (1 active, 0 inactive) |
| `KAYIT_TARIHI` | timestamp |  | Creation time |
| `DEGISTIRME_TARIHI` | timestamp |  | Last change time |
| `SALON_ADI` | varchar | 100 | Hall name |
| `ACIKLAMA` | varchar | 500 | Description |
| `KAYDEDEN` | varchar | 20 | User who created the record |
| `DEGISTIREN` | varchar | 20 | User who last changed the record |
| `SUBE_KODU` | varchar | 30 | Branch code |

## OTEL_SALONHR

Hall usage movements *

> This table was seen in only one source; check its name and fields in your installation.

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `BLSALONKODU` | bigint |  | Number of the linked record (`OTEL_SALON.BLKODU`) |
| `FIYATI` | double precision |  | Price |
| `SAATLIK_CALISTIR` | smallint |  | Run hourly? |
| `BASLAMA_TARIHI` | timestamp |  | Start date |
| `BITIS_TARIHI` | timestamp |  | End date |
| `ACIKLAMA` | varchar | 500 | Description |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLSALONKODU` | [`OTEL_SALON`](#otel_salon) | matches BLKODU |

## OTEL_SALON_BAKIM

Hall maintenance records *

> This table was seen in only one source; check its name and fields in your installation.

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `BLSALONKODU` | bigint |  | Number of the linked record (`OTEL_SALON.BLKODU`) |
| `BASLANGIC_TARIHI` | timestamp |  | Start date |
| `BITIS_TARIHI` | timestamp |  | End date |
| `ACIKLAMA` | varchar | 500 | Description |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLSALONKODU` | [`OTEL_SALON`](#otel_salon) | matches BLKODU |

## OTEL_SALON_DUZEN

Hall layouts *

> This table was seen in only one source; check its name and fields in your installation.

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `BLSALONKODU` | bigint |  | Number of the linked record (`OTEL_SALON.BLKODU`) |
| `MIN_KAPASITE` | integer |  | Minimum capacity |
| `MAX_KAPASITE` | integer |  | Maximum capacity |
| `VARSAYILAN` | smallint |  | Is the default? |
| `AKTIF` | smallint |  | Is active? (1 active, 0 inactive) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLSALONKODU` | [`OTEL_SALON`](#otel_salon) | matches BLKODU |

## OTEL_SALON_FIYAT

Hall prices *

> This table was seen in only one source; check its name and fields in your installation.

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `BLSALONKODU` | bigint |  | Number of the linked record (`OTEL_SALON.BLKODU`) |
| `BASLANGIC_TARIHI` | timestamp |  | Start date |
| `BITIS_TARIHI` | timestamp |  | End date |
| `FIYATI` | double precision |  | Price |
| `SAATLIK_CALISTIR` | smallint |  | Run hourly? |
| `VARSAYILAN` | smallint |  | Is the default? |
| `AKTIF` | smallint |  | Is active? (1 active, 0 inactive) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLSALONKODU` | [`OTEL_SALON`](#otel_salon) | matches BLKODU |

## OTEL_SALON_ILETISIM

Hall contact details *

> This table was seen in only one source; check its name and fields in your installation.

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `BLSALONKODU` | bigint |  | Number of the linked record (`OTEL_SALON.BLKODU`) |
| `NUMARA` | varchar | 30 | Number |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLSALONKODU` | [`OTEL_SALON`](#otel_salon) | matches BLKODU |

## OTEL_SANTRAL

Switchboard call records *

> This table was seen in only one source; check its name and fields in your installation.

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `TIPI` | varchar | 5 | Type |
| `BASLAMA_ZAMANI` | timestamp |  | Start time |
| `BITIS_ZAMANI` | timestamp |  | End time |
| `NUMARA` | varchar | 20 | Number |
| `BLREZERVASYONKODU` | bigint |  | Number of the linked record (`OTEL_REZERVASYON.BLKODU`) |
| `KAYDEDEN` | varchar | 20 | User who created the record |
| `ISLENDI` | smallint |  | Has it been processed? |
| `SUBE_KODU` | varchar | 30 | Branch code |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLREZERVASYONKODU` | [`OTEL_REZERVASYON`](#otel_rezervasyon) | matches BLKODU |

## OTEL_SERVIS

Hotel shuttle (transfer) records *

> This table was seen in only one source; check its name and fields in your installation.

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `ISLEM` | bigint |  | Transaction |
| `SAYI` | integer |  | Count |
| `CIKIS_TARIHI` | timestamp |  | Exit date |
| `DONUS_TARIHI` | timestamp |  | Return date |
| `ACIKLAMA` | varchar | 500 | Description |
| `OZELKODU1` | varchar | 30 | Special code 1 |
| `OZELKODU2` | varchar | 30 | Special code 2 |
| `OZELKODU3` | varchar | 30 | Special code 3 |
| `SUBE_KODU` | varchar | 20 | Branch code |

## OTEL_SIKAYET

Complaints *

> This table was seen in only one source; check its name and fields in your installation.

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `ODAADI` | varchar | 50 | Room name |
| `KONU` | varchar | 50 | Subject |
| `ACIKLAMA` | varchar | 200 | Description |
| `ONCELIK` | smallint |  | Priority |
| `BILDIREN` | varchar | 50 | Person who reported it |
| `TARIH` | timestamp |  | Date |
| `DURUMU` | smallint |  | Status |
| `ONAYLAYAN` | varchar | 50 | Approver |
| `OZELKODU1` | varchar | 30 | Special code 1 |
| `OZELKODU2` | varchar | 30 | Special code 2 |
| `OZELKODU3` | varchar | 30 | Special code 3 |
| `SUBE_KODU` | varchar | 30 | Branch code |

## OTEL_UYANDIRMA

Wake-up calls *

> This table was seen in only one source; check its name and fields in your installation.

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `ODAADI` | varchar | 25 | Room name |
| `AKTIF` | smallint |  | Is active? (1 active, 0 inactive) |
| `ADI_SOYADI` | varchar | 101 | Full name |
| `ACIKLAMA` | varchar | 50 | Description |
| `DAHILI_TEL` | varchar | 15 | Extension number |
| `SUBE_KODU` | varchar | 30 | Branch code |

## OTEL_YEMEK_HIZMET

Meal service records *

> This table was seen in only one source; check its name and fields in your installation.

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `KISI_SAYISI` | integer |  | Number of people |
| `HIZMET_TARIHI` | timestamp |  | Service date |
| `HIZMET` | varchar | 50 | Service |
| `SUBE_KODU` | varchar | 30 | Branch code |

## OTEL_LOG

Hotel transaction log *

> This table was seen in only one source; check its name and fields in your installation.

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `KAYIT_TARIHI` | timestamp |  | Creation time |
| `ISLEM_YAPAN_KULLANICI` | varchar | 50 | User who did it |
| `ISLEM_TURU` | smallint |  | Transaction type |
| `BILGI` | blob |  | Information |
| `TABLO` | varchar | 50 | Table |
| `SUBE_KODU` | varchar | 30 | Branch code |
| `ODA_ADI` | varchar | 25 | Room name |
| `ESKI_ODA_ADI` | varchar | 25 | Old room name |
