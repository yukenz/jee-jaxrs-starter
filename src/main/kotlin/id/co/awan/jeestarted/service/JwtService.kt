package id.co.awan.jeestarted.service

import com.nimbusds.jose.*
import com.nimbusds.jose.crypto.RSASSASigner
import jakarta.enterprise.context.ApplicationScoped
import jakarta.json.Json
import jakarta.json.JsonArrayBuilder
import jakarta.json.JsonObjectBuilder
import java.nio.file.Files
import java.nio.file.Path
import java.security.KeyStore
import java.security.PrivateKey

@ApplicationScoped
class JwtService {

    private val TOKEN_VALIDITY: Int = 14400;
    private val ISSUER: String = "quickstart-jwt-issuer";
    private val AUDIENCE: String = "jwt-audience";

    fun getPrivateKey(): PrivateKey {
        val configDir = System.getProperty("jboss.home.dir")
        val keyStore = Path.of(configDir, "stores","jwt.keystore")
        val password = "Just4Dr3am".toCharArray()
        val passwordAlias = "Just4N00b".toCharArray()
        val alias = "jwt-auth"
        try {
            Files.newInputStream(keyStore).use { `in` ->
                val ks = KeyStore.getInstance("BKS")
                ks.load(`in`, password)
                val key = ks.getKey(alias, passwordAlias)
                if (key is PrivateKey) {
                    return key
                }
            }
        } catch (e: Exception) {
            throw ExceptionInInitializerError(e)
        }

        throw ExceptionInInitializerError("Could not load keystore")
    }

    fun createJwt(subject: String, vararg role: String): String {
        val signer: JWSSigner = RSASSASigner(getPrivateKey())
        val rolesBuilder: JsonArrayBuilder = Json.createArrayBuilder(role.asList())
        val claimsBuilder: JsonObjectBuilder = Json.createObjectBuilder()
            .add("sub", subject)
            .add("iss", ISSUER)
            .add("aud", AUDIENCE)
            .add("groups", rolesBuilder.build())
            .add("exp", ((System.currentTimeMillis() / 1000) + TOKEN_VALIDITY))

        val jwsObject = JWSObject(
            JWSHeader.Builder(JWSAlgorithm.RS256)
                .type(JOSEObjectType("jwt")).build(),
            Payload(claimsBuilder.build().toString())
        )

        jwsObject.sign(signer)

        return jwsObject.serialize()
    }

}