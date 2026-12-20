\set ON_ERROR_STOP on
\getenv keycloak_db_password KEYCLOAK_DB_PASSWORD

CREATE ROLE keycloak LOGIN PASSWORD :'keycloak_db_password';

CREATE DATABASE keycloak OWNER keycloak;

REVOKE CONNECT ON DATABASE keycloak FROM PUBLIC;
