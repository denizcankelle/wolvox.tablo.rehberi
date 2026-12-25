# Hotel

[← Home](../README.md) · [Türkçe](../../moduller/18-otel.md) · 66 tables

| Table | Description |
|---|---|
| [`OTEL_REZERVASYON`](#otel_rezervasyon) | Reservations |
| [`OTEL_REZERVASYON_ODA`](#otel_rezervasyon_oda) | Rooms of a reservation |
| [`OTEL_REZERVASYON_MUSTERI`](#otel_rezervasyon_musteri) | Guests of a reservation |
| [`OTEL_REZERVASYON_EXTRAINDIRIM`](#otel_rezervasyon_extraindirim) | Extra charges and discounts of a reservation |
| [`OTEL_GRUP_REZERVASYON`](#otel_grup_rezervasyon) | Group reservations |
| [`OTEL_ONLINE_RZV`](#otel_online_rzv) | Online reservations |
| [`OTEL_MUSTERI`](#otel_musteri) | Hotel guests |
| [`OTEL_ODA`](#otel_oda) | Rooms |
| [`OTEL_ODAUCRETHR`](#otel_odaucrethr) | Room charge movements |
| [`OTEL_FOLIOHR`](#otel_foliohr) | Folio movements |
| [`OTEL_FOLIO_FIS`](#otel_folio_fis) | Folio slips |
| [`OTEL_HARCAMA`](#otel_harcama) | Guest spending slips |
| [`OTEL_HARCAMAHR`](#otel_harcamahr) | Lines of a guest spending slip |
| [`OTEL_ACENTA`](#otel_acenta) | Travel agencies |
| [`OTEL_ACENTA_KONTENJAN`](#otel_acenta_kontenjan) | Agency allotments |
| [`OTEL_ACENTA_STOPSALE`](#otel_acenta_stopsale) | Agency stop sales |
| [`OTEL_AKSIYON`](#otel_aksiyon) | Special offer definitions |
| [`OTEL_BLOKAJ`](#otel_blokaj) | Room blocks |
| [`OTEL_BLOKAJHR`](#otel_blokajhr) | Lines of a room block |
| [`OTEL_BLOKAJ_ODA`](#otel_blokaj_oda) | Rooms in a block |
| [`OTEL_DONEM`](#otel_donem) | Price periods |
| [`OTEL_DONEM_UCRET`](#otel_donem_ucret) | Room rates of a period |
| [`OTEL_DONEM_PAN_FARK`](#otel_donem_pan_fark) | Board type differences of a period |
| [`OTEL_DONEM_EXTRA_INDIRIM`](#otel_donem_extra_indirim) | Extra charges and discounts of a period |
| [`OTEL_EXTRA_INDIRIM`](#otel_extra_indirim) | Extra charge and discount definitions |
| [`OTEL_TARIFE`](#otel_tarife) | Room tariffs |
| [`OTEL_TARIFE_MUSTERI`](#otel_tarife_musteri) | Customers of a tariff |
| [`OTEL_PANSIYON_KONSEPT`](#otel_pansiyon_konsept) | Board and concept definitions |
| [`OTEL_PANSIYON_KONSEPT_STOK`](#otel_pansiyon_konsept_stok) | Items included in a concept |
| [`OTEL_HESAP_DEPARTMAN`](#otel_hesap_departman) | Account departments |
| [`OTEL_DOVIZ_HAREKET`](#otel_doviz_hareket) | Hotel currency exchange transactions |
| [`OTEL_ENVANTER`](#otel_envanter) | Room inventory (minibar and so on) |
| [`OTEL_ENVANTER_FIYAT`](#otel_envanter_fiyat) | Inventory prices |
| [`OTEL_ENVANTER_HAREKET`](#otel_envanter_hareket) | Inventory movements |
| [`OTEL_ETKINLIK`](#otel_etkinlik) | Events |
| [`OTEL_GOREVLER`](#otel_gorevler) | Task definitions |
| [`OTEL_GOREVHR`](#otel_gorevhr) | Task movements |
| [`OTEL_GOREV_ATAMA`](#otel_gorev_atama) | Task assignments |
| [`OTEL_GOREV_SABLON`](#otel_gorev_sablon) | Task templates |
| [`OTEL_KAPIKILIT`](#otel_kapikilit) | Door lock records |
| [`OTEL_KAYIP_ESYA`](#otel_kayip_esya) | Lost property records |
| [`OTEL_KIMBIL`](#otel_kimbil) | Identity notification slips |
| [`OTEL_KIMBILHR`](#otel_kimbilhr) | Lines of an identity notification |
| [`OTEL_MESAJ`](#otel_mesaj) | Guest messages |
| [`OTEL_PERSONEL`](#otel_personel) | Hotel staff |
| [`OTEL_SALON`](#otel_salon) | Halls |
| [`OTEL_SALONHR`](#otel_salonhr) | Hall usage movements |
| [`OTEL_SALON_BAKIM`](#otel_salon_bakim) | Hall maintenance records |
| [`OTEL_SALON_DUZEN`](#otel_salon_duzen) | Hall layouts |
| [`OTEL_SALON_FIYAT`](#otel_salon_fiyat) | Hall prices |
| [`OTEL_SALON_ILETISIM`](#otel_salon_iletisim) | Hall contact details |
| [`OTEL_SANTRAL`](#otel_santral) | Switchboard call records |
| [`OTEL_SERVIS`](#otel_servis) | Hotel shuttle (transfer) records |
| [`OTEL_SIKAYET`](#otel_sikayet) | Complaints |
| [`OTEL_UYANDIRMA`](#otel_uyandirma) | Wake-up calls |
| [`OTEL_YEMEK_HIZMET`](#otel_yemek_hizmet) | Meal service records |
| [`OTEL_LOG`](#otel_log) | Hotel transaction log |
| [`OTEL_AYAR`](#otel_ayar) | Hotel settings |
| [`OTEL_VARSAYILAN`](#otel_varsayilan) | Default cash box, bank and customer for the hotel |
| [`OTEL_GENEL`](#otel_genel) | General hotel definitions such as board types, colours and tasks |
| [`OTEL_AKBS`](#otel_akbs) | Guest notifications sent to AKBS |
| [`OTEL_ADISYONHR`](#otel_adisyonhr) | Links between reservations and restaurant checks |
| [`OTEL_DEPHABER_HR`](#otel_dephaber_hr) | Messages between departments |
| [`OTEL_DEPHABER_TANIM`](#otel_dephaber_tanim) | Department messaging settings |
| [`OTEL_KONUMLANDIRICI`](#otel_konumlandirici) | Location records of a reservation |
| [`OTEL_SANTRAL_AYAR`](#otel_santral_ayar) | Hotel switchboard settings |

## OTEL_REZERVASYON

Reservations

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
| `VOUCHER` | varchar | 30 | Voucher number |
| `BLMUSTERIFATURAKODU` | bigint |  | Number of the record used for the customer invoice |
| `BLACENTAFATURAKODU` | bigint |  | Number of the record used for the agency invoice |
| `BLGRUPKODU` | bigint |  | Number of the linked group record |
| `BLMUSTERIFATURAKODU2` | bigint |  | Number of the record used for the second customer invoice |
| `BLMALISFATURAKODU` | bigint |  | Number of the record used for the invoice of the financially responsible party |
| `REZERVASYONUYAPTIRAN` | varchar | 50 | Who made the reservation |
| `REZERVASYONUYAPTIRANTEL` | varchar | 20 | Phone of the person who made the reservation |
| `BLMALISORUMLUKODU` | bigint |  | Record number of the financially responsible party |
| `SORUMLULUKKAPSAMI` | smallint |  | Scope of the financial responsibility |
| `KOMISYON_EKSTRA` | double precision |  | Commission on extras |
| `KOMISYON_KAPSAM` | smallint |  | Scope of the commission |
| `RZVTIPI` | smallint |  | Reservation type |
| `PESIN_BLMUSTERIKODU` | bigint |  | Number of the linked record (`OTEL_MUSTERI.BLKODU`) |
| `BAG_REZKODU` | bigint |  | Number of the linked reservation |
| `BAG_ENT_KODU` | bigint |  | Code of the linked integration |
| `BAG_HESAP_KODU` | blob |  | Codes of the linked accounts |
| `BAG_ENT_ADI` | varchar | 30 | Name of the linked integration |
| `HARCAMA_BLKODLARI` | blob |  | Numbers of the expense records |
| `REZERVE_TARIHI` | timestamp |  | Time it was reserved |
| `BLPAZARKODU` | bigint |  | Number of the market definition |
| `BLKAYNAKKODU` | bigint |  | Number of the source definition |
| `BLULKEKODU` | bigint |  | Number of the country definition |
| `OLDCIKISTARIHI` | timestamp |  | Previous check-out date |
| `BLAKSIYONKODU` | bigint |  | Number of the linked record (`OTEL_AKSIYON.BLKODU`) |
| `BLREZTRSFKODU` | bigint |  | Number of the transferred reservation |
| `REZTRSFTURU` | smallint |  | Reservation transfer type |
| `HISTORY` | blob |  | History |
| `BLODASAHIBIKODU` | bigint |  | Number of the linked record (`OTEL_MUSTERI.BLKODU`) |
| `BLPROFORMAFTKODU` | bigint |  | Record number of the proforma invoice |
| `BLKOMISYONHRKODU` | bigint |  | Number of the commission transaction |
| `REZ_HATIRLATMA_ZAMANI` | timestamp |  | Reservation reminder time |
| `BLKNKSEKLI` | bigint |  | Number of the stay type definition |
| `BLREZTIPI` | bigint |  | Number of the reservation type definition |
| `KONTRAT_NOTU` | varchar | 1000 | Contract note |
| `AHESAPODA` | smallint |  | Open account room option |
| `ODATIPLERI` | blob |  | Room types |
| `OPSURE` | smallint |  | Option period |
| `OPSURE_UYARI` | smallint |  | Option period alert |
| `ONLRZV` | smallint |  | Online reservation option |
| `RZV_SMS_DURUM` | smallint |  | Reservation SMS status |
| `MAKBUZ` | varchar | 30 | Receipt number |
| `BLODASIZHESAPKODU` | integer |  | Number of the account without a room |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLACENTAKODU` | [`OTEL_ACENTA`](#otel_acenta) | matches BLKODU |
| `BLTARIFEKODU` | [`OTEL_TARIFE`](#otel_tarife) | matches BLKODU |
| `BLBLOKAJKODU` | [`OTEL_BLOKAJ`](#otel_blokaj) | matches BLKODU |
| `BLODAKODU` | [`OTEL_ODA`](#otel_oda) | matches BLKODU |
| `PESIN_BLMUSTERIKODU` | [`OTEL_MUSTERI`](#otel_musteri) | matches BLKODU * |
| `BLAKSIYONKODU` | [`OTEL_AKSIYON`](#otel_aksiyon) | matches BLKODU * |
| `BLODASAHIBIKODU` | [`OTEL_MUSTERI`](#otel_musteri) | matches BLKODU * |

## OTEL_REZERVASYON_ODA

Rooms of a reservation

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

Guests of a reservation

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `BLREZERVASYONKODU` | bigint |  | Number of the linked record (`OTEL_REZERVASYON.BLKODU`) |
| `BLODAKODU` | bigint |  | Number of the linked record (`OTEL_ODA.BLKODU`) |
| `GIRISTARIHI` | timestamp |  | Entry date |
| `CIKISTARIHI` | timestamp |  | Exit date |
| `BLMUSTERIKODU` | bigint |  | Number of the linked record (`OTEL_MUSTERI.BLKODU`) |
| `CHECK_OUT` | smallint |  | Whether the guest checked out |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLREZERVASYONKODU` | [`OTEL_REZERVASYON`](#otel_rezervasyon) | matches BLKODU |
| `BLODAKODU` | [`OTEL_ODA`](#otel_oda) | matches BLKODU |
| `BLMUSTERIKODU` | [`OTEL_MUSTERI`](#otel_musteri) | matches BLKODU * |

## OTEL_REZERVASYON_EXTRAINDIRIM

Extra charges and discounts of a reservation

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `BLREZERVASYONKODU` | bigint |  | Number of the linked record (`OTEL_REZERVASYON.BLKODU`) |
| `BLTANIMKODU` | bigint |  | Number of the linked record (`OTEL_EXTRA_INDIRIM.BLKODU`) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLREZERVASYONKODU` | [`OTEL_REZERVASYON`](#otel_rezervasyon) | matches BLKODU |
| `BLTANIMKODU` | [`OTEL_EXTRA_INDIRIM`](#otel_extra_indirim) | matches BLKODU * |

## OTEL_GRUP_REZERVASYON

Group reservations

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
| `GRUPADI` | varchar | 50 | Group name |
| `STDUYRUK` | varchar | 20 | Default nationality |
| `STDPANSIYON` | smallint |  | Default board type |
| `BLACENTAFATURAKODU` | bigint |  | Number of the record used for the agency invoice |
| `CHECKINMESAJI` | varchar | 250 | Check-in message |
| `CHECKOUTMESAJI` | varchar | 250 | Check-out message |
| `BLULKEKODU` | bigint |  | Number of the country definition |
| `BLPAZARKODU` | bigint |  | Number of the market definition |
| `BLKAYNAKKODU` | bigint |  | Number of the source definition |
| `BLKNKSEKLI` | bigint |  | Number of the stay type definition |
| `BLMALISORUMLUKODU` | bigint |  | Record number of the financially responsible party |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLACENTAKODU` | [`OTEL_ACENTA`](#otel_acenta) | matches BLKODU |
| `BLTARIFEKODU` | [`OTEL_TARIFE`](#otel_tarife) | matches BLKODU |

## OTEL_ONLINE_RZV

Online reservations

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

Hotel guests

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
| `ADI_SOYADI` | varchar | 101 | Full name |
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
| `HITAP` | varchar | 50 | Form of address |
| `EVTEL` | varchar | 20 | Home phone |
| `FAX` | varchar | 15 | Fax |
| `ISADRESI` | varchar | 250 | Work address |
| `TCKIMLIKNO` | varchar | 11 | National ID number |
| `BABAADI` | varchar | 20 | Father's name |
| `ANAADI` | varchar | 20 | Mother's name |
| `DOGUMYERI` | varchar | 20 | Place of birth |
| `DOGUMTARIHI` | timestamp |  | Date of birth |
| `HUVIYETNO` | varchar | 20 | Identity document number |
| `HUVIYETTURU` | varchar | 15 | Identity document type |
| `MEDENIHALI` | smallint |  | Marital status |
| `DINI` | varchar | 10 | Religion |
| `CILTNO` | varchar | 10 | Civil registry volume number |
| `AILESIRANO` | varchar | 10 | Civil registry family number |
| `SIRANO` | varchar | 10 | Civil registry line number |
| `NUFUSDAIRESI` | varchar | 20 | Registry office that issued the ID |
| `VERILISNEDENI` | varchar | 10 | Reason the ID was issued |
| `MAHKOY` | varchar | 20 | Neighbourhood or village |
| `ARACPLAKA` | varchar | 10 | Vehicle plate |
| `SMSGONDER` | smallint |  | Option to send SMS |
| `VERILISTARIHI` | timestamp |  | Date the ID was issued |
| `MUSTERI_EDIT` | smallint |  | Option to edit the customer record |
| `KREDIKARTNO` | varchar | 30 | Credit card number |
| `KREDIKARTAY` | varchar | 2 | Credit card expiry month |
| `KREDIKARTYIL` | varchar | 2 | Credit card expiry year |
| `KREDIKARTCVC` | varchar | 10 | Credit card security code |
| `KALE_KILIT_KARTI` | varchar | 20 | Kale lock card |
| `EVLILIK_TARIHI` | timestamp |  | Wedding date |
| `KARTGUNCELLE` | bigint |  | Card update data |
| `SORUNLU` | smallint |  | Problem customer option |
| `SORUNLUACIKLAMA` | varchar | 150 | Description of the problem |
| `BLMALISORUMLUKODU` | bigint |  | Record number of the financially responsible party |
| `HES_KODU` | varchar | 12 | HES health code |
| `EFATURA_ADR_ID` | varchar | 10 | e-Invoice address number |
| `BRASSCO_KILIT_KARTI` | varchar | 20 | Brassco lock card |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLCRKODU` | [`CARI`](04-cari.md#cari) | matches BLKODU |

## OTEL_ODA

Rooms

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
| `KAPASITEHARICI` | smallint |  | Room outside capacity option |
| `TEMIZLIK_ISTE` | smallint |  | Whether cleaning was requested |
| `SORUMLUPER` | blob |  | Responsible staff |
| `HOUSE_KEEPING_DURUMU` | smallint |  | Housekeeping status |
| `ODAOZELLIKLER` | blob |  | Room features |

## OTEL_ODAUCRETHR

Room charge movements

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
| `BLDONEMKODU` | bigint |  | Number of the linked record (`OTEL_DONEM.BLKODU`) |
| `BLAKSIYONKODU` | bigint |  | Number of the linked record (`OTEL_AKSIYON.BLKODU`) |
| `BURUT_TUTAR` | double precision |  | Gross amount |
| `BLKNKSEKLI` | bigint |  | Number of the stay type definition |
| `ACIKHESAP` | smallint |  | Open account option |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLREZERVASYONKODU` | [`OTEL_REZERVASYON`](#otel_rezervasyon) | matches BLKODU |
| `BLODAKODU` | [`OTEL_ODA`](#otel_oda) | matches BLKODU |
| `BLDONEMKODU` | [`OTEL_DONEM`](#otel_donem) | matches BLKODU * |
| `BLAKSIYONKODU` | [`OTEL_AKSIYON`](#otel_aksiyon) | matches BLKODU * |

## OTEL_FOLIOHR

Folio movements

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
| `BLADISYONKODU` | bigint |  | Number of the linked record (`ADISYONFIS.BLKODU`) |
| `HRSAHIBI` | bigint |  | Owner of the transaction |
| `HESAPTARIHI` | timestamp |  | Account date |
| `DUZELTILENHESAP` | double precision |  | Corrected account |
| `KDV_ORANI_FLT` | double precision |  | VAT rate |
| `PESIN_FOLIO` | smallint |  | Prepaid folio option |
| `BLENVANTERHRKODU` | bigint |  | Number of the linked record (`OTEL_ENVANTER_HAREKET.BLKODU`) |
| `OLDREZKODU` | bigint |  | Number of the linked record (`OTEL_REZERVASYON.BLKODU`) |
| `YONLENDIRME_KAPALI` | smallint |  | Whether routing is off |
| `IC_ENTEGRASYON` | varchar | 30 | Internal integration data |
| `SISTEM_ACIKLAMA` | varchar | 500 | System note |
| `BLOUHRKODU` | bigint |  | Number of the linked record (`OTEL_ODAUCRETHR.BLKODU`) |
| `CALC_HRSAHIBIKODU` | bigint |  | Owner of the transaction (computed field) |
| `SILINDI_ACIKLAMA` | varchar | 500 | Deletion note |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLREZERVASYONKODU` | [`OTEL_REZERVASYON`](#otel_rezervasyon) | matches BLKODU |
| `BLFTKODU` | [`FATURA`](06-fatura.md#fatura) | matches BLKODU |
| `BLCHKODU` | [`CARIHR`](04-cari.md#carihr) | matches BLKODU |
| `BLADISYONKODU` | [`ADISYONFIS`](17-restoran.md#adisyonfis) | matches BLKODU * |
| `BLENVANTERHRKODU` | [`OTEL_ENVANTER_HAREKET`](#otel_envanter_hareket) | matches BLKODU * |
| `OLDREZKODU` | [`OTEL_REZERVASYON`](#otel_rezervasyon) | matches BLKODU * |
| `BLOUHRKODU` | [`OTEL_ODAUCRETHR`](#otel_odaucrethr) | matches BLKODU * |

## OTEL_FOLIO_FIS

Folio slips

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `BLREZERVASYONKODU` | bigint |  | Number of the linked record (`OTEL_REZERVASYON.BLKODU`) |
| `KODU` | integer |  | Code |
| `BLFOLIOHRFISKODU` | smallint |  | Slip number of the folio transaction |
| `BLFOLIOHRKODU` | bigint |  | Number of the linked record (`OTEL_FOLIOHR.BLKODU`) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLREZERVASYONKODU` | [`OTEL_REZERVASYON`](#otel_rezervasyon) | matches BLKODU |
| `BLFOLIOHRKODU` | [`OTEL_FOLIOHR`](#otel_foliohr) | matches BLKODU * |

## OTEL_HARCAMA

Guest spending slips

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `TANIM` | varchar | 30 | Definition |
| `TUTAR` | double precision |  | Amount |
| `SUBE_KODU` | varchar | 30 | Branch code |
| `AKTIF` | smallint |  | Is active? (1 active, 0 inactive) |
| `BLHESDEPKODU` | bigint |  | Number of the linked record (`OTEL_HESAP_DEPARTMAN.BLKODU`) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLHESDEPKODU` | [`OTEL_HESAP_DEPARTMAN`](#otel_hesap_departman) | matches BLKODU * |

## OTEL_HARCAMAHR

Lines of a guest spending slip

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `BLREZERVASYONKODU` | bigint |  | Number of the linked record (`OTEL_REZERVASYON.BLKODU`) |
| `TARIH` | timestamp |  | Date |
| `BLHARCAMAKODU` | bigint |  | Number of the linked record (`OTEL_HARCAMA.BLKODU`) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLREZERVASYONKODU` | [`OTEL_REZERVASYON`](#otel_rezervasyon) | matches BLKODU |
| `BLHARCAMAKODU` | [`OTEL_HARCAMA`](#otel_harcama) | matches BLKODU * |

## OTEL_ACENTA

Travel agencies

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
| `KISA_ADI` | varchar | 100 | Short name |
| `ACENTAAKTIF` | smallint |  | Whether the agency is active |
| `KOMISYONKULLAN` | smallint |  | Option to use commission |
| `KOMISYONKAPSAM` | smallint |  | Scope of the commission |
| `ODAKOMISYONORAN` | double precision |  | Room commission rate |
| `EKSTRAKOMISYONORAN` | double precision |  | Extras commission rate |
| `BLPAZARKODU` | bigint |  | Number of the market definition |
| `BLMARKETKODU` | bigint |  | Number of the market segment definition |
| `ACENTAKODU` | varchar | 30 | Agency code |
| `EFATURA_ADR_ID` | varchar | 10 | e-Invoice address number |
| `RENK_BEKLEME` | integer |  | Colour of pending reservations |
| `RENK_KONAKLAYAN` | integer |  | Colour of guests in house |
| `RENK_AYRILAN` | integer |  | Colour of departed guests |
| `RENK_IPTAL` | integer |  | Colour of cancelled reservations |
| `RENK_NOSHOW` | integer |  | Colour of no-shows |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLCRKODU` | [`CARI`](04-cari.md#cari) | matches BLKODU |

## OTEL_ACENTA_KONTENJAN

Agency allotments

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
| `GARANTIODA` | integer |  | Number of guaranteed rooms |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLACENTAKODU` | [`OTEL_ACENTA`](#otel_acenta) | matches BLKODU |

## OTEL_ACENTA_STOPSALE

Agency stop sales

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

Special offer definitions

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
| `BLODATIPIKODLARI` | blob |  | Numbers of the room types |
| `UYGULAMA_ONAYI` | smallint |  | Approval to apply |
| `REZ_BASLANGIC` | timestamp |  | Reservation start |
| `REZ_BITIS` | timestamp |  | Reservation end |
| `IND_UYGULAMA` | smallint |  | How the discount is applied |
| `KAL1` | integer |  | Nights stayed in rule 1 |
| `KAL2` | integer |  | Nights stayed in rule 2 |
| `KAL3` | integer |  | Nights stayed in rule 3 |
| `KAL4` | integer |  | Nights stayed in rule 4 |
| `ODE1` | integer |  | Nights paid in rule 1 |
| `ODE2` | integer |  | Nights paid in rule 2 |
| `ODE3` | integer |  | Nights paid in rule 3 |
| `ODE4` | integer |  | Nights paid in rule 4 |
| `KIRILMADA` | smallint |  | Option to apply on a split |
| `TAM_ESLESEN` | smallint |  | Exact match option |
| `IND_ISL_TUR` | smallint |  | Discount transaction kind |
| `IND_ISL_TIP` | smallint |  | Discount transaction type |
| `IND_GUN` | integer |  | Discount days |
| `ISL_TARIHI` | smallint |  | Transaction date option |
| `BLDONEMKODU` | bigint |  | Number of the linked record (`OTEL_DONEM.BLKODU`) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLACENTAKODU` | [`OTEL_ACENTA`](#otel_acenta) | matches BLKODU |
| `BLDONEMKODU` | [`OTEL_DONEM`](#otel_donem) | matches BLKODU * |

## OTEL_BLOKAJ

Room blocks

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
| `BLMUSTERIKODU` | bigint |  | Number of the linked record (`OTEL_MUSTERI.BLKODU`) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLMUSTERIKODU` | [`OTEL_MUSTERI`](#otel_musteri) | matches BLKODU * |

## OTEL_BLOKAJHR

Lines of a room block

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

Rooms in a block

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `BLBLOKAJKODU` | bigint |  | Number of the linked record (`OTEL_BLOKAJ.BLKODU`) |
| `BLODAKODU` | bigint |  | Number of the linked record (`OTEL_ODA.BLKODU`) |
| `BLBLOKAJHRKODU` | bigint |  | Number of the linked record (`OTEL_BLOKAJHR.BLKODU`) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLBLOKAJKODU` | [`OTEL_BLOKAJ`](#otel_blokaj) | matches BLKODU |
| `BLODAKODU` | [`OTEL_ODA`](#otel_oda) | matches BLKODU |
| `BLBLOKAJHRKODU` | [`OTEL_BLOKAJHR`](#otel_blokajhr) | matches BLKODU * |

## OTEL_DONEM

Price periods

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
| `GECEKLIKUCRET_SNG` | double precision |  | Nightly rate, single room |
| `GECEKLIKUCRET_DBL` | double precision |  | Nightly rate, double room |
| `GECEKLIKUCRET_TRP` | double precision |  | Nightly rate, triple room |
| `GECEKLIKUCRET_QUAD` | double precision |  | Nightly rate, quadruple room |
| `GECEKLIKUCRET_EKYATAK` | double precision |  | Nightly rate, extra bed |
| `KISIBASI_ODA` | smallint |  | Per person or per room option |
| `FARK_BB` | double precision |  | Board difference: bed and breakfast |
| `FARK_HB` | double precision |  | Board difference: half board |
| `FARK_FB` | double precision |  | Board difference: full board |
| `FARK_AI` | double precision |  | Board difference: all inclusive |
| `FARK_UAI` | double precision |  | Board difference: ultra all inclusive |
| `FARK_DIGER` | double precision |  | Board difference: other board |
| `FARK_C1_BB` | double precision |  | Board difference: child 1, bed and breakfast |
| `FARK_C1_HB` | double precision |  | Board difference: child 1, half board |
| `FARK_C1_FB` | double precision |  | Board difference: child 1, full board |
| `FARK_C1_AI` | double precision |  | Board difference: child 1, all inclusive |
| `FARK_C1_UAI` | double precision |  | Board difference: child 1, ultra all inclusive |
| `FARK_C1_DIGER` | double precision |  | Board difference: child 1, other board |
| `FARK_C2_BB` | double precision |  | Board difference: child 2, bed and breakfast |
| `FARK_C2_HB` | double precision |  | Board difference: child 2, half board |
| `FARK_C2_FB` | double precision |  | Board difference: child 2, full board |
| `FARK_C2_AI` | double precision |  | Board difference: child 2, all inclusive |
| `FARK_C2_UAI` | double precision |  | Board difference: child 2, ultra all inclusive |
| `FARK_C2_DIGER` | double precision |  | Board difference: child 2, other board |
| `FARK_C3_BB` | double precision |  | Board difference: child 3, bed and breakfast |
| `FARK_C3_HB` | double precision |  | Board difference: child 3, half board |
| `FARK_C3_FB` | double precision |  | Board difference: child 3, full board |
| `FARK_C3_AI` | double precision |  | Board difference: child 3, all inclusive |
| `FARK_C3_UAI` | double precision |  | Board difference: child 3, ultra all inclusive |
| `FARK_C3_DIGER` | double precision |  | Board difference: child 3, other board |
| `REZ_BASLANGIC` | timestamp |  | Reservation start |
| `REZ_BITIS` | timestamp |  | Reservation end |
| `BLERRZDONEMI` | bigint |  | Number of the early booking period |
| `KONTRATNO` | varchar | 100 | Contract number |
| `GIRIS_GUNLERI` | blob |  | Days when check-in is allowed |
| `CIKIS_GUNLERI` | blob |  | Days when check-out is allowed |
| `KONAKLAMA_GUNLERI` | blob |  | Stay days |
| `KDV_EKLE` | smallint |  | Option to add VAT |
| `KONTRAT_NOTU` | varchar | 1000 | Contract note |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLTARIFEKODU` | [`OTEL_TARIFE`](#otel_tarife) | matches BLKODU |

## OTEL_DONEM_UCRET

Room rates of a period

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `KISI` | integer |  | Person |
| `UCRET` | double precision |  | Fee |
| `BLDONEMKODU` | bigint |  | Number of the linked record (`OTEL_DONEM.BLKODU`) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLDONEMKODU` | [`OTEL_DONEM`](#otel_donem) | matches BLKODU * |

## OTEL_DONEM_PAN_FARK

Board type differences of a period

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `YETISKIN` | double precision |  | Adult |
| `COCUK1` | double precision |  | Child 1 |
| `COCUK2` | double precision |  | Child 2 |
| `COCUK3` | double precision |  | Child 3 |
| `BLDONEMKODU` | bigint |  | Number of the linked record (`OTEL_DONEM.BLKODU`) |
| `BLPANKODU` | bigint |  | Number of the linked record (`OTEL_PANSIYON_KONSEPT.BLKODU`) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLDONEMKODU` | [`OTEL_DONEM`](#otel_donem) | matches BLKODU * |
| `BLPANKODU` | [`OTEL_PANSIYON_KONSEPT`](#otel_pansiyon_konsept) | matches BLKODU * |

## OTEL_DONEM_EXTRA_INDIRIM

Extra charges and discounts of a period

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `DEGER` | double precision |  | Value |
| `BLDONEMKODU` | bigint |  | Number of the linked record (`OTEL_DONEM.BLKODU`) |
| `BLEXTRAINDIRIMKODU` | bigint |  | Number of the linked record (`OTEL_EXTRA_INDIRIM.BLKODU`) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLDONEMKODU` | [`OTEL_DONEM`](#otel_donem) | matches BLKODU * |
| `BLEXTRAINDIRIMKODU` | [`OTEL_EXTRA_INDIRIM`](#otel_extra_indirim) | matches BLKODU * |

## OTEL_EXTRA_INDIRIM

Extra charge and discount definitions

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `TANIMI` | varchar | 50 | Definition |
| `TUTAR_YUZDE` | smallint |  | Amount percentage |
| `KISI_ODA` | smallint |  | People per room |
| `SUBE_KODU` | varchar | 30 | Branch code |
| `EXTRA_INDIRIM` | smallint |  | Whether it is an extra charge or a discount |

## OTEL_TARIFE

Room tariffs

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
| `KPB_DVZ` | smallint |  | Main or foreign currency choice |
| `KURHESAPGUNU` | smallint |  | Day the exchange rate is taken |
| `DONEMFIYAT` | smallint |  | Period price option |
| `SOZLESMETARIHI` | timestamp |  | Agreement date |
| `STDPANSIYON` | integer |  | Default board type |
| `CHECKINSAAT` | timestamp |  | Check-in time |
| `CHECKOUTSAAT` | timestamp |  | Check-out time |
| `OTEL_YETKILI` | varchar | 101 | Hotel representative |
| `RELEASEDAY` | integer |  | Release days |
| `MAKSIMUMNOSHOW` | integer |  | Maximum no-shows |
| `ORTAK_KULLANIM` | smallint |  | Shared use option |
| `BLFTACENTAKODU` | bigint |  | Number of the linked record (`OTEL_ACENTA.BLKODU`) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLACENTAKODU` | [`OTEL_ACENTA`](#otel_acenta) | matches BLKODU |
| `BLFTACENTAKODU` | [`OTEL_ACENTA`](#otel_acenta) | matches BLKODU * |

## OTEL_TARIFE_MUSTERI

Customers of a tariff

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `BLTARIFEKODU` | bigint |  | Number of the linked record (`OTEL_TARIFE.BLKODU`) |
| `BLMUSTERIKODU` | bigint |  | Number of the linked record (`OTEL_MUSTERI.BLKODU`) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLTARIFEKODU` | [`OTEL_TARIFE`](#otel_tarife) | matches BLKODU |
| `BLMUSTERIKODU` | [`OTEL_MUSTERI`](#otel_musteri) | matches BLKODU * |

## OTEL_PANSIYON_KONSEPT

Board and concept definitions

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
| `INDIRIM_ARTIS` | smallint |  | Whether it is a discount or an increase |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLREZERVASYONKODU` | [`OTEL_REZERVASYON`](#otel_rezervasyon) | matches BLKODU |

## OTEL_PANSIYON_KONSEPT_STOK

Items included in a concept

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
| `BLPKKODU` | bigint |  | Number of the linked record (`OTEL_PANSIYON_KONSEPT.BLKODU`) |
| `BLSTOKKODU` | bigint |  | Number of the linked record (`STOK.BLKODU`) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLSTOKKODU` | [`STOK`](01-stok-kart.md#stok) | matches BLKODU * |
| `BLPKKODU` | [`OTEL_PANSIYON_KONSEPT`](#otel_pansiyon_konsept) | matches BLKODU * |

## OTEL_HESAP_DEPARTMAN

Account departments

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
| `GMHESAPKODU` | varchar | 30 | General ledger account code |
| `ODEMETURU` | smallint |  | Payment type |
| `MUHTELIF_GELIR` | smallint |  | Miscellaneous income option |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLBNHSKODU` | [`BANKA_HESAP`](10-kasa-banka.md#banka_hesap) | matches BLKODU |

## OTEL_DOVIZ_HAREKET

Hotel currency exchange transactions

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

Room inventory (minibar and so on)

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
| `BLBIRIMKODU` | bigint |  | Number of the responsible unit definition |
| `BLKATEGORIKODU` | bigint |  | Number of the category definition |
| `BLHESAPKODU` | bigint |  | Number of the linked record (`OTEL_HESAP_DEPARTMAN.BLKODU`) |
| `ADETI` | integer |  | Quantity |
| `HAZIRLANMA_ZAMANI` | integer |  | Preparation time |
| `TOPLANMA_ZAMANI` | integer |  | Clearing time |
| `REZERVASYON_ENVANTER` | smallint |  | Reservation inventory option |
| `ENVANTER_ADI` | varchar | 100 | Inventory item name |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLHESAPKODU` | [`OTEL_HESAP_DEPARTMAN`](#otel_hesap_departman) | matches BLKODU * |

## OTEL_ENVANTER_FIYAT

Inventory prices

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
| `BLFIYATGRUPKODU` | bigint |  | Number of the price group definition |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLENVANTERKODU` | [`OTEL_ENVANTER`](#otel_envanter) | matches BLKODU |

## OTEL_ENVANTER_HAREKET

Inventory movements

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
| `BLHESAPKODU` | bigint |  | Number of the linked record (`OTEL_HESAP_DEPARTMAN.BLKODU`) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLENVANTERKODU` | [`OTEL_ENVANTER`](#otel_envanter) | matches BLKODU |
| `BLHESAPKODU` | [`OTEL_HESAP_DEPARTMAN`](#otel_hesap_departman) | matches BLKODU * |

## OTEL_ETKINLIK

Events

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
| `HESAP_KODU` | blob |  | Account codes |
| `ETKINLIK_ADI` | varchar | 100 | Event name |
| `KAYDEDEN` | varchar | 20 | User who created the record |
| `DEGISTIREN` | varchar | 20 | User who last changed the record |
| `SUBE_KODU` | varchar | 30 | Branch code |
| `ACIKLAMA` | varchar | 500 | Description |
| `BLMUSKODU` | bigint |  | Number of the linked record (`OTEL_MUSTERI.BLKODU`) |
| `BLKONTAKMUSKODU` | bigint |  | Number of the linked record (`OTEL_MUSTERI.BLKODU`) |
| `BLPERKODU` | bigint |  | Number of the linked record (`OTEL_PERSONEL.BLKODU`) |
| `BLPAZAR_SGMKODU` | bigint |  | Number of the market segment definition |
| `BLKAYNAKKODU` | bigint |  | Number of the source definition |
| `BLSTATUSKODU` | bigint |  | Number of the status definition |
| `KATILIM_SAYISI` | integer |  | Number of participants |
| `OPSIYON_TARIHI` | timestamp |  | Option date |
| `KONTRAT_TARIHI` | timestamp |  | Contract date |
| `KESIN_TARIH` | timestamp |  | Confirmation date |
| `BLETKTIPKODU` | bigint |  | Number of the event type definition |
| `KONTROL_EDILDI` | smallint |  | Whether it was checked |
| `KONTRAT_NUMARASI` | varchar | 40 | Contract number |
| `TAMAMLANDI` | smallint |  | Whether it is complete |
| `BANKET_ADI_SOYADI` | varchar | 101 | Name of the banquet contact |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLACENTAKODU` | [`OTEL_ACENTA`](#otel_acenta) | matches BLKODU |
| `BLMUSKODU` | [`OTEL_MUSTERI`](#otel_musteri) | matches BLKODU * |
| `BLPERKODU` | [`OTEL_PERSONEL`](#otel_personel) | matches BLKODU * |
| `BLKONTAKMUSKODU` | [`OTEL_MUSTERI`](#otel_musteri) | matches BLKODU * |

## OTEL_GOREVLER

Task definitions

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `DURUM` | smallint |  | Status |
| `ACIKLAMA` | varchar | 100 | Description |
| `MAKSIMUM_KREDI` | double precision |  | Maximum credit |
| `BLGOREVATAMAKODU` | bigint |  | Number of the linked record (`OTEL_GOREV_ATAMA.BLKODU`) |
| `BLPERSONELKODU` | bigint |  | Number of the linked record (`OTEL_PERSONEL.BLKODU`) |
| `GOREVNO` | integer |  | Task number |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLGOREVATAMAKODU` | [`OTEL_GOREV_ATAMA`](#otel_gorev_atama) | matches BLKODU * |
| `BLPERSONELKODU` | [`OTEL_PERSONEL`](#otel_personel) | matches BLKODU * |

## OTEL_GOREVHR

Task movements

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
| `BLGOREVATAMAKODU` | bigint |  | Number of the linked record (`OTEL_GOREV_ATAMA.BLKODU`) |
| `BLGOREVKODU` | bigint |  | Number of the linked record (`OTEL_GOREVLER.BLKODU`) |
| `BLGOREVTANIMKODU` | integer |  | Number of the task definition |
| `GOREVTANIM` | varchar | 10 | Task definition |
| `BLOKELI` | smallint |  | Whether the room is blocked |
| `ARIZALI` | smallint |  | Whether it is out of order |
| `ARRIVAL` | smallint |  | Arrival status of the room |
| `STAYOVER` | smallint |  | Stayover status of the room |
| `REZ_CIKISTARIHI` | timestamp |  | Check-out date of the reservation |
| `REZ_DURUMU` | varchar | 20 | Reservation status |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLODAKODU` | [`OTEL_ODA`](#otel_oda) | matches BLKODU |
| `BLREZERVASYONKODU` | [`OTEL_REZERVASYON`](#otel_rezervasyon) | matches BLKODU |
| `BLGOREVATAMAKODU` | [`OTEL_GOREV_ATAMA`](#otel_gorev_atama) | matches BLKODU * |
| `BLGOREVKODU` | [`OTEL_GOREVLER`](#otel_gorevler) | matches BLKODU * |

## OTEL_GOREV_ATAMA

Task assignments

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `TARIHI` | timestamp |  | Date |
| `KAYDEDEN` | varchar | 20 | User who created the record |
| `KAYITTARIHI` | timestamp |  | Creation time |
| `OTOGOREV` | smallint |  | Automatic task option |

## OTEL_GOREV_SABLON

Task templates

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `ADI` | varchar | 50 | Name |
| `SABLON` | blob |  | Template content |

## OTEL_KAPIKILIT

Door lock records

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `DURUMU` | smallint |  | Status |
| `ENTEGRASYON` | varchar | 500 | Link to the module that created the movement |
| `BLREZKODU` | bigint |  | Number of the linked record (`OTEL_REZERVASYON.BLKODU`) |
| `KILIT_TUR` | smallint |  | Lock type |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLREZKODU` | [`OTEL_REZERVASYON`](#otel_rezervasyon) | matches BLKODU * |

## OTEL_KAYIP_ESYA

Lost property records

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
| `KAYIP_BULUNAN` | smallint |  | Whether it was lost or found |
| `ESYA` | varchar | 50 | Item |
| `MEKAN` | varchar | 200 | Place |
| `TESLIMALAN` | varchar | 50 | Who received it |
| `TESLIMTARIHI` | timestamp |  | Delivery date |

## OTEL_KIMBIL

Identity notification slips

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `TURU` | smallint |  | Type |
| `SUBE_KODU` | varchar | 30 | Branch code |
| `TESISKODU` | varchar | 25 | Facility code |
| `TESISPWD` | varchar | 25 | Facility password |

## OTEL_KIMBILHR

Lines of an identity notification

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `ISLEM_TARIHI` | timestamp |  | Transaction date |
| `SUBE_KODU` | varchar | 30 | Branch code |

## OTEL_MESAJ

Guest messages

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
| `BLRZKODU` | bigint |  | Number of the linked record (`OTEL_REZERVASYON.BLKODU`) |
| `MESAJYERI` | smallint |  | Where the message appears |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLRZKODU` | [`OTEL_REZERVASYON`](#otel_rezervasyon) | matches BLKODU * |

## OTEL_PERSONEL

Hotel staff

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
| `DAHILI` | varchar | 10 | Extension number |
| `CALISMA_PAZAR` | smallint |  | Works on Sunday option |
| `CALISMA_PAZARTESI` | smallint |  | Works on Monday option |
| `CALISMA_SALI` | smallint |  | Works on Tuesday option |
| `CALISMA_CARSAMBA` | smallint |  | Works on Wednesday option |
| `CALISMA_PERSEMBE` | smallint |  | Works on Thursday option |
| `CALISMA_CUMA` | smallint |  | Works on Friday option |
| `CALISMA_CUMARTESI` | smallint |  | Works on Saturday option |

## OTEL_SALON

Halls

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
| `BLHESAPKODU` | bigint |  | Number of the linked record (`OTEL_HESAP_DEPARTMAN.BLKODU`) |
| `BLKULLANIMKODU` | bigint |  | Number of the use type definition |
| `BLKAPASITEKODU` | bigint |  | Number of the capacity definition |
| `BOLUNEBILIR_SALON` | blob |  | Halls it can be divided into |
| `BLANASALONKODU` | bigint |  | Record number of the main hall |
| `PAYLASILABILIR` | smallint |  | Can be shared option |
| `SALON_TOPLAM_BUYUKLUK` | integer |  | Total size of the hall |
| `KAPI_SAYISI` | integer |  | Number of doors |
| `KAPI_MAX_YUKSEKLIK` | integer |  | Maximum door height |
| `KAPI_MIN_YUKSEKLIK` | integer |  | Minimum door height |
| `KAPI_MAX_GENISLIK` | integer |  | Maximum door width |
| `KAPI_MIN_GENISLIK` | integer |  | Minimum door width |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLHESAPKODU` | [`OTEL_HESAP_DEPARTMAN`](#otel_hesap_departman) | matches BLKODU * |

## OTEL_SALONHR

Hall usage movements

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
| `BLETKINLIKKODU` | bigint |  | Number of the linked record (`OTEL_ETKINLIK.BLKODU`) |
| `BLOTURMADUZENI` | bigint |  | Number of the seating layout definition |
| `BLFIYATKODU` | bigint |  | Number of the linked record (`OTEL_SALON_FIYAT.BLKODU`) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLSALONKODU` | [`OTEL_SALON`](#otel_salon) | matches BLKODU |
| `BLETKINLIKKODU` | [`OTEL_ETKINLIK`](#otel_etkinlik) | matches BLKODU * |
| `BLFIYATKODU` | [`OTEL_SALON_FIYAT`](#otel_salon_fiyat) | matches BLKODU * |

## OTEL_SALON_BAKIM

Hall maintenance records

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

Hall layouts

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
| `BLOTURMADUZENIKODU` | bigint |  | Number of the seating layout definition |
| `HAZIRLANMA_ZAMANI` | integer |  | Preparation time |
| `TOPLANMA_ZAMANI` | integer |  | Clearing time |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLSALONKODU` | [`OTEL_SALON`](#otel_salon) | matches BLKODU |

## OTEL_SALON_FIYAT

Hall prices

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
| `BLFIYATGRUPKODU` | bigint |  | Number of the price group definition |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLSALONKODU` | [`OTEL_SALON`](#otel_salon) | matches BLKODU |

## OTEL_SALON_ILETISIM

Hall contact details

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `BLSALONKODU` | bigint |  | Number of the linked record (`OTEL_SALON.BLKODU`) |
| `NUMARA` | varchar | 30 | Number |
| `BLILETISIMTURUKODU` | smallint |  | Number of the contact type definition |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLSALONKODU` | [`OTEL_SALON`](#otel_salon) | matches BLKODU |

## OTEL_SANTRAL

Switchboard call records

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
| `KAYITNO` | varchar | 5 | Record number |
| `TOPLAMSURE` | integer |  | Total duration |
| `DAHILI1` | varchar | 10 | Extension number 1 |
| `DAHILI2` | varchar | 10 | Extension number 2 |
| `HAT` | varchar | 3 | Line |
| `KONTUR` | integer |  | Call units |
| `TOPLAMUCRET` | double precision |  | Total charge |
| `ODANO` | varchar | 25 | Room number |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLREZERVASYONKODU` | [`OTEL_REZERVASYON`](#otel_rezervasyon) | matches BLKODU |

## OTEL_SERVIS

Hotel shuttle (transfer) records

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
| `BLPERKODU` | bigint |  | Number of the linked record (`OTEL_PERSONEL.BLKODU`) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLPERKODU` | [`OTEL_PERSONEL`](#otel_personel) | matches BLKODU * |

## OTEL_SIKAYET

Complaints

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
| `COZUMTARIHI` | timestamp |  | Resolution date |
| `COZUMLEYEN` | varchar | 50 | Who resolved it |

## OTEL_UYANDIRMA

Wake-up calls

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
| `UYANDIRMA_ZAMANI` | timestamp |  | Wake-up time |

## OTEL_YEMEK_HIZMET

Meal service records

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `KISI_SAYISI` | integer |  | Number of people |
| `HIZMET_TARIHI` | timestamp |  | Service date |
| `HIZMET` | varchar | 50 | Service |
| `SUBE_KODU` | varchar | 30 | Branch code |
| `BLRZKODU` | bigint |  | Number of the linked record (`OTEL_REZERVASYON.BLKODU`) |
| `BLHIZKODU` | bigint |  | Number of the service record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLRZKODU` | [`OTEL_REZERVASYON`](#otel_rezervasyon) | matches BLKODU * |

## OTEL_LOG

Hotel transaction log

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
| `ESKI_ODA_ADI` | varchar | 25 | Old room name * |
| `PRIMARYKEY_VALUE` | bigint |  | Primary key value of the record |
| `BLREZKODU` | bigint |  | Number of the linked record (`OTEL_REZERVASYON.BLKODU`) |
| `LOGTURU` | smallint |  | Log type |
| `TRS_ACIKLAMASI` | varchar | 250 | Transfer note |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLREZKODU` | [`OTEL_REZERVASYON`](#otel_rezervasyon) | matches BLKODU * |

## OTEL_AYAR

Hotel settings

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `GIRISSAAT` | timestamp |  | Check-in time |
| `CIKISSAAT` | timestamp |  | Check-out time |
| `OTEL_TARIHI` | timestamp |  | Business date of the hotel |
| `STDPANSIYON` | integer |  | Default board type |
| `ALIS_SATIS` | smallint |  | Whether it is purchase or sale |
| `KDV_KONAKLAMA` | double precision |  | Accommodation VAT rate |
| `KDV_EKSTRA` | double precision |  | Extras VAT rate |
| `TESISKODU` | varchar | 50 | Facility code |
| `STDODATIPI` | varchar | 100 | Default room type |
| `RZVOTOMATIKUZAT` | smallint |  | Option to extend reservations automatically |
| `HESAPKODU_100` | varchar | 30 | Code of account 100 |
| `HESAPKODU_120` | varchar | 30 | Code of account 120 |
| `HESAPKODU_130` | varchar | 30 | Code of account 130 |
| `HESAPKODU_IPTALNOSHOW` | varchar | 30 | Account code for cancellation and no-show income |
| `KONTURUCRET` | double precision |  | Price per call unit |
| `PANSIYONSISTEMI` | smallint |  | Board system |
| `WOLVOXESLEME_OTELMUSTERI` | varchar | 30 | Hotel customer field used for matching |
| `WOLVOXESLEME_WOLVOXCARI` | varchar | 30 | Wolvox account field used for matching |
| `HESAPKODU_OTELMUSTERI_ALIS` | varchar | 30 | Hotel customer purchase account code |
| `HESAPKODU_OTELMUSTERI` | varchar | 30 | Hotel customer account code |
| `MUSTERI_KAYIT_ZORUNLU_ALAN` | smallint |  | Mandatory field option on customer records |
| `VRS_KASA_ADI` | varchar | 24 | Default cash box name |
| `VRS_BANKA_BLKODU` | bigint |  | Number of the linked record (`BANKA_HESAP.BLKODU`) |
| `VRS_POS_ADI` | varchar | 15 | Default POS name |
| `VRS_BANKA_ADI` | varchar | 70 | Default bank name |
| `KALE_KILIT_SISTEMI` | smallint |  | Kale lock system option |
| `KALE_KILIT_TREND_HOST` | varchar | 20 | Kale Trend lock server |
| `KALE_KILIT_TREND_PORT` | varchar | 10 | Kale Trend lock port |
| `KALE_KILIT_TREND_TERMINAL` | varchar | 10 | Kale Trend lock terminal |
| `RZV_MUSTERI_OLUSTUR` | smallint |  | Option to create a customer from the reservation |
| `RZV_MUSTERI_GRUBU` | varchar | 35 | Group of the reservation customer |
| `CALISMA_SISTEMI` | smallint |  | Working system |
| `ARTIN_AKTIF` | smallint |  | Artin system active option |
| `ARTIN_KONTROL` | smallint |  | Artin system check option |
| `ARTIN_SERVER` | varchar | 50 | Artin server |
| `ARTIN_DATABASE` | varchar | 500 | Artin database |
| `ARTIN_DB_USERNAME` | varchar | 50 | Artin database user name |
| `ARTIN_DB_USERPASS` | varchar | 50 | Artin database password |
| `HESAPKODU_131` | varchar | 30 | Code of the 131 account |
| `UYARI_FATURA` | smallint |  | Invoice alert option |
| `LOG_EKLEME` | smallint |  | Option to log inserts |
| `LOG_SILME` | smallint |  | Option to log deletes |
| `LOG_DEGISTIRME` | smallint |  | Option to log changes |
| `LOG_TEK_ALAN` | smallint |  | Option to log single fields |
| `LOG_TABLO` | blob |  | Tables that are logged |
| `UYARI_DOGUMGUNU` | smallint |  | Birthday alert option |
| `UYARI_EVLILIKGUNU` | smallint |  | Wedding anniversary alert option |
| `KISI_TC_ZORUNLU_ALAN` | blob |  | Mandatory fields for Turkish citizens |
| `KISI_ZORUNLU_ALAN` | blob |  | Mandatory fields on guest records |
| `RZV_KISI_HESAP` | smallint |  | Guest account option on reservations |
| `ACENTA_SOZLESME_UYARI` | smallint |  | Agency agreement alert option |
| `ACENTA_SOZLESME_UYARI_GUN` | smallint |  | Days before the agency agreement alert |
| `KARALISTE_BELIRT` | smallint |  | Option to flag blacklisted guests |
| `SORUNLU_BELIRT` | smallint |  | Option to flag problem customers |
| `ODAKONAKLAMA_KODU` | double precision |  | Account code for room stays |
| `ODAKAHVALTI_KODU` | double precision |  | Account code for breakfast |
| `VRS_RZV_KONTRAT` | bigint |  | Default contract on reservations |
| `VRS_BANKA` | blob |  | Default bank data |
| `REZMUSTERIKAYIT` | smallint |  | Customer record option on reservations |
| `MUKERER_ENGELLE` | smallint |  | Option to prevent duplicates |
| `REZ_FIYAT_DUZENLE` | smallint |  | Option to edit the reservation price |
| `ROOMPOSTONAY` | smallint |  | Approval option for charges posted to a room |
| `OTOMATIK_KIRLIYE_AL` | smallint |  | Option to mark rooms dirty automatically |
| `CHECKIN_SADECE_TEMIZ_ODA` | smallint |  | Option to allow check-in only to clean rooms |
| `OTO_VOUCHER_NO` | smallint |  | Option to number vouchers automatically |
| `VRS_RZV_ACENTA` | bigint |  | Default agency on reservations |
| `KONAKLAMA_VERGISI_KULLAN` | smallint |  | Option to use accommodation tax |
| `KONAKLAMA_VERGI_ORANI` | double precision |  | Accommodation tax rate |
| `KONAKLAMA_VERGI_HESAPKODU` | varchar | 30 | Accommodation tax account code |
| `ETKINLIK_SALON_UYARI` | smallint |  | Event hall alert option |
| `EFATURAOTOGONDERIM` | smallint |  | Option to send the e-Invoice automatically |
| `VOUCHER_ENGELLE` | smallint |  | Option to block vouchers |
| `KONAKLAMA_UCRET_DAHIL` | smallint |  | Option that accommodation tax is included in the rate |
| `KONAKLAMA_VERGI_HESAPKODU_ALIS` | varchar | 30 | Accommodation tax purchase account code |
| `FOLIOHR_OTO_YAZDIR` | smallint |  | Option to print folio transactions automatically |
| `AKBS_OTO_AKTIF` | smallint |  | Option to report to AKBS automatically |
| `FATURA_NOT_ODEMETURLERI` | smallint |  | Option to write payment types in the invoice note |
| `OTO_MAKBUZ_NO` | smallint |  | Option to number receipts automatically |
| `ODA_KARTI_AC` | smallint |  | Option to open a room card |
| `ODAOGLENYEMEK_KODU` | double precision |  | Account code for lunch |
| `ODAAKSAMYEMEK_KODU` | double precision |  | Account code for dinner |
| `BANKETGELIRI_KODU` | double precision |  | Account code for banquet income |
| `FISABC_KULLAN` | smallint |  | Meaning not known |
| `NOSHOW_AKTIF_FOLIO` | smallint |  | Option to keep the folio active for no-shows |
| `HITAP_TANIM_KULLAN` | smallint |  | Option to use forms of address |
| `MISAFIR_KULLAN` | smallint |  | Option to use guest records |
| `ODEMESIZ_FATURA_KULLAN` | smallint |  | Option to allow invoices without payment |
| `VRS_MUSTERI` | bigint |  | Default customer |
| `VRS_MUSTERI_ADI` | varchar | 250 | Name of the default customer |
| `ODEMESIZ_CHECKOUT_KULLAN` | smallint |  | Option to allow check-out without payment |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `VRS_BANKA_BLKODU` | [`BANKA_HESAP`](10-kasa-banka.md#banka_hesap) | matches BLKODU * |

## OTEL_VARSAYILAN

Default cash box, bank and customer for the hotel

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `VRS_KASA_ADI` | varchar | 24 | Default cash box name |
| `VRS_BANKA_ADI` | varchar | 70 | Default bank name |
| `VRS_POS_ADI` | varchar | 15 | Default POS name |
| `VRS_BANKA_BLKODU` | bigint |  | Number of the linked record (`BANKA_HESAP.BLKODU`) |
| `SUBE_KODU` | varchar | 30 | Branch code |
| `VRS_MUSTERI` | bigint |  | Default customer |
| `VRS_MUSTERI_ADI` | varchar | 250 | Name of the default customer |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `VRS_BANKA_BLKODU` | [`BANKA_HESAP`](10-kasa-banka.md#banka_hesap) | matches BLKODU * |

## OTEL_GENEL

General hotel definitions such as board types, colours and tasks

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `TANIM` | varchar | 100 | Definition |
| `ACIKLAMA` | varchar | 100 | Description |
| `KOD` | varchar | 10 | Code |
| `TIP` | varchar | 30 | Type |
| `SUBE_KODU` | varchar | 30 | Branch code |
| `HRUNNER_ODAKODU` | varchar | 30 | Room code in the HRunner system |
| `RENK_KODU` | integer |  | Colour code |
| `SABAH_FREE` | smallint |  | Free breakfast option |
| `OGLEN_FREE` | smallint |  | Free lunch option |
| `AKSAM_FREE` | smallint |  | Free dinner option |
| `PANTURU_UCRET` | double precision |  | Charge of the board type |
| `PANTURU_ODAUCRET` | double precision |  | Room charge of the board type |
| `PANTURU_SABAHUCRET` | double precision |  | Breakfast charge of the board type |
| `PANTURU_OGLENUCRET` | double precision |  | Lunch charge of the board type |
| `PANTURU_AKSAMUCRET` | double precision |  | Dinner charge of the board type |
| `GOREV_KREDI` | double precision |  | Task credit |

## OTEL_AKBS

Guest notifications sent to AKBS

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `BLREZERVASYONKODU` | bigint |  | Number of the linked record (`OTEL_REZERVASYON.BLKODU`) |
| `ODA_NO` | varchar | 25 | Room number |
| `TC_NO` | varchar | 11 | National ID number |
| `BELGE_NO` | varchar | 20 | ID or passport document number |
| `ADI` | varchar | 50 | First name |
| `SOYADI` | varchar | 50 | Surname |
| `BABA_ADI` | varchar | 20 | Father's name |
| `ANNE_ADI` | varchar | 20 | Mother's name |
| `DOGUM_TARIHI` | timestamp |  | Date of birth |
| `DOGUM_YERI` | varchar | 20 | Place of birth |
| `CINSIYET` | smallint |  | Gender |
| `GIRIS_TARIHI` | timestamp |  | Entry date |
| `CIKIS_TARIHI` | timestamp |  | Exit date |
| `ULKE_KODU` | varchar | 20 | Country code |
| `PLAKA` | varchar | 10 | Vehicle plate |
| `SUBE_KODU` | varchar | 30 | Branch code |
| `MEDENI_HALI` | smallint |  | Marital status |
| `ISLEM_ZAMANI` | timestamp |  | Transaction time |
| `ISLEM_TURU` | smallint |  | Transaction type |
| `ISLEM_SONUC` | smallint |  | Transaction result |
| `ISLEM_MESAJ` | varchar | 500 | Message returned by the transaction |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLREZERVASYONKODU` | [`OTEL_REZERVASYON`](#otel_rezervasyon) | matches BLKODU * |

## OTEL_ADISYONHR

Links between reservations and restaurant checks

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `BLREZERVASYONKODU` | bigint |  | Number of the linked record (`OTEL_REZERVASYON.BLKODU`) |
| `BLADISYONKODU` | bigint |  | Number of the linked record (`ADISYONFIS.BLKODU`) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLREZERVASYONKODU` | [`OTEL_REZERVASYON`](#otel_rezervasyon) | matches BLKODU * |
| `BLADISYONKODU` | [`ADISYONFIS`](17-restoran.md#adisyonfis) | matches BLKODU * |

## OTEL_DEPHABER_HR

Messages between departments

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `DEPARTMAN` | bigint |  | Department |
| `AKTIF` | smallint |  | Is active? (1 active, 0 inactive) |
| `KAYIT_TARIHI` | timestamp |  | Creation time |
| `DEGISTIRME_TARIHI` | timestamp |  | Last change time |
| `MESAJ` | varchar | 500 | Message |
| `KAYDEDEN` | varchar | 20 | User who created the record |
| `DEGISTIREN` | varchar | 20 | User who last changed the record |
| `SUBE_KODU` | varchar | 30 | Branch code |

## OTEL_DEPHABER_TANIM

Department messaging settings

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `BLPERKODU` | bigint |  | Number of the linked record (`OTEL_PERSONEL.BLKODU`) |
| `DEPARTMAN` | blob |  | Departments |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLPERKODU` | [`OTEL_PERSONEL`](#otel_personel) | matches BLKODU * |

## OTEL_KONUMLANDIRICI

Location records of a reservation

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `BLRZKODU` | bigint |  | Number of the linked record (`OTEL_REZERVASYON.BLKODU`) |
| `CIKIS_TARIHI` | timestamp |  | Exit date |
| `GIRIS_TARIHI` | timestamp |  | Entry date |
| `KONUM` | varchar | 50 | Location |
| `SUBE_KODU` | varchar | 30 | Branch code |
| `KAYDEDEN` | varchar | 20 | User who created the record |
| `KAYIT_TARIHI` | timestamp |  | Creation time |
| `DEGISTIREN` | varchar | 20 | User who last changed the record |
| `DEGISTIRME_TARIHI` | timestamp |  | Last change time |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLRZKODU` | [`OTEL_REZERVASYON`](#otel_rezervasyon) | matches BLKODU * |

## OTEL_SANTRAL_AYAR

Hotel switchboard settings

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `SANTRAL_AKTIF` | smallint |  | Whether the switchboard is active |
| `SANTRAL_KONTROL` | smallint |  | Switchboard check option |
| `SANTRAL_TUR` | integer |  | Switchboard type |
| `SUBE_KODU` | varchar | 30 | Branch code |
| `SANTRAL_SERVER` | varchar | 50 | Switchboard server |
| `SANTRAL_DATABASE` | varchar | 500 | Switchboard database |
| `SANTRAL_DB_USERNAME` | varchar | 50 | Switchboard database user name |
| `SANTRAL_DB_USERPASS` | varchar | 50 | Switchboard database password |
