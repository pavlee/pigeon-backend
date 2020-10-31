package com.dteam.pigeon.service

import com.dteam.pigeon.enums.SecurityRole
import com.dteam.pigeon.exception.keycloak.ClientAppRepresentationNotFoundException
import com.dteam.pigeon.exception.keycloak.KCServerConnexionException
import com.dteam.pigeon.exception.keycloak.UserRepresentationNotFoundException
import com.dteam.pigeon.model.DelivererProfile
import com.dteam.pigeon.model.UserProfile
import com.dteam.pigeon.model.base.Profile
import com.dteam.pigeon.service.util.CustomMapper
import org.apache.commons.lang3.tuple.ImmutablePair
import org.keycloak.admin.client.Keycloak
import org.keycloak.admin.client.resource.RealmResource
import org.keycloak.admin.client.resource.UsersResource
import org.keycloak.representations.idm.CredentialRepresentation
import org.keycloak.representations.idm.UserRepresentation
import org.slf4j.LoggerFactory
import org.springframework.beans.factory.annotation.Value
import org.springframework.stereotype.Service
import java.util.*
import java.util.function.Consumer
import java.util.function.Predicate
import java.util.stream.Collectors
import javax.annotation.PostConstruct
import javax.ws.rs.NotFoundException
import javax.ws.rs.core.Response
import kotlin.jvm.Throws

@Service
class KeycloakAdminClient(private val keycloakService: KeycloakService,
                          @Value("\${keycloak.realm}") private val realm: String,
                          @Value("\${keycloak.resource}") private val clientId: String) {


    private lateinit var keycloak: Keycloak
    private lateinit var realmResource: RealmResource
    private lateinit var usersResource: UsersResource

    @PostConstruct
    @Throws(KCServerConnexionException::class)
    fun init() {
        try {
            keycloak = keycloakService.instance!!
        } catch (e: NullPointerException) {
            throw KCServerConnexionException("Keycloak instance is null")
        }
        initUsersResource()
    }

    fun initRealmResource(): RealmResource {
        realmResource = keycloak.realm(realm)
        return realmResource
    }

    // Get users
    fun initUsersResource(): UsersResource {
        try {
            initRealmResource()
        } catch (e: KCServerConnexionException) {
            log.error("Error when getting users resource")
        }
        usersResource = realmResource.users()
        return usersResource
    }

    /***
     * Retrieve a user by UUID
     * @param uuid
     * @return the correspondent UserRepresentation or a new empty one as fallback
     */
    fun findUserByUUID(uuid: String): UserRepresentation {
        val userResource = Optional.of(usersResource[uuid])

        /**
         * Todo : Enhance Exception handling with fallback
         */
        val userRepresentationFallback = UserRepresentation()
        if (userResource.isPresent) {
            try {
                Optional.of(userResource.get().toRepresentation()).orElseThrow { UserRepresentationNotFoundException(String.format("User with UUID : %s not found!", uuid)) }
            } catch (ex: NotFoundException) {
                log.error("{}:findUserByUUID {}", this.javaClass.canonicalName, ex.message)
                return userRepresentationFallback
            } catch (e: UserRepresentationNotFoundException) {
                log.error("{}:findUserByUUID {}", this.javaClass.canonicalName, e.message)
            }
        }
        return userResource.get().toRepresentation()
    }

    /***
     * Create User with eventual Credential (basically password credential)
     * @param userToAdd : The User representation in the KC terminology
     * @param credentialRepresentation : The Credential representation in the KC terminology
     * @return the new UserRepresentation after has been created successfully
     */
    fun addUserWithCredentials(userToAdd: UserRepresentation, credentialRepresentation: CredentialRepresentation?): UserRepresentation {
        if (credentialRepresentation != null) {
            // Define password credential
            credentialRepresentation.isTemporary = false
            credentialRepresentation.type = CredentialRepresentation.PASSWORD
            // Set password credential
            userToAdd.credentials = listOf(credentialRepresentation)
        }

        // Create user (requires manage-users role)
        val response = usersResource.create(userToAdd)
        if (response != null) {
            log.info("Repsonse Code: " + response.statusInfo)
            if (response.statusInfo == Response.Status.CREATED) {
                log.info("Repsonse Location: " + response.location)
            }
        }
        // Todo : resolve Conflict response code
        // Todo : retrieve created userId from response Uri path
        // Refer @ https://issues.jboss.org/browse/KEYCLOAK-4255
        val builder = StringBuilder()
        if (usersResource != null) {
            usersResource.list()
                    .stream()
                    .map { ur: UserRepresentation -> ImmutablePair(ur.username, ur.id) }
                    .filter(Predicate<ImmutablePair<String, String?>> { pair: ImmutablePair<String, String?> -> userToAdd.username.equals(pair.key.toString(), ignoreCase = true) })
                    .forEach(Consumer<ImmutablePair<String?, String>> { pair: ImmutablePair<String?, String> ->
                        log.info("{}:{} \n", pair.key, pair.value)
                        builder.append(pair.value.toString())
                    })
        }
        val createdUserId = builder.toString()
        val userId = if (response.location == null) createdUserId else response.location.path.replace(".*/([^/]+)$".toRegex(), "$1")

        // add realm roles
        addRealmRolesToUser(userId, userToAdd.realmRoles)

        // add client roles if there are any
        if (userToAdd.clientRoles != null && userToAdd.clientRoles.containsKey(clientId)) addClientRolesToUser(userId, clientId, userToAdd.clientRoles[clientId]!!)
        log.info("User created with userId: {} \n", userId)
        return findUserByUUID(userId)
    }

    fun updateUserWithCredentials(userToUpdate: UserRepresentation, credentialRepresentation: CredentialRepresentation?): UserRepresentation {
        val userId = if (userToUpdate.id == null || userToUpdate.id.isEmpty()) usersResource.search(userToUpdate.username)[0].id else userToUpdate.id
        val userResource = realmResource.users()[userId]
        var userBeforeUpdate = userResource.toRepresentation()
        if (credentialRepresentation != null) {
            // Define password credential
            credentialRepresentation.isTemporary = false
            credentialRepresentation.type = CredentialRepresentation.PASSWORD
            // Set password credential
            userBeforeUpdate.credentials = listOf(credentialRepresentation)
        }
        userBeforeUpdate = CustomMapper.customMap(userToUpdate)
        userResource.update(userBeforeUpdate)
        log.info("User updated with basic infos ! \n")
        return findUserByUUID(userId)
    }

    /**
     * Add Realm roles to an user
     *
     * @param uuid  User Id
     * @param roles MutableList of roles in their String representation
     * @return the UserRepresentation after update
     */
    fun addRealmRolesToUser(uuid: String, roles: MutableList<String>) {
        // Retrieve User
        val user = findUserByUUID(uuid)
        val userResource = realmResource.users()[uuid]

        // Get realm role (requires view-realm role)
        val rolesRepresentationsToAdded = roles.stream()
                .map { r: String? ->
                    val rp = realmResource.roles()[r].toRepresentation()
                    rp
                }
                .collect(Collectors.toList())
        // Assign realm role to user
        /*
         * TODO: can be done with the following
         user.setRealmRoles(roles);
         userResource.update(user);
        */userResource.roles().realmLevel().add(rolesRepresentationsToAdded)
        log.info("User updated with Realm Roles {} \n", roles)
    }

    /**
     * Add Client roles to an user
     *
     * @param uuid     User Id
     * @param clientId AppClient Id
     * @param roles    MutableList of roles in their String representation
     * @return the UserRepresentation after update
     */
    fun addClientRolesToUser(uuid: String, clientId: String, roles: MutableList<String>) {
        // Retrieve Client
        findClientAppByUUID(clientId)
        // Retrieve User
        val user = findUserByUUID(uuid)
        val userResource = realmResource.users()[uuid]
        // Get client level role (requires view-clients role)
        val rolesRepresentationsToAdded = roles.stream()
                .map { r: String? ->
                    val rp = realmResource.clients()[clientId].roles()[r].toRepresentation()
                    rp
                }
                .collect(Collectors.toList())
        // Assign client role to user
        /*
         * TODO: can be done with the following
        HashMap<String, MutableList<String>> clientRoles = new HashMap<>();
        clientRoles.put(clientId, roles);
        user.setClientRoles();
        */
        val roleScopeResource = userResource.roles().clientLevel(clientId)
        roleScopeResource.add(rolesRepresentationsToAdded)
        log.info("User updated with Client Roles\n")
    }

    /**
     * Delete a user bu UUID
     *
     * @param uuid Check log if remove fail
     * @return Remove Status : True/False
     */
    // Delete User
    fun deleteUserByUUID(uuid: String): Boolean {
        if (findUserByUUID(uuid).id == null || findUserByUUID(uuid).id.isEmpty()) {
            try {
                throw UserRepresentationNotFoundException("User not found!")
            } catch (e: UserRepresentationNotFoundException) {
                log.error("{}:deleteUserByUUID: {}", this.javaClass.canonicalName, e.message)
            }
            return false
        }
        val status = usersResource.delete(uuid).statusInfo
        if (status.statusCode == Response.Status.NO_CONTENT.statusCode) {
            log.info("User has been removed ! \n")
        } else {
            log.error("Failed to remove user , Reason : {} \n", status.reasonPhrase)
        }
        return status.statusCode == Response.Status.NO_CONTENT.statusCode
    }

    /**
     * Check if ClientApp exist
     *
     * @param clientId ClientApp UUID
     * @return
     */
    private fun findClientAppByUUID(clientId: String?): Boolean {
        if (realmResource.clients()[clientId] == null) {
            try {
                throw ClientAppRepresentationNotFoundException(String.format("Client with UUID : %s not found!", clientId))
            } catch (e: ClientAppRepresentationNotFoundException) {
                log.error("{}:findClientAppByUUID {}", this.javaClass.canonicalName, e.message)
            }
            return false
        }
        return true
    }

    fun mapAppUserToKeycloakRepresentation(user: Profile): UserRepresentation {
        var nonExistingUser = false
        var destination = initUsersResource().search(user.email).stream().findFirst().orElse(null)
        if (destination == null) {
            destination = UserRepresentation()
            nonExistingUser = true
        }
        destination.username = user.username
        destination.firstName = user.name
        if (user is UserProfile) {
            destination.lastName = user.lastName
        }
        destination.email = user.email
        if (nonExistingUser) {
            // add roles to the new user
            if (user is UserProfile) {
                destination.realmRoles = listOf(SecurityRole.USER.name)
            } else if (user is DelivererProfile) {
                destination.realmRoles = listOf(SecurityRole.DELIVERER.name)
            }
        }

        // must be set - user is disabled by default
        destination.isEnabled = true
        return destination
    }

    companion object {
        private val log = LoggerFactory.getLogger(KeycloakAdminClient::class.java)
    }
}