package com.dteam.pigeon.model.enums;

public enum TransportType {

	INTERCITY("Medjugradski transport"), INTRACITY("Gradski transport"), INTERSTATE("Medjudrzavni transport");

	TransportType(String name) {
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
