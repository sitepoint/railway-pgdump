FROM postgres:16
RUN apt-get update && apt-get install -y awscli && rm -rf /var/lib/apt/lists/*
CMD sh -c 'pg_dump "$DATABASE_URL" -Fc -f /tmp/db.dump && \
  aws s3 cp /tmp/db.dump "s3://$BUCKET/db-$(date +%F).dump" --endpoint-url "$ENDPOINT" && \
  echo done && sleep infinity'
