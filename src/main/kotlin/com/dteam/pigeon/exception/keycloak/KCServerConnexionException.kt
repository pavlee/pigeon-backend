package com.dteam.pigeon.exception.keycloak

class KCServerConnexionException : Exception {
    constructor() : super() {}
    constructor(message: String?) : super(message) {}
}