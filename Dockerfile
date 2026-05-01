FROM mysql:8.0-debian

RUN apt-get update && apt-get install -y --no-install-recommends curl && rm -rf /var/lib/apt/lists/*

RUN curl -sL "https://raw.githubusercontent.com/UniBee-Billing/unibee/main/mysql/structure.sql" -o /structure.sql

COPY init.sh /init.sh
RUN chmod +x /init.sh

ENTRYPOINT ["/init.sh"]
