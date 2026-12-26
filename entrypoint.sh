#!/bin/bash
set -e

echo 'Running database migrations...'
python manage.py migrate --noinput

echo 'Loading seed data...'
python manage.py loaddata fixtures/*.json || echo 'No fixtures found or seed failed, continuing...'

exec "$@"