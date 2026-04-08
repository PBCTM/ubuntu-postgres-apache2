FROM postgres
ENV POSTGRES_USER="postgres"
ENV POSTGRES_DB="postgres"
ENV POSTGRES_PASSWORD="Support7"

ENV POSTGRES_APPUSER="ctmuser"
ENV POSTGRES_APPPASS="Support7"
ENV POSTGRES_APPDB="ctmdb"

COPY init-user-db.sh /docker-entrypoint-initdb.d/init-user-db.sh