package com.dteam.pigeon.data.impl

import com.dteam.pigeon.data.api.ReviewRepositoryCustom
import com.dteam.pigeon.model.Review
import org.springframework.data.domain.Page
import org.springframework.data.domain.PageImpl
import org.springframework.data.domain.Pageable
import org.springframework.stereotype.Service
import javax.persistence.EntityManager
import javax.persistence.PersistenceContext

@Service
open class ReviewRepositoryCustomImpl(@PersistenceContext private val em: EntityManager) : ReviewRepositoryCustom {

    override fun findByUsername(username: String, pageable: Pageable): Page<Review> {
        val queryBase = "FROM Review r"
        var query = "SELECT r $queryBase"
        val countQuery = "SELECT COUNT(r) $queryBase"
        val sort = pageable.sort.get().findFirst().orElse(null)
        if (sort != null) {
            query += " ORDER BY " + sort.property + " " + sort.direction.name
        }
        val reviews = em.createQuery(query, Review::class.java)
                .setFirstResult(pageable.offset.toInt())
                .setMaxResults(pageable.pageSize)
                .resultList
        val totalCount = em.createQuery(countQuery, Long::class.java)
                .singleResult
        return PageImpl(reviews, pageable, totalCount)
    }
}