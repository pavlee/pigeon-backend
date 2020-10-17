package com.dteam.pigeon.exception.keycloak;

public class UserRepresentationNotFoundException extends Exception {

    public UserRepresentationNotFoundException() {
        super();
    }

    public UserRepresentationNotFoundException(String message) {
        super(message);
    }
}