DROP TABLE IF EXISTS orders;
CREATE TABLE orders (
    id          bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    customer_id integer NOT NULL,
    total_cents integer NOT NULL CHECK (total_cents >= 0),
    created_at  timestamptz NOT NULL DEFAULT now()
);
INSERT INTO orders (customer_id, total_cents, created_at)
SELECT g % 5000, (g * 37) % 100000, now() - (g || ' minutes')::interval
FROM generate_series(1, 200000) AS g;
ANALYZE orders;
