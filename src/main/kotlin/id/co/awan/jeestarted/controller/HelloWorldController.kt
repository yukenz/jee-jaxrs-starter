package id.co.awan.jeestarted.controller

import id.co.awan.jeestarted.repository.ChainRepository
import jakarta.inject.Inject
import jakarta.ws.rs.GET
import jakarta.ws.rs.Path
import jakarta.ws.rs.Produces
import jakarta.ws.rs.core.MediaType

@Path("/HelloWorld")
class HelloWorldController {



    @GET
    @Produces(MediaType.TEXT_PLAIN)
    fun hello(): String {
        return "Hello World!"
    }
}