-- Banka hesaplarının borç, alacak ve bakiyesi. Tutarlar hesabın para birimindedir
-- Yönü bilinen bir hareketle kontrol edin: burada borç hesaba giriş, alacak çıkış kabul edildi.
SELECT b.BANKA_ADI, h.HESAP_NO, h.TANIMI,
       SUM(COALESCE(x.TUTAR_BORC, 0)) AS BORC, SUM(COALESCE(x.TUTAR_ALACAK, 0)) AS ALACAK,
       SUM(COALESCE(x.TUTAR_BORC, 0) - COALESCE(x.TUTAR_ALACAK, 0)) AS BAKIYE
FROM BANKAHR x
JOIN BANKA_HESAP h ON h.BLKODU = x.BLHSKODU
LEFT JOIN BANKA_ADI b ON b.BLKODU = h.BLBNKODU
WHERE COALESCE(x.SILINDI, 0) = 0
GROUP BY b.BANKA_ADI, h.HESAP_NO, h.TANIMI
ORDER BY 1, 2;
