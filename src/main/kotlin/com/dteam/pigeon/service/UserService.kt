package com.dteam.pigeon.service

import com.dteam.pigeon.data.api.DelivererProfileRepository
import com.dteam.pigeon.data.api.UserProfileRepository
import com.dteam.pigeon.enums.SecurityRole
import com.dteam.pigeon.model.DelivererProfile
import com.dteam.pigeon.model.UserProfile
import com.dteam.pigeon.model.base.Profile
import com.dteam.pigeon.model.pojo.security.User
import org.springframework.stereotype.Service
import org.springframework.transaction.annotation.Transactional

@Service
@Transactional
open class UserService constructor(private val userRepository: UserProfileRepository,
                  private val delivererRepository: DelivererProfileRepository) {

    fun getUser(username: String?): Profile {
        var profile: Profile? = userRepository.findByUsername(username)!!.stream().findFirst().orElse(null)
        if (profile == null) profile = delivererRepository.findByUsername(username!!).stream().findFirst().get()
        return profile
    }

    fun getUser(user: User): Profile? {
        var profile: Profile? = null
        if (user.realmRoles!!.contains(SecurityRole.USER.name)) {
            profile = userRepository.findByUsername(user.username)!!.stream().findFirst().get()
        } else if (user.realmRoles!!.contains(SecurityRole.DELIVERER.name)) {
            profile = delivererRepository.findByUsername(user.username!!).stream().findFirst().get()
        } else {
            // FIXME throw an exception
        }
        return profile
    }

    fun saveUser(profile: Profile): Profile {
        var profile = profile
        if (profile is UserProfile) {
            profile = userRepository.save(profile)
        } else if (profile is DelivererProfile) {
            profile = delivererRepository.save(profile)
        }
        return profile
    }
}