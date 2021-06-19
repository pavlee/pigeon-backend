package com.dteam.pigeon.model;

import com.dteam.pigeon.model.base.Profile;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

import javax.persistence.Column;
import javax.persistence.Entity;
import javax.persistence.GeneratedValue;
import javax.persistence.GenerationType;
import javax.persistence.Id;
import javax.persistence.SequenceGenerator;
import javax.persistence.Table;

@Entity
@Table(schema = "main")
@Data
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class UserProfile extends Profile {

	/**
	 * 
	 */
	private static final long serialVersionUID = 1L;

	@Id
	@GeneratedValue(generator = "user_profile_gen", strategy = GenerationType.SEQUENCE)
	@SequenceGenerator(name = "user_profile_gen", sequenceName = "user_profile_seq")
	private Long id;

	public UserProfile(Long id, String name, String lastName, String username, String email, Image photo, Address address, String phoneNumber, Double rating, Integer reviewCount) {
		super(name, lastName, username, email, photo, address, phoneNumber, rating, reviewCount);
		this.id = id;
	}

}