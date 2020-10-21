package com.dteam.pigeon.service;

import org.keycloak.OAuth2Constants;
import org.keycloak.admin.client.Keycloak;
import org.keycloak.admin.client.KeycloakBuilder;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.stereotype.Service;

@Service
public class KeycloakService {

    private static Keycloak keycloak = null;

    @Value("${keycloak.auth-server-url}")
    private String serverUrl;

    public Keycloak getInstance(){
        if (keycloak == null) {
            keycloak = KeycloakBuilder.builder() //
                    .serverUrl(serverUrl) //
                    .realm("master") //
                    .clientId("admin-cli") //
                    .grantType(OAuth2Constants.PASSWORD) //
                    .username("keycloak")
                    .password("keycloak")
//                .clientSecret(clientSecret) //
                .build();
        }
        return keycloak;
    }

    public static Keycloak getKeycloak() {
        return keycloak;
    }

    public static void setKeycloak(Keycloak keycloak) {
        KeycloakService.keycloak = keycloak;
    }

    public String getServerUrl() {
        return serverUrl;
    }

    public void setServerUrl(String serverUrl) {
        this.serverUrl = serverUrl;
    }

}