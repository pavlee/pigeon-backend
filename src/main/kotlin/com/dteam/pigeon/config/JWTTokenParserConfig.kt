package com.dteam.pigeon.config

import com.dteam.pigeon.model.pojo.security.User
import org.keycloak.KeycloakPrincipal
import org.keycloak.adapters.springsecurity.token.KeycloakAuthenticationToken
import org.springframework.beans.factory.annotation.Value
import org.springframework.context.annotation.Bean
import org.springframework.context.annotation.Configuration
import org.springframework.context.annotation.Scope
import org.springframework.context.annotation.ScopedProxyMode
import org.springframework.web.context.WebApplicationContext
import org.springframework.web.context.request.RequestContextHolder
import org.springframework.web.context.request.ServletRequestAttributes

@Configuration
open class JWTTokenParserConfig(@Value("\${keycloak.resource}") private val resourceName: String) {

    // FIXME should throw an exception instead
    @get:Scope(scopeName = WebApplicationContext.SCOPE_REQUEST, proxyMode = ScopedProxyMode.TARGET_CLASS)
    @get:Bean
    open val keycloakUser: User?
        get() {
            try {
                val request = (RequestContextHolder.currentRequestAttributes() as ServletRequestAttributes).request
                val authToken = request.userPrincipal as KeycloakAuthenticationToken
                val principal = authToken.principal as KeycloakPrincipal<*>
                if (principal == null) {
                    // FIXME should throw an exception instead
                    val user = User()
                    user.username = "anonymous"
                    return user
                }
                val token = principal.keycloakSecurityContext.token
                val username = token.preferredUsername
                val email = token.email
                val lastName = token.familyName
                val firstName = token.givenName
                val realmName = token.issuer
                val resourceAccess = token.realmAccess
                val roles = resourceAccess.roles
                val user = User()
                user.username = username
                user.firstName = firstName
                user.lastName = lastName
                user.email = email
                user.realmName = realmName
                user.realmRoles = roles
                return user
            } catch (e: Exception) {
                e.printStackTrace()
            }
            return null
        }
}