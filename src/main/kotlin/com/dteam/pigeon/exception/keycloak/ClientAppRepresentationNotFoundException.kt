package com.dteam.pigeon.exception.keycloak

class ClientAppRepresentationNotFoundException : Exception {
    constructor() : super() {}
    constructor(message: String?) : super(message) {}
}