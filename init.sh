#!/bin/bash
set -e

echo "Waiting for MySQL to be ready..."
until mysql -h "${DB_HOST}" -P "${DB_PORT}" -u "${DB_USER}" -p"${DB_PASSWORD}" -e "SELECT 1" "${DB_DATABASE}" > /dev/null 2>&1; do
  sleep 2
done

TABLE_CHECK=$(mysql -h "${DB_HOST}" -P "${DB_PORT}" -u "${DB_USER}" -p"${DB_PASSWORD}" -N -e "SELECT COUNT(*) FROM information_schema.tables WHERE table_schema='${DB_DATABASE}' AND table_name='merchant'" 2>/dev/null)

if [ "$TABLE_CHECK" = "0" ]; then
  echo "Importing UniBee schema..."
  mysql -h "${DB_HOST}" -P "${DB_PORT}" -u "${DB_USER}" -p"${DB_PASSWORD}" "${DB_DATABASE}" < /structure.sql
  echo "Schema imported successfully."
else
  echo "Schema already exists, skipping import."
fi

echo "DB init complete. Sleeping to keep container alive."
sleep infinity
