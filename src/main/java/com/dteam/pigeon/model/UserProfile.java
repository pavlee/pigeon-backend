package com.dteam.pigeon.model;

import javax.persistence.Column;
import javax.persistence.Entity;
import javax.persistence.GeneratedValue;
import javax.persistence.GenerationType;
import javax.persistence.Id;
import javax.persistence.SequenceGenerator;
import javax.persistence.Table;

import com.dteam.pigeon.model.base.Profile;

@Entity
@Table(schema = "main")
public class UserProfile extends Profile {

	/**
	 * 
	 */
	private static final long serialVersionUID = 1L;

	@Id
	@GeneratedValue(generator = "user_profile_gen", strategy = GenerationType.SEQUENCE)
	@SequenceGenerator(name = "user_profile_gen", sequenceName = "user_profile_seq")
	private Long id;

	@Column(length = 30)
	private String lastName;

	public Long getId() {
		return id;
	}

	public void setId(Long id) {
		this.id = id;
	}

	public String getLastName() {
		return lastName;
	}

	public void setLastName(String lastName) {
		this.lastName = lastName;
	}

}
