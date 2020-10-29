package com.dteam.pigeon.service

import org.keycloak.OAuth2Constants
import org.keycloak.admin.client.Keycloak
import org.keycloak.admin.client.KeycloakBuilder
import org.springframework.beans.factory.annotation.Value
import org.springframework.stereotype.Service

@Service
class KeycloakService {
    @Value("\${keycloak.auth-server-url}")
    var serverUrl: String? = null

    //
    //
    //
    //
    //
    //                .clientSecret(clientSecret) //
    val instance: Keycloak?
        get() {
            if (keycloak == null) {
                keycloak = KeycloakBuilder.builder() //
                        .serverUrl(serverUrl) //
                        .realm("master") //
                        .clientId("admin-cli") //
                        .grantType(OAuth2Constants.PASSWORD) //
                        .username("keycloak")
                        .password("keycloak") //                .clientSecret(clientSecret) //
                        .build()
            }
            return keycloak
        }

    companion object {
        private var keycloak: Keycloak? = null
        fun getKeycloak(): Keycloak? {
            return keycloak
        }

        fun setKeycloak(keycloak: Keycloak?) {
            Companion.keycloak = keycloak
        }
    }
}