package com.dteam.pigeon.model.codelist;

import javax.persistence.Entity;
import javax.persistence.GeneratedValue;
import javax.persistence.GenerationType;
import javax.persistence.Id;
import javax.persistence.SequenceGenerator;
import javax.persistence.Table;

@Entity
@Table(schema = "codelist")
public class DeliveryProperty {

	@Id
	@GeneratedValue(generator = "delivery_property_gen", strategy = GenerationType.SEQUENCE)
	@SequenceGenerator(name = "delivery_property_gen", sequenceName = "delivery_property_seq")
	private Long id;

	private String name;

	public Long getId() {
		return id;
	}

	public void setId(Long id) {
		this.id = id;
	}

	public String getName() {
		return name;
	}

	public void setName(String name) {
		this.name = name;
	}
	
}