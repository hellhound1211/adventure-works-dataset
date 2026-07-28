select 
	schemaname,
	tablename
from pg_tables where schemaname not in ('pg_catalog','informaton-schema');