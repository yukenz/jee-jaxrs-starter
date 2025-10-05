package id.co.awan.jeestarted.service

import jakarta.enterprise.context.ApplicationScoped
import jakarta.inject.Inject
import jakarta.validation.ConstraintViolation
import jakarta.validation.ValidatorFactory
import java.util.stream.Collectors

@ApplicationScoped
class ValidationService {

    @Inject
    private lateinit var validatorFactory: ValidatorFactory

    fun getViolationMessages(obj: Any): String? {
        val validator = validatorFactory.validator
        val violations = validator.validate<Any?>(obj)

        if (!violations.isEmpty()) {
            return violations.stream()
                .map { violation: ConstraintViolation<Any> ->

                    var violationSource = violation.propertyPath.toString()

                    violationSource = if (violationSource.isBlank()) {
                        "Entity " + violation.invalidValue.javaClass.getSimpleName()
                    } else {
                        "Field $violationSource"
                    }

                    String.format(
                        "[%s] : %s",
                        violationSource,
                        violation.getMessage()
                    )
                }
                .collect(Collectors.joining(", "))
        } else {
            return null
        }
    }

}