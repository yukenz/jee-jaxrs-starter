package id.co.awan.jeestarted.producer

import jakarta.enterprise.context.Dependent
import jakarta.enterprise.inject.Produces
import jakarta.enterprise.inject.spi.InjectionPoint
import org.jboss.logging.Logger


@Dependent
class LoggerProducer {

    @Produces
    fun produceLogger(injectionPoint: InjectionPoint): Logger {
        return Logger.getLogger(injectionPoint.member.declaringClass.getName())
    }

}