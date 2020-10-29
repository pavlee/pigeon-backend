package com.dteam.pigeon.data.api

import com.dteam.pigeon.model.Review
import org.springframework.data.domain.Page
import org.springframework.data.domain.Pageable

interface ReviewRepositoryCustom {
    fun findByUsername(username: String, pageable: Pageable): Page<Review>
}