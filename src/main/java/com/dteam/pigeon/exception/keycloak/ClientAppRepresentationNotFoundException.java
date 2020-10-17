package com.dteam.pigeon.exception.keycloak;

public class ClientAppRepresentationNotFoundException extends Exception {
    public ClientAppRepresentationNotFoundException() {
        super();
    }

    public ClientAppRepresentationNotFoundException(String message) {
        super(message);
    }
}