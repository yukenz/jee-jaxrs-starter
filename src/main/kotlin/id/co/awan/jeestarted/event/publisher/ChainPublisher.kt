package id.co.awan.jeestarted.event.publisher

import id.co.awan.jeestarted.model.Chain
import jakarta.annotation.PostConstruct
import jakarta.enterprise.context.ApplicationScoped
import jakarta.enterprise.event.Event
import jakarta.inject.Inject
import org.jboss.logging.Logger

@ApplicationScoped
class ChainPublisher {

    @Inject
    private lateinit var log: Logger

    @PostConstruct
    fun init() {
    }

    @Inject
    private lateinit var chainEvent: Event<Chain>

    fun publish(chain: Chain) {
        log.info("publishing chain: ${chain.chainName}")
        chainEvent.fireAsync(chain)
    }

}