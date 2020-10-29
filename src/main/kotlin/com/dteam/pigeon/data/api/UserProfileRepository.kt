package com.dteam.pigeon.data.api

import com.dteam.pigeon.model.UserProfile
import org.springframework.data.repository.CrudRepository

interface UserProfileRepository : CrudRepository<UserProfile?, Long?> {
    fun findByUsername(username: String?): MutableList<UserProfile?>?
}