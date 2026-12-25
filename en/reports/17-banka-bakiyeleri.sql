-- Debit, credit and balance of bank accounts. Amounts are in the account currency
-- Check the direction with a known transaction: debit is taken as money in and credit as money out.
SELECT b.BANKA_ADI, h.HESAP_NO, h.TANIMI,
       SUM(COALESCE(x.TUTAR_BORC, 0)) AS DEBIT, SUM(COALESCE(x.TUTAR_ALACAK, 0)) AS CREDIT,
       SUM(COALESCE(x.TUTAR_BORC, 0) - COALESCE(x.TUTAR_ALACAK, 0)) AS BALANCE
FROM BANKAHR x
JOIN BANKA_HESAP h ON h.BLKODU = x.BLHSKODU
LEFT JOIN BANKA_ADI b ON b.BLKODU = h.BLBNKODU
WHERE COALESCE(x.SILINDI, 0) = 0
GROUP BY b.BANKA_ADI, h.HESAP_NO, h.TANIMI
ORDER BY 1, 2;
