package com.dteam.pigeon.model.enums;

public enum ReviewType {

	USER("User Review"), DELIVERER("Deliverer Review");

	ReviewType(String name) {
		this.name = name;
	}

	private String name;

	public String getName() {
		return name;
	}

	public void setName(String name) {
		this.name = name;
	}

}
