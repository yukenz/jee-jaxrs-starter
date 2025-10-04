package id.co.awan.jeestarted.service

import jakarta.enterprise.context.ApplicationScoped
import jakarta.ws.rs.client.ClientBuilder
import jakarta.ws.rs.core.HttpHeaders
import jakarta.ws.rs.core.MediaType
import jakarta.ws.rs.core.MultivaluedHashMap
import org.jboss.resteasy.client.jaxrs.ResteasyClientBuilder
import org.jboss.resteasy.client.jaxrs.engines.PassthroughTrustManager
import java.net.URI
import java.security.SecureRandom
import java.util.concurrent.CompletableFuture
import javax.net.ssl.SSLContext
import javax.net.ssl.TrustManager

@ApplicationScoped
class ClientService {

    fun ping(): String {

        val sslContext = SSLContext.getInstance("SSL")
        sslContext.init(
            null,
            arrayOf<TrustManager>(PassthroughTrustManager()),
            SecureRandom.getInstanceStrong()
        )

        ResteasyClientBuilder.newBuilder()
            .sslContext(sslContext)

        val asyncRequest = ClientBuilder.newClient()
            .target(URI.create("https://jsonplaceholder.typicode.com/todos/1"))
            .request()
            .headers(
                MultivaluedHashMap(
                    mapOf(
                        HttpHeaders.CONTENT_TYPE to MediaType.APPLICATION_JSON,
                        HttpHeaders.ACCEPT to MediaType.APPLICATION_JSON,
                    )
                )
            )
            .async()
            .get(String::class.java)

        return asyncRequest.get()
    }

//    fun ping2(): String {
//
//        val sslContext = SSLContext.getInstance("SSL")
//        sslContext.init(
//            null,
//            arrayOf<TrustManager>(PassthroughTrustManager()),
//            SecureRandom.getInstanceStrong()
//        )
//
//        val client = RestClientBuilder.newBuilder()
//            .sslContext(sslContext)
//            .baseUrl(URI.create("https://jsonplaceholder.typicode.com").toURL())
//            .build(TestJsonClient::class.java)
//
//        val result = client.getOneAsync().toCompletableFuture()
//        CompletableFuture.allOf(result)
//
//        return result.get();
//    }


}