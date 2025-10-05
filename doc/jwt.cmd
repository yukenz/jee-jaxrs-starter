### Setup

# Setup KeyStore
(Configuration ⇒ Subsystems ⇒ Security ⇒ Other Settings ⇒ Stores ⇒ Key Store)
/subsystem=elytron/key-store=jwtKS:add(type="BKS", relative-to=jboss.home.dir, path=stores/jwt.bks, credential-reference={store=keystoreCS,alias=kspass})
/subsystem=elytron/key-store=jwtKS:generate-key-pair(alias=jwt-auth, algorithm=RSA, key-size=2048, validity=365, credential-reference={store=keystoreCS,alias=ksjwtpass}, distinguished-name="CN=localhost")
/subsystem=elytron/key-store=jwtKS:export-certificate(alias=jwt-auth, relative-to=jboss.home.dir, path=stores/jwt.bks, pem=true)
/subsystem=elytron/key-store=jwtKS:store

# Setup Token Realm
(Configuration ⇒ Subsystems ⇒ Security ⇒ Security Realms ⇒ Security Realms ⇒ Token Realm)
/subsystem=elytron/token-realm=JwtRealm:add(jwt={issuer=["quickstart-jwt-issuer"], audience=["jwt-audience"], key-store=jwtKS, certificate="jwt-auth"}, principal-claim="sub")
# Setup Security Domain
(Configuration ⇒ Subsystems ⇒ Security ⇒ Other Settings ⇒ SSL ⇒ Security Domain)
(Configuration ⇒ Subsystems ⇒ Security ⇒ Security Realms ⇒ Security Realms ⇒ Token Realm) = JwtRealm
(Configuration ⇒ Subsystems ⇒ Security ⇒ Mappers / Decoders ⇒ Role Decoder ⇒ Simple Role Decoder) = groups-to-roles
(Configuration ⇒ Subsystems ⇒ Security ⇒ Mappers / Decoders ⇒ Permission Mapper ⇒ Simple Permission Mapper) = default-permission-mapper
/subsystem=elytron/security-domain=JwtDomain:add(realms=[{realm=JwtRealm, role-decoder=groups-to-roles}], permission-mapper=default-permission-mapper, default-realm=JwtRealm)

# Setup Auth Factory
(Configuration ⇒ Subsystems ⇒ Security ⇒ Factories / Transformers ⇒ HTTP Factories ⇒ HTTP Authentication Factory)
/subsystem=elytron/http-authentication-factory=jwt-http-authentication:add(security-domain=JwtDomain, http-server-mechanism-factory=global, mechanism-configurations=[{mechanism-name="BEARER_TOKEN", mechanism-realm-configurations=[{realm-name="JwtRealm"}]}])

# Register Auth Factory to Undertow
(Configuration ⇒ Subsystems ⇒ Web ⇒ Application Security Domain ⇒ other ⇒ HTTP Authentication Factory)
batch
/subsystem=undertow/application-security-domain=jaxrs-jwt:undefine-attribute(name=security-domain)
/subsystem=undertow/application-security-domain=jaxrs-jwt:write-attribute(name=http-authentication-factory, value=jwt-http-authentication)
/subsystem=undertow/application-security-domain=jaxrs-jwt:add(http-authentication-factory=jwt-http-authentication)
run-batch

### Revert

# Unregister Auth Factory to Undertow
batch
/subsystem=undertow/application-security-domain=jaxrs-jwt:undefine-attribute(name=http-authentication-factory)
/subsystem=undertow/application-security-domain=jaxrs-jwt:write-attribute(name=security-domain,value=ApplicationDomain)
run-batch

# Delete Auth Factory
/subsystem=elytron/http-authentication-factory=jwt-http-authentication:remove()

# Delete Security Domain
/subsystem=elytron/security-domain=JwtDomain:remove()

# Delete Token Realm
/subsystem=elytron/token-realm=JwtRealm:remove()

# Delete KeyStore
/subsystem=elytron/key-store=jwtKS:remove()
