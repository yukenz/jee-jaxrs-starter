# Add Module
module add \
--name=org.postgresql \
--resources=C:\Users\YUKENZ\Downloads\postgresql-42.7.8.jar \
--dependencies=javax.api,javax.transaction.api

# List Class
jar -tvf "C:\Users\YUKENZ\Downloads\postgresql-42.7.8.jar"

# Register DS Driver
/subsystem=datasources/jdbc-driver=postgresql:add(\
driver-name=postgresql,\
driver-module-name=org.postgresql,\
driver-class-name=org.postgresql.Driver,\
jdbc-compliant=true\
)

# Register DS
/subsystem=datasources/data-source=PostgresDS:add(\
connection-url=jdbc:postgresql://aws-1-ap-southeast-1.pooler.supabase.com:5432/postgres,\
credential-reference={store=databaseCS,alias=dbpass},\
user-name=postgres.sydptikfsfpbuccfhjda,\
allow-multiple-users=false,\
connectable=false,\
driver-class=org.postgresql.Driver,\
driver-name=postgresql,\
elytron-enabled=false,\
enabled=true,\
enlistment-trace=false,\
exception-sorter-class-name=org.jboss.jca.adapters.jdbc.extensions.postgres.PostgreSQLExceptionSorter,\
jndi-name=java:/datasources/PostgresDS,\
jta=true,\
mcp=org.jboss.jca.core.connectionmanager.pool.mcp.SemaphoreConcurrentLinkedDequeManagedConnectionPool,\
set-tx-query-timeout=false,\
share-prepared-statements=false,\
spy=false,\
statistics-enabled=true,\
track-statements=nowarn,\
tracking=false,\
use-ccm=true,\
use-fast-fail=false,\
use-java-context=true,\
valid-connection-checker-class-name=org.jboss.jca.adapters.jdbc.extensions.postgres.PostgreSQLValidConnectionChecker,\
validate-on-match=true\
)