 

DROP TABLE IF EXISTS zamowienia; 

DROP TABLE IF EXISTS klienci; 

 

CREATE TABLE klienci ( 

    id SERIAL PRIMARY KEY, 

    email TEXT UNIQUE NOT NULL, 

    miasto TEXT NOT NULL 
); 

 

CREATE TABLE zamowienia ( 

    id SERIAL PRIMARY KEY, 

    klient_id INT REFERENCES klienci(id), 

    kwota NUMERIC(10, 2) NOT NULL, 

    data_zam TIMESTAMP NOT NULL 

); 

 

INSERT INTO klienci (email, miasto) 

SELECT 

    'klient' || i || '@sklep.pl', 

    (ARRAY['Rzeszów', 'Kraków', 'Warszawa', 'Gdańsk', 'Wrocław'])[floor(random() * 5 + 1)] 

FROM generate_series(1, 10000) i; 

 

INSERT INTO zamowienia (klient_id, kwota, data_zam) 

SELECT 

    (random() * 9999 + 1)::int, 

    (random() * 500 + 10)::numeric(10, 2), 

    TIMESTAMP '2023-01-01' + (random() * 1095) * INTERVAL '1 day' 

FROM generate_series(1, 100000); 