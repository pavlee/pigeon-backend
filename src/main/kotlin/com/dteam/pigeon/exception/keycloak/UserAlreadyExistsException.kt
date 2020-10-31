package com.dteam.pigeon.exception.keycloak

class UserAlreadyExistsException : Exception {

    private var username: String? = null

    constructor() : super() {}
    constructor(username: String?) : this(username, "User with username $username already exists") {
        this.username = username
    }
    constructor(username: String?, message: String?) : super(message) {
        this.username = username
    }

}