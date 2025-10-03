package id.co.awan.jeestarted

import jakarta.ws.rs.ApplicationPath
import jakarta.ws.rs.GET
import jakarta.ws.rs.Path
import jakarta.ws.rs.Produces
import jakarta.ws.rs.core.Application
import jakarta.ws.rs.core.MediaType
import org.eclipse.microprofile.auth.LoginConfig

@ApplicationPath("/")
@Path("/")
@LoginConfig(authMethod = "MP-JWT", realmName = "MP JWT Realm")
class JeeStarted : Application() {

    @GET
    @Produces(MediaType.TEXT_PLAIN)
    fun doGet(): String {
        return "MicroProfile JWT quickstart deployed successfully. You can find the available operations in the included README file."
    }
}