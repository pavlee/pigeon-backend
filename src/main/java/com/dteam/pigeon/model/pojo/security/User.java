package com.dteam.pigeon.model.pojo.security;

import java.util.Set;

public class User {

    private String realmName;
    private String firstName;
    private String lastName;
    private String username;
    private String email;
    private Set<String> realmRoles;

    public String getRealmName() {
        return realmName;
    }

    public void setRealmName(String realmName) {
        this.realmName = realmName;
    }

    public String getFirstName() {
        return firstName;
    }

    public void setFirstName(String firstName) {
        this.firstName = firstName;
    }

    public String getLastName() {
        return lastName;
    }

    public void setLastName(String lastName) {
        this.lastName = lastName;
    }

    public String getUsername() {
        return username;
    }

    public void setUsername(String username) {
        this.username = username;
    }

    public String getEmail() {
        return email;
    }

    public void setEmail(String email) {
        this.email = email;
    }

    public Set<String> getRealmRoles() {
        return realmRoles;
    }

    public void setRealmRoles(Set<String> realmRoles) {
        this.realmRoles = realmRoles;
    }
}
