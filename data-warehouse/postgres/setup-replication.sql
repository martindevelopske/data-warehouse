-- Create a dedicated user for Debezium CDC
CREATE USER debezium WITH PASSWORD 'debezium' REPLICATION LOGIN;

-- Grant read access to all tables
GRANT SELECT ON ALL TABLES IN SCHEMA public TO debezium;

-- Allow Debezium to read future tables too
ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT SELECT ON TABLES TO debezium;

-- Create replication slot for Debezium
SELECT pg_create_logical_replication_slot('debezium_slot', 'pgoutput');

-- Create publication for all tables
CREATE PUBLICATION debezium_pub FOR ALL TABLES;
