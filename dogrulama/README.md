# Kendi Sisteminizle Doğrulama

[← Ana sayfa](../README.md)

Rehberdeki tablo ve sütunları kendi veritabanınızla karşılaştırabilirsiniz.

1. [semayi-listele.sql](semayi-listele.sql) sorgusunu SQL Server Management Studio ile (Firebird kullanıyorsanız dosyanın altındaki sorguyu FlameRobin veya IBExpert ile) çalıştırın.
2. Sonucu başlıklarıyla CSV olarak kaydedin (UTF-8).
3. Python 3.9 veya üstü yüklüyse karşılaştırın:

```
python dogrulama/karsilastir.py sema.csv
```

Araç; sizde olmayan sütunları ve farklı tipleri `fark-raporu.md` dosyasına yazar. Adları doğrular, açıklamaların doğruluğunu göstermez.

> Sorgu kayıt içeriği okumaz ama şirketinize özel tablo ve alan adları çıktıda görünebilir. CSV'yi herkese açık paylaşmadan önce gözden geçirin.
