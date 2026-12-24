# Cash and Bank

[← Home](../README.md) · [Türkçe](../../moduller/10-kasa-banka.md) · 22 tables

| Table | Description |
|---|---|
| [`KASA`](#kasa) | Cash accounts |
| [`KASAHR`](#kasahr) | Cash movements |
| [`BANKA_ADI`](#banka_adi) | Banks |
| [`BANKA_HESAP`](#banka_hesap) | Bank accounts |
| [`BANKAHR`](#bankahr) | Bank movements |
| [`BANKAHR_GMDETAY`](#bankahr_gmdetay) | General ledger details of a bank movement * |
| [`BANKAHR_IMPORT`](#bankahr_import) | Account movements imported from the bank * |
| [`BANKAHR_IMPORT_ACIK`](#bankahr_import_acik) | Description matching for imported bank movements * |
| [`BANKA_POS_DETAY`](#banka_pos_detay) | POS definitions and commissions |
| [`BANKA_POS_DETAY_VADE`](#banka_pos_detay_vade) | POS instalment and term rates |
| [`BANKA_KK_DETAY`](#banka_kk_detay) | Credit card details of a bank * |
| [`KREDI_KARTI`](#kredi_karti) | Credit cards * |
| [`BANKA_CEKSENET`](#banka_ceksenet) | Cheques and notes given to a bank |
| [`BANKA_KREDI_KUL`](#banka_kredi_kul) | Bank loans taken * |
| [`BANKA_KREDI_KUL_DETAY`](#banka_kredi_kul_detay) | Loan repayment plan * |
| [`BANKA_KREDI_KUL_DETAY_ODEME`](#banka_kredi_kul_detay_odeme) | Loan instalment payments * |
| [`BANKA_TATIL`](#banka_tatil) | Bank holiday definitions * |
| [`BANKA_TATIL_DETAY`](#banka_tatil_detay) | Bank holiday dates * |
| [`FIN_EMIRLER`](#fin_emirler) | Financial orders * |
| [`FINANSAL_ANALIZ`](#finansal_analiz) | Financial analysis records |
| [`PARA_SAYMA`](#para_sayma) | Cash counting breakdown * |
| [`HRK_ACIKLAMA`](#hrk_aciklama) | Movement description definitions |

## KASA

Cash accounts

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `KAYIT_TARIHI` | timestamp |  | Creation time |
| `YETKILISI` | varchar | 101 | Contact person |
| `KASA_ADI` | varchar | 20 | Cash account name |
| `OZEL_KODU` | varchar | 20 | Special code |
| `ACIKLAMA1` | varchar | 60 | Description 1 |
| `ACIKLAMA2` | varchar | 60 | Description 2 |
| `ACIKLAMA3` | varchar | 60 | Description 3 |
| `MUH_KODU` | varchar | 30 | Ledger account code |
| `KAYDEDEN` | varchar | 20 | User who created the record |
| `DEGISTIREN` | varchar | 20 | User who last changed the record |
| `DEGISTIRME_TARIHI` | timestamp |  | Last change time |
| `TERMINALLER` | blob |  | Terminals allowed to use it |
| `KULLANICILAR` | blob |  | Users allowed to use it |
| `SUBE_KODU` | varchar | 30 | Branch code |
| `AKTIF` | smallint |  | Is active? (1 active, 0 inactive) |

## KASAHR

Cash movements

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `TARIHI` | timestamp |  | Date |
| `EVRAK_NO` | varchar | 20 | Document number |
| `OZEL_KODU` | varchar | 20 | Special code |
| `GRUBU` | varchar | 35 | Main group |
| `ARA_GRUBU` | varchar | 35 | Middle group |
| `ALT_GRUBU` | varchar | 35 | Sub group |
| `DOVIZ_KULLAN` | smallint |  | Uses foreign currency? |
| `DOVIZ_BIRIMI` | varchar | 4 | Currency |
| `DOVIZ_ALIS` | double precision |  | Buying rate at document time |
| `DOVIZ_SATIS` | double precision |  | Selling rate at document time |
| `KPBDVZ` | smallint |  | Whether the document is in local or foreign currency |
| `KASA_ADI` | varchar | 20 | Cash account name |
| `ACIKLAMA` | varchar | 100 | Description |
| `BANKA_ADI` | varchar | 70 | Bank name |
| `MUH_KODU` | varchar | 30 | Ledger account code |
| `BLCHKODU` | bigint |  | Number of the linked record (`CARIHR.BLKODU`) |
| `BLCSKODU` | bigint |  | Number of the linked record (`CEK_SENET.BLKODU`) |
| `KPB_GLTUT` | double precision |  | Amount received (local currency) |
| `KPB_GDTUT` | double precision |  | Amount paid out (local currency) |
| `DVZ_GLTUT` | double precision |  | Amount received (foreign currency) |
| `DVZ_GDTUT` | double precision |  | Amount paid out (foreign currency) |
| `KAYDEDEN` | varchar | 20 | User who created the record |
| `DEGISTIREN` | varchar | 20 | User who last changed the record |
| `DEGISTIRME_TARIHI` | timestamp |  | Last change time |
| `SILINDI` | smallint |  | Is deleted? Filter with `SILINDI = 0` in reports |
| `BLBNHSKODU` | bigint |  | Number of the linked record (`BANKA_HESAP.BLKODU`) |
| `GM_ENTEGRASYON` | smallint |  | General ledger transfer information |
| `BLCRKODU` | bigint |  | Number of the linked record (`CARI.BLKODU`) |
| `OFFLINE_DURUM` | smallint |  | Offline synchronisation status |
| `BAG_NO` | varchar | 30 | Link number (ties records of the same transaction) |
| `SOURCE_APP` | varchar | 20 | Application that created the record |
| `KAYIT_TARIHI` | timestamp |  | Creation time |
| `EDF_BELGE_TURU` | varchar | 30 | E-ledger document type |
| `EDF_BELGE_TURU_DIG` | varchar | 30 | E-ledger other document type note |
| `OFFLINE_GUID` | varchar | 40 | Offline synchronisation ID |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLCHKODU` | [`CARIHR`](04-cari.md#carihr) | matches BLKODU |
| `BLCSKODU` | [`CEK_SENET`](11-cek-doviz.md#cek_senet) | matches BLKODU |
| `BLBNHSKODU` | [`BANKA_HESAP`](#banka_hesap) | matches BLKODU |
| `BLCRKODU` | [`CARI`](04-cari.md#cari) | matches BLKODU |

## BANKA_ADI

Banks

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `SUBESI` | varchar | 30 | Branch |
| `YETKILISI` | varchar | 30 | Contact person |
| `TELEFON_1` | varchar | 20 | Phone 1 |
| `TELEFON_2` | varchar | 20 | Phone 2 |
| `FAKS` | varchar | 20 | Fax |
| `E_MAIL` | varchar | 60 | E-mail |
| `WEB` | varchar | 100 | Web address |
| `ADRESI` | varchar | 250 | Address |
| `NOT_1` | varchar | 60 | Note 1 |
| `NOT_2` | varchar | 60 | Note 2 |
| `KAYDEDEN` | varchar | 20 | User who created the record |
| `DEGISTIREN` | varchar | 20 | User who last changed the record |
| `DEGISTIRME_TARIHI` | timestamp |  | Last change time |
| `HESAP_NO` | varchar | 30 | Account number |
| `BANKA_ADI` | varchar | 30 | Bank name |
| `SUBE_KODU` | varchar | 30 | Branch code |
| `OFFLINE_DURUM` | smallint |  | Offline synchronisation status |
| `KAYIT_TARIHI` | timestamp |  | Creation time |

## BANKA_HESAP

Bank accounts

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `HESAP_NO` | varchar | 30 | Account number |
| `HESAP_TURU` | varchar | 4 | Account type |
| `MUH_KODU` | varchar | 30 | Ledger account code |
| `VADELI` | smallint |  | Is a time deposit? |
| `TANIMI` | varchar | 30 | Definition |
| `KREDI_LIMITI` | double precision |  | Credit limit |
| `CEK_KREDI_HESABI` | smallint |  | Is a cheque credit account? |
| `IBAN_NO` | varchar | 40 | IBAN |
| `ACILIS_TARIHI` | timestamp |  | Opening date |
| `KAPANIS_TARIHI` | timestamp |  | Closing date |
| `SWIFT` | varchar | 25 | SWIFT code |
| `MUH_KODU_CEK_TEMINAT` | varchar | 30 | Ledger account code for cheques as guarantee |
| `NOT_1` | varchar | 150 | Note 1 * |

## BANKAHR

Bank movements

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `EVRAK_NO` | varchar | 20 | Document number |
| `OZEL_KODU` | varchar | 20 | Special code |
| `TARIHI` | timestamp |  | Date |
| `VADESI` | timestamp |  | Due date |
| `ISLEM_TURU` | smallint |  | Transaction type |
| `ACIKLAMA` | varchar | 100 | Description |
| `BAG_NO` | varchar | 30 | Link number (ties records of the same transaction) |
| `MUH_HESKODU` | varchar | 30 | Ledger account code |
| `PROVIZYON_TUTARI` | double precision |  | Provision amount |
| `ISLEM_TUTARI` | double precision |  | Transaction amount |
| `SILINDI` | smallint |  | Is deleted? Filter with `SILINDI = 0` in reports |
| `KAYDEDEN` | varchar | 20 | User who created the record |
| `DEGISTIREN` | varchar | 20 | User who last changed the record |
| `DEGISTIRME_TARIHI` | timestamp |  | Last change time |
| `TUTAR_BORC` | double precision |  | Debit amount |
| `TUTAR_ALACAK` | double precision |  | Credit amount |
| `BLHSKODU` | bigint |  | Number of the linked record (`BANKA_HESAP.BLKODU`) |
| `POS_TANIMI` | varchar | 25 | POS definition |
| `KPB_TUTARI` | double precision |  | Amount (local currency) |
| `BLCRKODU` | bigint |  | Number of the linked record (`CARI.BLKODU`) |
| `ENTEGRASYON_DURUMU` | smallint |  | Integration status |
| `SUBE_KODU` | varchar | 30 | Branch code |
| `OFFLINE_DURUM` | smallint |  | Offline synchronisation status |
| `KAYIT_TARIHI` | timestamp |  | Creation time |
| `EDF_BELGE_TURU` | varchar | 30 | E-ledger document type |
| `EDF_BELGE_TURU_DIG` | varchar | 30 | E-ledger other document type note |
| `HAREKET_TURU` | smallint |  | Movement type |
| `DOVIZ_ALIS` | double precision |  | Buying rate at document time |
| `DOVIZ_SATIS` | double precision |  | Selling rate at document time |
| `SOURCE_APP` | varchar | 20 | Application that created the record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLHSKODU` | [`BANKA_HESAP`](#banka_hesap) | matches BLKODU |
| `BLCRKODU` | [`CARI`](04-cari.md#cari) | matches BLKODU |

## BANKAHR_GMDETAY

General ledger details of a bank movement *

> This table was seen in only one source; check its name and fields in your installation.

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `BLMASKODU` | bigint |  | Number of the parent record |
| `HESAP_KODU` | varchar | 30 | Account code |
| `TUTARI` | double precision |  | Amount |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLMASKODU` | [`BANKAHR`](#bankahr) | matches BLKODU * |

## BANKAHR_IMPORT

Account movements imported from the bank *

> This table was seen in only one source; check its name and fields in your installation.

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `ISLEM_TARIHI` | timestamp |  | Transaction date |
| `ISLEM_TUTARI` | double precision |  | Transaction amount |
| `ISLEM_KODU` | varchar | 10 | Transaction code |
| `ISLEM_ACIKLAMA` | varchar | 50 | Transaction description |
| `ACIKLAMA` | varchar | 100 | Description |
| `BAG_KODU` | varchar | 30 | Link code |
| `TUTAR_TURU` | smallint |  | Direction of the movement (1 in, 0 out) |
| `SUBE_KODU` | varchar | 30 | Branch code |

## BANKAHR_IMPORT_ACIK

Description matching for imported bank movements *

> This table was seen in only one source; check its name and fields in your installation.

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `DURUM` | smallint |  | Status |
| `BAGKODU` | smallint |  | Link code |
| `BLBANKAKODU` | bigint |  | Number of the linked record (`BANKA_ADI.BLKODU`) |
| `SUBE_KODU` | varchar | 30 | Branch code |
| `ACIKLAMA` | varchar | 100 | Description |
| `ACIKLAMA2` | varchar | 100 | Description 2 |
| `TUTAR` | double precision |  | Amount |
| `BELGE_NO` | varchar | 30 | Document number |
| `DOVIZ_BIRIMI` | varchar | 3 | Currency |
| `HAREKET_TIPI` | varchar | 11 | Movement type |
| `HAREKET_ACIKLAMA` | varchar | 100 | Movement description |
| `BANKA_ADI` | varchar | 30 | Bank name |
| `BANKA_HESAP_KODU` | varchar | 30 | Bank account code |
| `BANKA_IBAN` | varchar | 30 | Bank IBAN |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLBANKAKODU` | [`BANKA_ADI`](#banka_adi) | matches BLKODU |

## BANKA_POS_DETAY

POS definitions and commissions

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `BLMASKODU` | bigint |  | Number of the parent record |
| `TANIMI` | varchar | 15 | Definition |
| `VADE_ORANI` | double precision |  | Term rate |
| `VADE_GUNU` | smallint |  | Payment term in days |
| `TAKSIT_SAYISI` | smallint |  | Number of instalments |
| `SATIS_VADE_ORANI` | double precision |  | Sales term rate |
| `ORTALAMA_VADE_GUNU` | smallint |  | Average payment term in days |
| `AKTIF` | smallint |  | Is active? (1 active, 0 inactive) |

## BANKA_POS_DETAY_VADE

POS instalment and term rates

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `BLMASKODU` | bigint |  | Number of the parent record |
| `BLBNHSKODU` | bigint |  | Number of the linked record (`BANKA_HESAP.BLKODU`) |
| `VADE_GUNU` | smallint |  | Payment term in days |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLMASKODU` | [`BANKA_POS_DETAY`](#banka_pos_detay) | matches BLKODU * |
| `BLBNHSKODU` | [`BANKA_HESAP`](#banka_hesap) | matches BLKODU |

## BANKA_KK_DETAY

Credit card details of a bank *

> This table was seen in only one source; check its name and fields in your installation.

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `BLMASKODU` | bigint |  | Number of the parent record |
| `TANIMI` | varchar | 15 | Definition |
| `HESAP_TURU` | varchar | 4 | Account type |
| `EK_BILGI` | varchar | 50 | Additional information |
| `KART_LIMITI` | double precision |  | Card limit |
| `AKTIF` | smallint |  | Is active? (1 active, 0 inactive) |
| `MIN_ODEME_ORANI` | double precision |  | Minimum payment rate |
| `MUH_KODU` | varchar | 30 | Ledger account code |

## KREDI_KARTI

Credit cards *

> This table was seen in only one source; check its name and fields in your installation.

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `TARIHI` | timestamp |  | Date |
| `ACIKLAMA` | varchar | 100 | Description |
| `TUTAR_TURU` | smallint |  | Direction of the movement (1 in, 0 out) |
| `TUTARI` | double precision |  | Amount |
| `BAG_NO` | varchar | 30 | Link number (ties records of the same transaction) |
| `TUTAR_BORC` | double precision |  | Debit amount |
| `TUTAR_ALACAK` | double precision |  | Credit amount |
| `SILINDI` | smallint |  | Is deleted? Filter with `SILINDI = 0` in reports |
| `DONEM_KODU` | integer |  | Period code |
| `DEVIR` | smallint |  | Is an opening (carry-forward) record? |
| `SUBE_KODU` | varchar | 30 | Branch code |
| `OFFLINE_DURUM` | smallint |  | Offline synchronisation status |
| `KAYDEDEN` | varchar | 20 | User who created the record |
| `DEGISTIREN` | varchar | 20 | User who last changed the record |
| `DEGISTIRME_TARIHI` | timestamp |  | Last change time |
| `KAYIT_TARIHI` | timestamp |  | Creation time |

## BANKA_CEKSENET

Cheques and notes given to a bank

> The field list is not complete; only fields with a clear meaning are listed.

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLMASKODU` | bigint |  | Number of the parent record |
| `TANIMI` | varchar | 30 | Definition |
| `BASLANGIC_NO` | integer |  | Start number |
| `BITIS_NO` | integer |  | End number |
| `BLKODU` | bigint |  | Record number (primary key) |

## BANKA_KREDI_KUL

Bank loans taken *

> This table was seen in only one source; check its name and fields in your installation.

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `TAKSIT_SAYISI` | smallint |  | Number of instalments |
| `ORAN_FAIZ` | double precision |  | Interest rate |
| `ORAN_BMSV` | double precision |  | BSMV (banking tax) rate |
| `ORAN_KKDF` | double precision |  | KKDF (loan fund levy) rate |
| `ORAN_BRUT` | double precision |  | Gross rate |
| `ILK_TAKSIT_TARIHI` | timestamp |  | First instalment date |
| `TUTAR_ANAPARA` | double precision |  | Principal amount |
| `TUTAR_FAIZ` | double precision |  | Interest amount |
| `TUTAR_BMSV` | double precision |  | BSMV (banking tax) amount |
| `TUTAR_KKDF` | double precision |  | KKDF (loan fund levy) amount |
| `TUTAR_TOPLAM` | double precision |  | Total amount |
| `HESAP_KODU_FAIZ` | varchar | 30 | Interest account code |
| `HESAP_KODU_BMSV` | varchar | 30 | BSMV (banking tax) account code |
| `HESAP_KODU_KKDF` | varchar | 30 | KKDF (loan fund levy) account code |
| `ACIKLAMA` | varchar | 100 | Description |
| `SUBE_KODU` | varchar | 30 | Branch code |
| `ISLEM_TARIHI` | timestamp |  | Transaction date |
| `GM_ENTEGRASYON` | smallint |  | General ledger transfer information |
| `IPTAL` | smallint |  | Is cancelled? |
| `OZEL_KODU` | varchar | 20 | Special code |

## BANKA_KREDI_KUL_DETAY

Loan repayment plan *

> This table was seen in only one source; check its name and fields in your installation.

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `BLMASKODU` | bigint |  | Number of the parent record |
| `SIRA_NO` | smallint |  | Line number |
| `VADESI` | timestamp |  | Due date |
| `TUTAR_ANAPARA` | double precision |  | Principal amount |
| `TUTAR_FAIZ` | double precision |  | Interest amount |
| `TUTAR_BMSV` | double precision |  | BSMV (banking tax) amount |
| `TUTAR_KKDF` | double precision |  | KKDF (loan fund levy) amount |
| `TUTAR_KALAN_ANAPARA` | double precision |  | Remaining principal |
| `TUTAR_ODENEN` | double precision |  | Paid amount |
| `TUTAR_TAKSIT` | double precision |  | Instalment amount |
| `ORAN_FAIZ` | double precision |  | Interest rate |
| `ORAN_BMSV` | double precision |  | BSMV (banking tax) rate |
| `ORAN_KKDF` | double precision |  | KKDF (loan fund levy) rate |
| `ORAN_BRUT` | double precision |  | Gross rate |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLMASKODU` | [`BANKA_KREDI_KUL`](#banka_kredi_kul) | matches BLKODU * |

## BANKA_KREDI_KUL_DETAY_ODEME

Loan instalment payments *

> This table was seen in only one source; check its name and fields in your installation.

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `BLMASKODU` | bigint |  | Number of the parent record |
| `ODEME_TARIHI` | timestamp |  | Payment date |
| `ODEME_TUTARI` | double precision |  | Payment amount |
| `ODEME_TURU` | smallint |  | Payment type |
| `KASA_ADI` | varchar | 20 | Cash account name |
| `BLBNHSKODU` | bigint |  | Number of the linked record (`BANKA_HESAP.BLKODU`) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLMASKODU` | [`BANKA_KREDI_KUL_DETAY`](#banka_kredi_kul_detay) | matches BLKODU * |
| `BLBNHSKODU` | [`BANKA_HESAP`](#banka_hesap) | matches BLKODU |

## BANKA_TATIL

Bank holiday definitions *

> This table was seen in only one source; check its name and fields in your installation.

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `TANIMI` | varchar | 30 | Definition |

## BANKA_TATIL_DETAY

Bank holiday dates *

> This table was seen in only one source; check its name and fields in your installation.

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `BLMASKODU` | bigint |  | Number of the parent record |
| `TARIHI` | timestamp |  | Date |
| `ACIKLAMA` | varchar | 80 | Description |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLMASKODU` | [`BANKA_TATIL`](#banka_tatil) | matches BLKODU * |

## FIN_EMIRLER

Financial orders *

> This table was seen in only one source; check its name and fields in your installation.

> The field list is not complete; only fields with a clear meaning are listed.

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DURUM` | smallint |  | Status |
| `ISLEM_TARIHI` | timestamp |  | Transaction date |
| `ODEME_ADI` | varchar | 80 | Payment name |

## FINANSAL_ANALIZ

Financial analysis records

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `TARIHI` | timestamp |  | Date |
| `ACIKLAMA` | varchar | 100 | Description |
| `BORC` | double precision |  | Debit |
| `ALACAK` | double precision |  | Credit |
| `HESAP` | varchar | 6 | Account |
| `ISLEM_TIPI` | smallint |  | Transaction type |
| `KASA_ADI` | varchar | 20 | Cash account name |
| `BLBNHSKODU` | bigint |  | Number of the linked record (`BANKA_HESAP.BLKODU`) |
| `BANKA_ADI` | varchar | 70 | Bank name |
| `OZEL_KODU` | varchar | 20 | Special code |
| `SUBE_KODU` | varchar | 30 | Branch code |
| `BAG_KODU` | varchar | 30 | Link code |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BLBNHSKODU` | [`BANKA_HESAP`](#banka_hesap) | matches BLKODU |

## PARA_SAYMA

Cash counting breakdown *

> This table was seen in only one source; check its name and fields in your installation.

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `TANIM` | varchar | 20 | Definition |
| `ISLEM_TARIHI` | timestamp |  | Transaction date |

## HRK_ACIKLAMA

Movement description definitions

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `BLKODU`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BLKODU` | bigint |  | Record number (primary key) |
| `BAG_NO` | varchar | 30 | Link number (ties records of the same transaction) |
| `ACIKLAMA` | varchar | 200 | Description |
| `DURUM` | smallint |  | Status |
| `OFFLINE_GUID` | varchar | 40 | Offline synchronisation ID |
