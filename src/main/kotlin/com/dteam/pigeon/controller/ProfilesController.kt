package com.dteam.pigeon.controller

import com.dteam.pigeon.data.api.DelivererProfileRepository
import com.dteam.pigeon.data.api.UserProfileRepository
import com.dteam.pigeon.model.DelivererProfile
import com.dteam.pigeon.model.UserProfile
import com.dteam.pigeon.model.base.Profile
import com.dteam.pigeon.service.KeycloakAdminClient
import com.dteam.pigeon.service.UserService
import org.keycloak.representations.idm.CredentialRepresentation
import org.springframework.beans.factory.annotation.Autowired
import org.springframework.http.HttpStatus
import org.springframework.web.bind.annotation.*
import org.springframework.web.server.ResponseStatusException
import java.util.*

@RestController
@RequestMapping("profile")
class ProfilesController {
    @Autowired
    private val deliverers: DelivererProfileRepository? = null

    @Autowired
    private val users: UserProfileRepository? = null

    @Autowired
    private val keycloak: KeycloakAdminClient? = null

    @Autowired
    private val userService: UserService? = null

    @GetMapping
    fun getProfile(
            @RequestParam(value = "username") username: String?): Profile {
        return userService!!.getUser(username)
    }

    /*
     * Method is currently working by having two transactions on both keycloak and local database, which can be a problem in case of
     * failiure of database transaction. Moglo bi se pogledati kasnije da se ovo unaprijedi
     */
    @PostMapping(path = ["user"])
    fun createUserProfile(@RequestBody(required = true) profile: UserProfile) {
        val keycloakUser = keycloak!!.mapAppUserToKeycloakRepresentation(profile)

        // if id is not null then user already exists in keycloak. In this case throw return failed response
        if (keycloakUser.id != null) {
            throw ResponseStatusException(HttpStatus.CONFLICT, "User with the same email already exists", null)
        }

        // if id is null then the user is non existing in keycloak and credentials should be added
        // add credentials to the new user
        val credential = CredentialRepresentation()
        // user field Password is transient, and should be available only when updating password or creating a new user
        credential.value = profile.password
        try {
            keycloak.addUserWithCredentials(keycloakUser, credential)
            val now = Date()
            profile.createdDate = now
            profile.modifiedDate = now
            users!!.save(profile)
        } catch (e: Exception) {
            e.printStackTrace()
            throw ResponseStatusException(HttpStatus.INTERNAL_SERVER_ERROR, "Something went wrong", null)
        }
    }

    @PostMapping(path = ["deliverer"])
    fun createDelivererProfile(@RequestBody(required = true) profile: DelivererProfile) {
        val keycloakUser = keycloak!!.mapAppUserToKeycloakRepresentation(profile)
        if (keycloakUser.id != null) {
            throw ResponseStatusException(HttpStatus.CONFLICT, "User with the same username already exists", null)
        }
        val credential = CredentialRepresentation()
        credential.value = profile.password
        try {
            keycloak.addUserWithCredentials(keycloakUser, credential)
            val now = Date()
            profile.createdDate = now
            profile.modifiedDate = now
            deliverers!!.save(profile)
        } catch (e: Exception) {
            e.printStackTrace()
            throw ResponseStatusException(HttpStatus.INTERNAL_SERVER_ERROR, "Something went wrong", null)
        }
    }
}