package id.co.awan.jeestarted.controller

import com.nimbusds.jwt.JWTParser
import jakarta.ws.rs.GET
import jakarta.ws.rs.HeaderParam
import jakarta.ws.rs.Path
import jakarta.ws.rs.Produces
import jakarta.ws.rs.core.MediaType
import jakarta.ws.rs.core.Response
import jakarta.ws.rs.core.SecurityContext
import org.jboss.logging.Logger
import java.text.ParseException

@Path("/secured")
class SecuredController {

    private val log = Logger.getLogger(this::class.java);

    @GET
    @Path("/admin")
    @Produces(MediaType.TEXT_PLAIN)
    fun admin(): String {
        return "Hello admin!"
    }

    @GET
    @Path("/customer")
    @Produces(MediaType.TEXT_PLAIN)
    fun customer(securityContext: SecurityContext): String {
        val userPrincipal = securityContext.userPrincipal
        return "Hello ${userPrincipal.name}!"
    }

    @GET
    @Path("/claims")
    @Produces(MediaType.TEXT_PLAIN)
    fun claims(
        @HeaderParam("Authorization") auth: String?
    ): Response? {
        if (auth != null && auth.startsWith("Bearer ")) {
            try {
                val j = JWTParser.parse(auth.substring(7))
                return Response.ok(j.getJWTClaimsSet().getClaims())
                    .build() //Note: nimbusds converts token expiration time to milliseconds
            } catch (e: ParseException) {
                log.warn(e.toString())
                return Response.status(400).build()
            }
        }
        return Response.noContent().build() //no jwt means no claims to extract
    }

}