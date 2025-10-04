set WFLY_HOME=C:\Program Files\Java\wildfly-37.0.1.Final
cd %WFLY_HOME%

# Edit java.security
security.provider.1=SUN
security.provider.2=org.bouncycastle.jce.provider.BouncyCastleProvider
security.provider.3=SunRsaSign
security.provider.4=SunEC
security.provider.5=SunJSSE
security.provider.6=SunJCE
security.provider.7=SunJGSS
security.provider.8=SunSASL
security.provider.9=XMLDSig
security.provider.10=SunPCSC
security.provider.11=JdkLDAP
security.provider.12=JdkSASL
security.provider.13=SunMSCAPI
security.provider.14=SunPKCS11

# Register to standalone.xml

## https://www.thalesdocs.com/gphsm/integrations/guides/jboss_application_server/index.html
## Custom <provider-loader name="bouncycastle" module="org.wildfly.bouncycastle" class-names="org.bouncycastle.jce.provider.BouncyCastleProvider"/>
/subsystem=elytron/provider-loader=bouncycastle:add(
module=org.wildfly.bouncycastle,\
class-names=org.bouncycastle.jce.provider.BouncyCastleProvider\
)

## Built-in <provider-loader name="bouncycastle" module="org.bouncycastle"/>
/subsystem=elytron/provider-loader=bouncycastle:add(module=org.bouncycastle)

# Aggregate Register
/subsystem=elytron/aggregate-providers=combined-providers:write-attribute(name=providers,value=[elytron,openssl,bouncycastle])
/subsystem=elytron/aggregate-providers=combined-providers:read-resource()

# Generate Key Pair
keytool -genkeypair -alias jbosskey -keyalg RSA -keysize 2048 -sigalg SHA256withRSA -keypass SslN00b123 -keystore ssl.bks -storetype BKS -storepass SslN00b123 -providerpath "C:\Users\YUKENZ\Downloads\bouncycastle\bcprov-jdk18on-1.82.jar" -providerclass org.bouncycastle.jce.provider.BouncyCastleProvider  -J-cp -J"C:\Users\YUKENZ\Downloads\bouncycastle\bcprov-jdk18on-1.82.jar" -dname "CN=Yuyun Purniawan, OU=IT Dev, O=OneLabs, L=Jakarta Pusat, S=DKI Jakarta, C=ID"

# Gen CSR
keytool -certreq -alias jbosskey -sigalg SHA256withRSA -file ssl.csr -keystore ssl.bks -storetype BKS -providerpath "C:\Users\YUKENZ\Downloads\bouncycastle\bcprov-jdk18on-1.82.jar" -providerclass org.bouncycastle.jce.provider.BouncyCastleProvider  -J-cp -J"C:\Users\YUKENZ\Downloads\bouncycastle\bcprov-jdk18on-1.82.jar"

# Import CA (root.cer)
keytool -trustcacerts -importcert -alias rootca -file root.cer -keystore ssl.bks -storetype BKS -storepass SslN00b123 -providerpath "C:\Users\YUKENZ\Downloads\bouncycastle\bcprov-jdk18on-1.82.jar" -providerclass org.bouncycastle.jce.provider.BouncyCastleProvider  -J-cp -J"C:\Users\YUKENZ\Downloads\bouncycastle\bcprov-jdk18on-1.82.jar"

# Sign CSR then get certchain.p7

# Import Chain (certchain.p7)
keytool -trustcacerts -importcert -alias jbosskey -file certchain.p7b -keystore ssl.bks -storetype BKS -storepass SslN00b123 -providerpath "C:\Users\YUKENZ\Downloads\bouncycastle\bcprov-jdk18on-1.82.jar" -providerclass org.bouncycastle.jce.provider.BouncyCastleProvider  -J-cp -J"C:\Users\YUKENZ\Downloads\bouncycastle\bcprov-jdk18on-1.82.jar"

# Insert p7b to Trustore
keytool -importcert -file ssl.cer -alias jbosskey -keystore ssl_truststore.jks -storetype JKS -storepass SslN00b123
keytool -importcert -file ssl_ca.cer -alias rootca -keystore ssl_truststore.jks -storetype JKS -storepass SslN00b123

# List
keytool -list -v -keystore ssl.bks -storetype BKS -storepass SslN00b123 -providerpath "C:\Users\YUKENZ\Downloads\bouncycastle\bcprov-jdk18on-1.82.jar" -providerclass org.bouncycastle.jce.provider.BouncyCastleProvider  -J-cp -J"C:\Users\YUKENZ\Downloads\bouncycastle\bcprov-jdk18on-1.82.jar"

# Register Keystore
/subsystem=elytron/key-store=sslKS:add(path=stores/ssl.bks,relative-to=jboss.home.dir,type=BKS,credential-reference={store=keystoreCS,alias=sslpass})

# Register KeyManager
/subsystem=elytron/key-manager=sslKM:add(key-store=sslKS,credential-reference={store=keystoreCS,alias=sslpass})
# Register server-ssl-contexts
/subsystem=elytron/server-ssl-context=sslBouncyCastleSSC:add(key-manager=sslKM)

# Edit https listener
(Configuration ⇒ Subsystems ⇒ Web ⇒ Server ⇒ default-server ⇒ Listener ⇒ HTTPS Listener)
/subsystem=undertow/server=default-server/https-listener=https:write-attribute(name=ssl-context,value=sslBouncyCastleSSC)