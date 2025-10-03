### Setup

# Setup KeyStore
(Configuration ⇒ Subsystems ⇒ Security ⇒ Other Settings ⇒ Stores ⇒ Key Store)
/subsystem=elytron/key-store=jwt-key-store:add(type="JKS", relative-to="jboss.server.config.dir", path="jwt.keystore", credential-reference={clear-text="secret"})
/subsystem=elytron/key-store=jwt-key-store:generate-key-pair(alias=jwt-auth, algorithm=RSA, key-size=2048, validity=365, credential-reference={clear-text="secret"}, distinguished-name="CN=localhost")
#/subsystem=elytron/key-store=jwt-key-store:export-certificate(alias=jwt-auth, path="jwt.keystore", relative-to="jboss.server.config.dir", pem=true)
/subsystem=elytron/key-store=jwt-key-store:store

# Setup Token Realm
(Configuration ⇒ Subsystems ⇒ Security ⇒ Security Realms ⇒ Security Realms ⇒ Token Realm)
/subsystem=elytron/token-realm=jwt-realm:add(jwt={issuer=["quickstart-jwt-issuer"], audience=["jwt-audience"], key-store=jwt-key-store, certificate="jwt-auth"}, principal-claim="sub")

# Setup Security Domain
(Configuration ⇒ Subsystems ⇒ Security ⇒ Other Settings ⇒ SSL ⇒ Security Domain)
(Configuration ⇒ Subsystems ⇒ Security ⇒ Security Realms ⇒ Security Realms ⇒ Token Realm) = jwt-realm
(Configuration ⇒ Subsystems ⇒ Security ⇒ Mappers / Decoders ⇒ Role Decoder ⇒ Simple Role Decoder) = groups-to-roles
(Configuration ⇒ Subsystems ⇒ Security ⇒ Mappers / Decoders ⇒ Permission Mapper ⇒ Simple Permission Mapper) = default-permission-mapper
/subsystem=elytron/security-domain=jwt-domain:add(realms=[{realm=jwt-realm, role-decoder=groups-to-roles}], permission-mapper=default-permission-mapper, default-realm=jwt-realm)

# Setup Auth Factory
(Configuration ⇒ Subsystems ⇒ Security ⇒ Factories / Transformers ⇒ HTTP Factories ⇒ HTTP Authentication Factory)
/subsystem=elytron/http-authentication-factory=jwt-http-authentication:add(security-domain=jwt-domain, http-server-mechanism-factory=global, mechanism-configurations=[{mechanism-name="BEARER_TOKEN", mechanism-realm-configurations=[{realm-name="jwt-realm"}]}])

# Register Auth Factory to Undertow
(Configuration ⇒ Subsystems ⇒ Web ⇒ Application Security Domain ⇒ other ⇒ HTTP Authentication Factory)
batch
/subsystem=undertow/application-security-domain=other:undefine-attribute(name=security-domain)
/subsystem=undertow/application-security-domain=other:write-attribute(name=http-authentication-factory, value=jwt-http-authentication)
run-batch

### Revert

# Unregister Auth Factory to Undertow
batch
/subsystem=undertow/application-security-domain=other:undefine-attribute(name=http-authentication-factory)
/subsystem=undertow/application-security-domain=other:write-attribute(name=security-domain,value=ApplicationDomain)
run-batch

# Delete Auth Factory
/subsystem=elytron/http-authentication-factory=jwt-http-authentication:remove()

# Delete Security Domain
/subsystem=elytron/security-domain=jwt-domain:remove()

# Delete Token Realm
/subsystem=elytron/token-realm=jwt-realm:remove()

# Delete KeyStore
/subsystem=elytron/key-store=jwt-key-store:remove()
