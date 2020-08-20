package com.dteam.pigeon.model.enums;

public enum ShipmentCategory {

	LIGHT("~5kg"), MEDIUM("5kg-50kg"), HEAVY("50kg~");

	ShipmentCategory(String name) {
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
