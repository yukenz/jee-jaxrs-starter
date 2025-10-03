package id.co.awan.jeestarted.repository

import id.co.awan.jeestarted.model.Chain
import jakarta.enterprise.context.ApplicationScoped
import jakarta.persistence.EntityManager
import jakarta.persistence.PersistenceContext


@ApplicationScoped
class ChainRepository {

    @PersistenceContext(unitName = "wallePU")
    private lateinit var em: EntityManager


    fun findById(id: Long): Chain? {
        return em.find(Chain::class.java, id)
    }

    fun findAllOrderedByName(): MutableList<Chain> {
        // using Hibernate Session and Criteria Query via Hibernate Native API
        val criteriaBuilder = em.criteriaBuilder

        val query = criteriaBuilder.createQuery(Chain::class.java)
        val chains = query.from(Chain::class.java)

        query.orderBy(criteriaBuilder.asc(chains.get<String>("chainName")))
        return em.createQuery(query).getResultList()
    }

    fun findAll(): List<Chain> {
        return em.createQuery("SELECT p FROM Chain p", Chain::class.java).resultList
    }

}