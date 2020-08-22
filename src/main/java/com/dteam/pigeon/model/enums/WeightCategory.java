package com.dteam.pigeon.model.enums;

public enum WeightCategory {

	LIGHT("Lako"), MEDIUM("Srednje"), HEAVY("Tesko");

	WeightCategory(String name) {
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
