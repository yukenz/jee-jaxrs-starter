# Add Module
module add --name=org.postgresql --resources=C:\Users\YUKENZ\Downloads\postgresql-42.7.8.jar --dependencies=javax.api,javax.transaction.api
module add --name=org.jetbrains.kotlin --resources=C:\Users\YUKENZ\.m2\repository\org\jetbrains\kotlin\kotlin-stdlib\2.2.20\kotlin-stdlib-2.2.20.jar
module remove --name=org.jetbrains.kotlin

# List Class
jar -tvf "C:\Users\YUKENZ\Downloads\postgresql-42.7.8.jar"

# Register DS Driver
/subsystem=datasources/jdbc-driver=postgresql:add(driver-name=postgresql,driver-module-name=org.postgresql,driver-class-name=org.postgresql.Driver,jdbc-compliant=true)

# Register DS
/subsystem=datasources/data-source=PostgresDS:add(connection-url=jdbc:postgresql://aws-1-ap-southeast-1.pooler.supabase.com:5432/postgres)

{
    "outcome" => "success",
    "result" => {
        "allocation-retry" => undefined,
        "allocation-retry-wait-millis" => undefined,
        "allow-multiple-users" => false,
        "authentication-context" => undefined,
        "background-validation" => undefined,
        "background-validation-millis" => undefined,
        "blocking-timeout-wait-millis" => undefined,
        "capacity-decrementer-class" => undefined,
        "capacity-decrementer-properties" => undefined,
        "capacity-incrementer-class" => undefined,
        "capacity-incrementer-properties" => undefined,
        "check-valid-connection-sql" => undefined,
        "connectable" => false,
        "connection-listener-class" => undefined,
        "connection-listener-property" => undefined,
        "connection-url" => "jdbc:postgresql://aws-1-ap-southeast-1.pooler.supabase.com:5432/postgres",
        "credential-reference" => undefined,
        "datasource-class" => undefined,
        "driver-class" => "org.postgresql.Driver",
        "driver-name" => "postgresql",
        "elytron-enabled" => false,
        "enabled" => true,
        "enlistment-trace" => false,
        "exception-sorter-class-name" => "org.jboss.jca.adapters.jdbc.extensions.postgres.PostgreSQLExceptionSorter",
        "exception-sorter-module" => undefined,
        "exception-sorter-properties" => undefined,
        "flush-strategy" => undefined,
        "idle-timeout-minutes" => undefined,
        "initial-pool-size" => undefined,
        "jndi-name" => "java:/datasources/PostgresDS",
        "jta" => true,
        "max-pool-size" => undefined,
        "mcp" => "org.jboss.jca.core.connectionmanager.pool.mcp.SemaphoreConcurrentLinkedDequeManagedConnectionPool",
        "min-pool-size" => undefined,
        "new-connection-sql" => undefined,
        "password" => "Walle123!@#",
        "pool-fair" => undefined,
        "pool-prefill" => undefined,
        "pool-use-strict-min" => undefined,
        "prepared-statements-cache-size" => undefined,
        "query-timeout" => undefined,
        "reauth-plugin-class-name" => undefined,
        "reauth-plugin-properties" => undefined,
        "security-domain" => undefined,
        "set-tx-query-timeout" => false,
        "share-prepared-statements" => false,
        "spy" => false,
        "stale-connection-checker-class-name" => undefined,
        "stale-connection-checker-module" => undefined,
        "stale-connection-checker-properties" => undefined,
        "statistics-enabled" => true,
        "track-statements" => "nowarn",
        "tracking" => false,
        "transaction-isolation" => undefined,
        "url-delimiter" => undefined,
        "url-selector-strategy-class-name" => undefined,
        "use-ccm" => true,
        "use-fast-fail" => false,
        "use-java-context" => true,
        "use-try-lock" => undefined,
        "user-name" => "postgres.sydptikfsfpbuccfhjda",
        "valid-connection-checker-class-name" => "org.jboss.jca.adapters.jdbc.extensions.postgres.PostgreSQLValidConnec
tionChecker",
        "valid-connection-checker-module" => undefined,
        "valid-connection-checker-properties" => undefined,
        "validate-on-match" => true,
        "connection-properties" => undefined,
        "statistics" => undefined
    }
}