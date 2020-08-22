package com.dteam.pigeon.model.base;

import java.util.Set;

import javax.persistence.Column;
import javax.persistence.FetchType;
import javax.persistence.ManyToMany;
import javax.persistence.MappedSuperclass;
import javax.persistence.OneToOne;

import com.dteam.pigeon.model.Address;
import com.dteam.pigeon.model.Image;
import com.dteam.pigeon.model.UserSetting;

@MappedSuperclass
public abstract class Profile extends Base {

	/**
	 * 
	 */
	private static final long serialVersionUID = 1L;

	@Column(length = 30)
	protected String name;

	protected String username;

	@OneToOne
	protected Image photo;
	
	@OneToOne
	protected Address address;
	
	protected Double rating;
	protected Integer reviewCount;
	
	@ManyToMany(fetch = FetchType.LAZY)
	protected Set<UserSetting> settings;
	
	protected String getName() {
		return name;
	}

	protected void setName(String name) {
		this.name = name;
	}

	protected String getUsername() {
		return username;
	}

	protected void setUsername(String username) {
		this.username = username;
	}

	protected Image getPhoto() {
		return photo;
	}

	protected void setPhoto(Image photo) {
		this.photo = photo;
	}

	protected Address getAddress() {
		return address;
	}

	protected void setAddress(Address address) {
		this.address = address;
	}

	public Double getRating() {
		return rating;
	}

	public void setRating(Double rating) {
		this.rating = rating;
	}

	public Integer getReviewCount() {
		return reviewCount;
	}

	public void setReviewCount(Integer reviewCount) {
		this.reviewCount = reviewCount;
	}

}