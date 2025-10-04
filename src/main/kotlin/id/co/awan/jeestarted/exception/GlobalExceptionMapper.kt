package id.co.awan.jeestarted.exception

import jakarta.inject.Inject
import jakarta.ws.rs.core.HttpHeaders
import jakarta.ws.rs.core.MediaType
import jakarta.ws.rs.core.Response
import jakarta.ws.rs.ext.ExceptionMapper
import jakarta.ws.rs.ext.Provider
import org.jboss.logging.Logger

@Provider
class GlobalExceptionMapper : ExceptionMapper<Throwable> {

    @Inject
    private lateinit var log: Logger

    override fun toResponse(e: Throwable): Response? {

        log.error("Error Happen", e)

        return Response
            .status(Response.Status.INTERNAL_SERVER_ERROR)
            .header(HttpHeaders.CONTENT_TYPE, MediaType.APPLICATION_JSON)
            .entity(mapOf("error" to (e.message ?: e.cause?.toString())))
            .build()

    }
}