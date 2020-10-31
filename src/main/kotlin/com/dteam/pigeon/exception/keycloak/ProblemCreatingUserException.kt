package com.dteam.pigeon.exception.keycloak

class ProblemCreatingUserException : Exception {

    var username: String? = null

    constructor() : super() {}
    constructor(username: String?) {
        this.username = username
    }
    constructor(username: String?, message: String?) : super(message) {
        this.username = username
    }
}