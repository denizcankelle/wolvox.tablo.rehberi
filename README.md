[English](en/README.md)

# Akınsoft Wolvox Tablo Rehberi

Akınsoft Wolvox ERP 8 ve 9 veritabanı (Firebird veya SQL Server) için modüllere ayrılmış Türkçe başvuru kaynağı. 389 tablo ve 7.166 alan; tipleri, açıklamaları, kodları ve ilişkileriyle burada.

> **Not:** Açıklamalar yapay zekâ yardımıyla hazırlanmıştır. Bu proje resmî doküman değildir ve hata içerebilir. Alan açıklamalarının çoğu alan adından çıkarıldı. Kullanmadan önce kendi veritabanınızda kontrol edin.

**[Tablo, alan veya hazır sorgu arayın](https://denizcankelle.github.io/wolvox.tablo.rehberi/)** (telefonda da çalışır).

## Modüller

| Modül | Tablo sayısı |
|---|---|
| [Stok Kartları](moduller/01-stok-kart.md) | 30 |
| [Stok Hareketleri ve Depo](moduller/02-stok-hareket.md) | 16 |
| [Fiyat, İskonto ve Kampanya](moduller/03-fiyat.md) | 22 |
| [Cari Hesaplar](moduller/04-cari.md) | 15 |
| [CRM ve Takip](moduller/05-crm.md) | 18 |
| [Fatura](moduller/06-fatura.md) | 17 |
| [e-Belge](moduller/07-ebelge.md) | 7 |
| [İrsaliye ve Sevkiyat](moduller/08-irsaliye.md) | 10 |
| [Sipariş ve Teklif](moduller/09-siparis.md) | 15 |
| [Kasa ve Banka](moduller/10-kasa-banka.md) | 22 |
| [Çek, Senet ve Döviz](moduller/11-cek-doviz.md) | 7 |
| [Üretim (MRP)](moduller/12-uretim.md) | 41 |
| [Maliyet Muhasebesi](moduller/13-maliyet.md) | 14 |
| [İthalat](moduller/14-ithalat.md) | 5 |
| [Teknik Servis](moduller/15-servis.md) | 16 |
| [Perakende ve Hızlı Satış](moduller/16-perakende.md) | 17 |
| [Restoran (Adisyon)](moduller/17-restoran.md) | 30 |
| [Otel](moduller/18-otel.md) | 66 |
| [Sistem ve Ayarlar](moduller/19-sistem.md) | 21 |

## Diğer dosyalar

- [Bütün tabloların listesi](https://denizcankelle.github.io/wolvox.tablo.rehberi/tablolar.html): her tablo için ayrı sayfa
- [Hızlı başlangıç: en çok kullanılan tablolar, temel kavramlar ve kodlar](wolvox/tablolar.md)
- [Hazır raporlar](wolvox/raporlar/README.md): cari yaşlandırma, bakiye, ekstre, stok, satış, açık sipariş, fiyat listesi, kasa, çek ve senet, KDV, asgari stok, faturalanmamış irsaliye, satış elemanı, banka, taksit, adisyon, otel
- [Tablo ilişki şeması](wolvox/iliski-semasi.md) ([sitede görün](https://denizcankelle.github.io/erp.tablo.rehberi/sema/akinsoft-wolvox.html))
- [Sık yapılan hatalar](wolvox/sik-yapilan-hatalar.md)
- [Kendi sisteminizle doğrulama](dogrulama/README.md)
- [Sürüm ve değişiklikler](DEGISIKLIKLER.md)

Bütün programlarda birden arama ve tablo karşılıkları: [ERP Tablo Rehberi](https://denizcankelle.github.io/erp.tablo.rehberi/)

Claude gibi yapay zekâ araçları tablo ve alan adlarını doğrudan bu rehberden okuyabilir: [yapay zekâ bağlantısı (MCP)](https://github.com/denizcankelle/erp.tablo.rehberi/blob/main/mcp/README.md)

## Okuma notları

- **İşaretler:** `*` tek kaynakta görülen tablo veya alandır; kendi kurulumunuzda kontrol edin. İşaretsiz tablolar en az iki ayrı kaynakta geçer. İlişkilerde `*`, bağın tablo veya alan adından çıkarıldığını gösterir. "Açıklaması bilinmiyor" yazan alanların adı kaynaklarda geçer, anlamı belirsizdir.
- **Tipler** Firebird tipleridir. SQL Server kurulumunda karşılıkları kullanılır (`timestamp` yerine `datetime` gibi).
- **Alınmayanlar:** geçici tablolar (`PTMP_` ile başlayanlar), otel ayar tabloları ve anlamı adından anlaşılmayan alanlar.
- Örnek sorgular yalnızca okuma yapar.

## Nasıl hazırlandı?

Tablo, alan ve tip adları bir demo veritabanının herkese açık alan listesinden okundu, ayrı bir Wolvox kurulumunu anlatan MIT lisanslı iki depoyla karşılaştırıldı. Adlar ayrıca bir Wolvox 9 kurulumunun sütun listesiyle karşılaştırıldı. 386 tablo en az iki kaynakta geçiyor. Açıklamalar bu rehber için yazıldı. Hazır raporlar gerçek bir Wolvox veritabanında değil, uydurma veriyle DuckDB üzerinde çalıştırıldı ve sonuçlar elle hesaplanan değerlerle karşılaştırıldı.

## Kaynaklar

- [acaksan/wol-woo-Entegrasyon](https://github.com/acaksan/wol-woo-Entegrasyon), MIT: tablo ve alan adları
- [Ozcelik-Anil/akinsofterp](https://github.com/Ozcelik-Anil/akinsofterp), MIT: ana tablolar, ad kuralları ve kodlar
- [Birikim Teknoloji: fiyat listesine göre satış raporu](http://www.birikimteknoloji.com/index.php/kurumsal/ak%C4%B1nsoft-wolvox-efaturadestek-ear%C5%9Fiv-destek-eirsaliye-destek/110-wolvox-erp-program%C4%B1-fiyat-listesine-g%C3%B6re-sat%C4%B1%C5%9F-raporu.html): fiyat listesi tablolarının adları

Lisansı belirtilmemiş, herkese açık bir demo veritabanı incelemesinden yalnızca tablo, alan ve tip adları alındı. Lisansı belirtilmemiş, herkese açık bir Wolvox 9 fatura entegrasyonu projesinde ise yalnızca tablo, alan ve tip adlarına bakıldı; veri veya kod alınmadı. Akınsoft'un belgelerinden metin kopyalanmadı.

## Katkı

Eksik veya hatalı bir açıklama görürseniz [düzeltme formunu](https://github.com/denizcankelle/wolvox.tablo.rehberi/issues/new?template=aciklama-duzeltme.yml) doldurun ya da Pull Request açın. Gerçek şirket verisi, şifre veya bağlantı bilgisi paylaşmayın. Modül sayfalarını veya raporları değiştirdikten sonra `python arac/veri_uret.py`, `python arac/en_uret.py`, `python arac/sayfa_uret.py` ve `python arac/denetle.py` komutlarını sırayla çalıştırın; aynı denetim GitHub'da da kendiliğinden yapılır.

## Lisans

[Apache 2.0](LICENSE). Bildirimler [NOTICE](NOTICE) dosyasındadır.

Akınsoft ve Wolvox, Akınsoft'un markalarıdır. Bu proje Akınsoft ile bağlantılı değildir.
