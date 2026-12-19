-- Zapytanie 1: filtrowanie z użyciem funkcji na kolumnie data_zam 

EXPLAIN ANALYZE 

SELECT id, klient_id, kwota, data_zam 

FROM zamowienia 

WHERE EXTRACT(YEAR FROM data_zam) = 2025 

  AND kwota > 400; 

 

-- Zapytanie 2: podzapytanie w SELECT zależne od wiersza z tabeli klienci 

EXPLAIN ANALYZE 

SELECT k.email, 

       (SELECT COUNT(*) FROM zamowienia z WHERE z.klient_id = k.id) AS ile_zamowien 

FROM klienci k 

WHERE k.miasto = 'Rzeszów'; 