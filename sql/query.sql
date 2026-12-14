EXPLAIN (ANALYZE, BUFFERS)
SELECT id, total_cents, created_at FROM orders
WHERE customer_id = 42 ORDER BY created_at DESC LIMIT 20;
