#!/usr/bin/env bash
# Usage: PGHOST=... PGUSER=... PGDATABASE=... ./run.sh  (drops and recreates table "orders")
set -euo pipefail
cd "$(dirname "$0")"
run() { psql -v ON_ERROR_STOP=1 -q "$@"; }
run -f sql/schema.sql
echo "--- before index"; run -f sql/query.sql
run -f sql/index.sql
echo "--- after index"; after=$(run -f sql/query.sql); echo "$after"
grep -q "orders_customer_created" <<<"$after" || { echo "index not used" >&2; exit 1; }
