package id.co.awan.jeestarted.event.subscriber

import id.co.awan.jeestarted.model.Chain
import id.co.awan.jeestarted.repository.ChainRepository
import jakarta.annotation.PostConstruct
import jakarta.enterprise.context.ApplicationScoped
import jakarta.enterprise.event.ObservesAsync
import jakarta.inject.Inject
import org.jboss.logging.Logger

@ApplicationScoped
class ChainSubscriber {

    @Inject
    private lateinit var log: Logger

    @Inject
    private lateinit var chainRepository: ChainRepository

    @PostConstruct
    fun init() {
    }

    fun subscribe(
        @ObservesAsync chain: Chain
    ) {
        log.info("Try to add chain: ${chain.chainName}")
        try {
            Thread.sleep(2000)
            log.info("Chain added: ${chain.chainName}")
        } catch (e: InterruptedException) {
            log.info("Chain add failed: ${chain.chainName}")
        }
    }

}