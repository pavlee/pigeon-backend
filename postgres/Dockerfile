# iz ovog dockerfile-a se bilda image jer je to po dokumentaciji jedini nacin
# da se ubaci skripta za inicijalizaciju baze. Skripte se ubacaju u direktorijum docker-entrypoint-initdb.d
FROM postgres:13-alpine
COPY docker-entrypoint-initdb.d /docker-entrypoint-initdb.d
EXPOSE 5432