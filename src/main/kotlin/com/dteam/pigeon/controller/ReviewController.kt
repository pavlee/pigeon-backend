package com.dteam.pigeon.controller

import com.dteam.pigeon.data.api.ReviewRepository
import com.dteam.pigeon.data.api.ReviewRepositoryCustom
import com.dteam.pigeon.dto.PageableDTO
import com.dteam.pigeon.model.DelivererProfile
import com.dteam.pigeon.model.Review
import com.dteam.pigeon.model.UserProfile
import com.dteam.pigeon.model.pojo.security.User
import com.dteam.pigeon.service.UserService
import org.springframework.data.domain.PageRequest
import org.springframework.data.domain.Pageable
import org.springframework.data.domain.Sort
import org.springframework.web.bind.annotation.*
import java.util.*

@RestController
@RequestMapping("reviews")
class ReviewController(private val reviews: ReviewRepositoryCustom,
                       private val reviewRepository: ReviewRepository,
                       private val userService: UserService,
                       private val user: User) {

    @GetMapping
    fun getReviews(
            @RequestParam(value = "page", defaultValue = "0") page: Int,
            @RequestParam(value = "pageSize", defaultValue = "12") pageSize: Int,
            @RequestParam(value = "sortColumn", defaultValue = "createdDate") sortColumn: String,
            @RequestParam(value = "sortDirection", defaultValue = "DESC") sortDirection: Sort.Direction,
            @RequestParam(value = "username", required = true) username: String): PageableDTO {
        val sort = Sort.by(sortDirection, sortColumn)
        val pagination: Pageable = PageRequest.of(page, pageSize, sort)
        val result = reviews.findByUsername(username, pagination)
        val totalPages = result.totalPages
        val pageable = PageableDTO()
        pageable.page = page
        pageable.pageSize = pageSize
        pageable.totalPages = totalPages
        pageable.list = result.content
        return pageable
    }

    @PostMapping(path = ["/{username}"])
    fun createReview(@RequestBody(required = true) review: Review,
                     @PathVariable("username") username: String) {
        val profile = userService.getUser(username)
        if (profile is UserProfile) {
            review.user = profile
        } else {
            review.deliverer = profile as DelivererProfile
        }
        val now = Date()
        review.createdDate = now
        review.modifiedDate = now
        review.postedBy = user.username
        reviewRepository.save(review)
    }

    @DeleteMapping(path = ["/{id}"])
    fun deleteReview(@PathVariable("id") id: Long) {
        reviewRepository.deleteById(id)
    }
}