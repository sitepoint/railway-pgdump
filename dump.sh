#!/bin/sh
set -eu

NEW="db-$(date +%F-%H%M).dump"

pg_dump "$DATABASE_URL" -Fc -f /tmp/db.dump
aws s3 cp /tmp/db.dump "s3://$BUCKET/$NEW" --endpoint-url "$ENDPOINT"

# Upload succeeded: delete all older db-*.dump objects.
aws s3 ls "s3://$BUCKET/" --endpoint-url "$ENDPOINT" \
  | awk '{print $4}' | grep '^db-.*\.dump$' | grep -vxF "$NEW" \
  | while read -r key; do
      aws s3 rm "s3://$BUCKET/$key" --endpoint-url "$ENDPOINT"
    done

echo done
