package id.co.awan.jeestarted.controller

import jakarta.annotation.security.RolesAllowed
import jakarta.inject.Inject
import jakarta.ws.rs.GET
import jakarta.ws.rs.Path
import jakarta.ws.rs.Produces
import jakarta.ws.rs.core.Context
import jakarta.ws.rs.core.MediaType
import jakarta.ws.rs.core.Response
import jakarta.ws.rs.core.SecurityContext
import org.eclipse.microprofile.jwt.JsonWebToken
import org.jboss.logging.Logger
import java.security.Principal


@Path("/secured")
class SecuredController {

    final val log = Logger.getLogger(this.javaClass)

    @Inject
    private lateinit var jwt: JsonWebToken


    @GET
    @RolesAllowed("Subscriber")
    @Produces(MediaType.TEXT_PLAIN)
    fun doGet(@Context ctx: SecurityContext): Response {


        val principal: Principal? = ctx.userPrincipal
        val caller = if (principal == null) "anonymous" else principal.name

        log.infof("%s has been authenticated", caller)

        return Response.ok("Hello, $caller! You are authenticated.").build()
    }

}