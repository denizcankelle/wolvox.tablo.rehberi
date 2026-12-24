-- Veritabanındaki tabloların sütunlarını listeler (yalnızca okuma). SQL Server içindir.
-- Yalnızca tablo adı, sütun adı, tip ve uzunluk okur; cari, stok veya belge kaydı OKUMAZ.
-- Sonucu başlıklarıyla CSV olarak kaydedin.
SELECT c.TABLE_NAME AS tablo, c.COLUMN_NAME AS alan, c.DATA_TYPE AS tip,
       c.CHARACTER_MAXIMUM_LENGTH AS uzunluk, c.ORDINAL_POSITION AS sira
FROM INFORMATION_SCHEMA.COLUMNS c
WHERE c.TABLE_NAME NOT LIKE 'PTMP%'
ORDER BY c.TABLE_NAME, c.ORDINAL_POSITION;

-- Firebird için yukarıdaki yerine bunu kullanın:
-- SELECT TRIM(r.RDB$RELATION_NAME) AS "tablo", TRIM(r.RDB$FIELD_NAME) AS "alan", CAST(f.RDB$FIELD_TYPE AS VARCHAR(10)) AS "tip",
--        f.RDB$CHARACTER_LENGTH AS "uzunluk", r.RDB$FIELD_POSITION AS "sira"
-- FROM RDB$RELATION_FIELDS r
-- JOIN RDB$FIELDS f ON f.RDB$FIELD_NAME = r.RDB$FIELD_SOURCE
-- WHERE r.RDB$SYSTEM_FLAG = 0 AND r.RDB$RELATION_NAME NOT STARTING WITH 'PTMP'
-- ORDER BY 1, 5
