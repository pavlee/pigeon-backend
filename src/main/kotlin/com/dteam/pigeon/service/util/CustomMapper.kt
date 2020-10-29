package com.dteam.pigeon.service.util

import org.keycloak.representations.idm.UserRepresentation

object CustomMapper {
    // Todo : change to native bean mapper
    fun customMap(source: UserRepresentation): UserRepresentation {
        val destination = UserRepresentation()
        destination.id = source.id
        destination.username = source.username
        destination.firstName = source.firstName
        destination.lastName = source.lastName
        destination.email = source.email
        destination.credentials = source.credentials
        return destination
    }
}