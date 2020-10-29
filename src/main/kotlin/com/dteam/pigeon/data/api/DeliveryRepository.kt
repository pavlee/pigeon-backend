package com.dteam.pigeon.data.api

import com.dteam.pigeon.model.Delivery
import org.springframework.data.domain.Page
import org.springframework.data.domain.Pageable
import org.springframework.data.jpa.repository.Query
import org.springframework.data.repository.PagingAndSortingRepository
import java.util.*

interface DeliveryRepository : PagingAndSortingRepository<Delivery, Long> {

    @Query(value = "SELECT DISTINCT d FROM Delivery d LEFT JOIN FETCH d.photos", countQuery = "select count(DISTINCT d) FROM Delivery d")
    fun findAllCustom(pageable: Pageable?): Page<Delivery>

    @Query(name = "FROM Delivery d LEFT JOIN FETCH d.photos LEFT JOIN FETCH d.bids WHERE d.id = ?1")
    override fun findById(id: Long): Optional<Delivery>
}