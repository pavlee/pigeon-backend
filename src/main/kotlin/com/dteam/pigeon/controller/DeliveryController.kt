package com.dteam.pigeon.controller

import com.dteam.pigeon.data.api.DeliveryRepository
import com.dteam.pigeon.dto.PageableDTO
import com.dteam.pigeon.model.DelivererProfile
import com.dteam.pigeon.model.Delivery
import com.dteam.pigeon.model.UserProfile
import com.dteam.pigeon.model.pojo.security.User
import com.dteam.pigeon.service.UserService
import org.springframework.beans.factory.annotation.Autowired
import org.springframework.data.domain.PageRequest
import org.springframework.data.domain.Pageable
import org.springframework.data.domain.Sort
import org.springframework.web.bind.annotation.*
import java.util.*

@RestController
@RequestMapping("deliveries")
open class DeliveryController @Autowired constructor(private val deliveries: DeliveryRepository,
                                                     private val user: User,
                                                     private val userService: UserService) {

    @GetMapping
    fun getDeliveries(
            @RequestParam(value = "page", defaultValue = "0") page: Int,
            @RequestParam(value = "pageSize", defaultValue = "12") pageSize: Int,
            @RequestParam(value = "sortColumn", defaultValue = "createdDate") sortColumn: String,
            @RequestParam(value = "sortDirection", defaultValue = "DESC") sortDirection: Sort.Direction): PageableDTO {
        val sort = Sort.by(sortDirection, sortColumn)
        val pagination: Pageable = PageRequest.of(page, pageSize, sort)
        val result = deliveries.findAllCustom(pagination)
        val totalPages = result.totalPages
        val pageable = PageableDTO()
        pageable.page = page
        pageable.pageSize = pageSize
        pageable.totalPages = totalPages
        pageable.list = result.content
        return pageable
    }

    @PostMapping
    fun createDelivery(@RequestBody(required = true) delivery: Delivery) {
        val profile = userService.getUser(user)
        if (profile is UserProfile) {
            delivery.user = profile
        } else {
            delivery.deliverer = profile as DelivererProfile
        }
        delivery.createdDate = Date()
        delivery.visible = false
        delivery.deleted = false
        deliveries.save(delivery)
    }

    @DeleteMapping(path = ["/{id}"])
    fun deleteDelivery(@PathVariable("id") id: Long) {
        deliveries.deleteById(id)
    }
}