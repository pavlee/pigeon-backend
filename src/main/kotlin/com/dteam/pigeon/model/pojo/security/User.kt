package com.dteam.pigeon.model.pojo.security

open class User {
    var realmName: String? = null
    var firstName: String? = null
    var lastName: String? = null
    var username: String? = null
    var email: String? = null
    var realmRoles: Set<String>? = null

}