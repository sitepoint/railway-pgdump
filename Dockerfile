FROM postgres:16
RUN apt-get update && apt-get install -y awscli && rm -rf /var/lib/apt/lists/*
COPY dump.sh /dump.sh
RUN chmod +x /dump.sh
CMD ["/dump.sh"]
