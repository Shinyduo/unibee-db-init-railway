FROM mysql:8.0-debian

COPY structure.sql /structure.sql
COPY init.sh /init.sh
RUN chmod +x /init.sh

ENTRYPOINT ["/init.sh"]
