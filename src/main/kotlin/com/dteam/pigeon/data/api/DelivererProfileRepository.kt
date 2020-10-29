package com.dteam.pigeon.data.api

import com.dteam.pigeon.model.DelivererProfile
import org.springframework.data.repository.CrudRepository

interface DelivererProfileRepository : CrudRepository<DelivererProfile, Long> {
    fun findByUsername(username: String): MutableList<DelivererProfile>
}