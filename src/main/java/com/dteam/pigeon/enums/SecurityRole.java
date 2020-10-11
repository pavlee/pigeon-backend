package com.dteam.pigeon.enums;

public enum SecurityRole {

    ADMINISTRATOR("Administrator"), DELIVERER("Deliverer"), USER("User");

    private String name;

    private SecurityRole(String name) {
        this.name = name;
    }

    public String getName() {
        return name;
    }

    public void setName(String name) {
        this.name = name;
    }
}
