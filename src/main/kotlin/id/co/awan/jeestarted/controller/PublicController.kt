package id.co.awan.jeestarted.controller

import id.co.awan.jeestarted.event.publisher.ChainPublisher
import id.co.awan.jeestarted.model.Chain
import id.co.awan.jeestarted.service.ClientService
import id.co.awan.jeestarted.service.JwtService
import jakarta.annotation.PostConstruct
import jakarta.inject.Inject
import jakarta.json.Json
import jakarta.ws.rs.*
import jakarta.ws.rs.core.MediaType
import jakarta.ws.rs.core.Response
import org.jboss.logging.Logger
import java.security.Security


@Path("/public")
class PublicController {

    @Inject
    private lateinit var log: Logger

    @Inject
    private lateinit var jwtService: JwtService

    @Inject
    private lateinit var clientService: ClientService

    @Inject
    private lateinit var chainPublisher: ChainPublisher

    private lateinit var masterKeyWallet: String

    @PostConstruct
    fun init() {
        masterKeyWallet = System.getProperty("web3.mdw.master.key.wallet")
    }

    @GET
    @Path("/token")
    @Consumes(MediaType.APPLICATION_FORM_URLENCODED)
    fun getJwt(@QueryParam("username") username: String, @QueryParam("password") password: String): Response? {
        log.info("Authenticating $username")
        try {
            log.info("Generating JWT for org.jboss.user $username")
            val token: String = jwtService.createJwt(username, "admin", "customer")
            return Response.ok(
                Json.createObjectBuilder()
                    .add("token", token)
                    .build()
            ).build()
        } catch (e: Exception) {
            log.info(e.message)
        }
        return Response.status(Response.Status.UNAUTHORIZED).build()
    }

    @GET
    @Path("/master-key")
    @Consumes(MediaType.APPLICATION_FORM_URLENCODED)
    fun getprop(): Response? {
        log.info("got $masterKeyWallet")
        return Response.ok(masterKeyWallet).build();
    }

    @GET
    @Path("/client")
    @Produces(MediaType.APPLICATION_JSON)
    fun restClient(): Response? {
        val ping = clientService.ping()
        return Response.ok(ping).build();
    }

    @GET
    @Path("/publish")
    @Produces(MediaType.APPLICATION_JSON)
    fun publish(): Response? {
        val chain = Chain()
        chain.chainName = "Test"
        chainPublisher.publish(chain)
        return Response.ok("{}").build();
    }

    @GET
    @Path("/sc-provicer")
    @Produces(MediaType.APPLICATION_JSON)
    fun scProv(): Response {

        val securityProvidersName = Security.getProviders()
            .map { it.name }

        return Response.ok(securityProvidersName).build();
    }

}