DO
$do$
BEGIN
   IF NOT EXISTS (
      SELECT                       -- SELECT list can stay empty for this
      FROM   pg_catalog.pg_roles
      WHERE  rolname = 'keycloak') THEN

      CREATE ROLE keycloak LOGIN PASSWORD 'keycloak';
   END IF;
END
$do$;

SELECT 'CREATE DATABASE keycloak OWNER keycloak'
WHERE NOT EXISTS (SELECT FROM pg_database WHERE datname = 'keycloak')\gexec

DO
$do$
BEGIN
   IF NOT EXISTS (
      SELECT                       -- SELECT list can stay empty for this
      FROM   pg_catalog.pg_roles
      WHERE  rolname = 'pigeon') THEN

      CREATE ROLE pigeon LOGIN PASSWORD 'piggiesmalls';
   END IF;
END
$do$;

SELECT 'CREATE DATABASE pigeon OWNER pigeon'
WHERE NOT EXISTS (SELECT FROM pg_database WHERE datname = 'pigeon')\gexec

\c pigeon;
create schema if not exists main;
alter schema main owner to pigeon;

create schema if not exists codelist;
alter schema codelist owner to pigeon;