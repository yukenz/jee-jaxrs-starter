package id.co.awan.jeestarted.controller

import id.co.awan.jeestarted.model.Chain
import id.co.awan.jeestarted.repository.ChainRepository
import jakarta.inject.Inject
import jakarta.ws.rs.GET
import jakarta.ws.rs.Path
import jakarta.ws.rs.Produces
import jakarta.ws.rs.core.MediaType

@Path("/chain")
class ChainController {

    @Inject
    private lateinit var chainRepository: ChainRepository

    @GET
    @Produces(MediaType.APPLICATION_JSON)
    fun doGet(): List<Chain> {

        return chainRepository.findAll();
    }
}