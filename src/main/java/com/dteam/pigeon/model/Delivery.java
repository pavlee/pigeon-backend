package com.dteam.pigeon.model;

import java.util.Set;

import javax.persistence.Entity;
import javax.persistence.EnumType;
import javax.persistence.Enumerated;
import javax.persistence.FetchType;
import javax.persistence.GeneratedValue;
import javax.persistence.GenerationType;
import javax.persistence.Id;
import javax.persistence.ManyToMany;
import javax.persistence.ManyToOne;
import javax.persistence.OneToMany;
import javax.persistence.OneToOne;
import javax.persistence.SequenceGenerator;
import javax.persistence.Table;

import com.dteam.pigeon.model.base.Base;
import com.dteam.pigeon.model.enums.WeightCategory;

@Entity
@Table(schema = "main")
public class Delivery extends Base {

	/**
	 * 
	 */
	private static final long serialVersionUID = 1L;

	@Id
	@GeneratedValue(generator = "delivery_gen", strategy = GenerationType.SEQUENCE)
	@SequenceGenerator(name = "delivery_gen", sequenceName = "delivery_seq")
	private Long id;

	private String title;
	private String description;
	
	@ManyToOne
	private UserProfile profile;
	
	@ManyToMany(fetch = FetchType.LAZY)
	private Set<Image> photos;
	
	@OneToMany(fetch = FetchType.LAZY)
	private Set<Bid> bids;
	
	@OneToOne
	private GMapsLocation location;
	
	@OneToOne
	private GMapsLocation targetLocation;
	
	@Enumerated(EnumType.STRING)
	private WeightCategory weightCategory;
	
	private Long views;

	public Long getId() {
		return id;
	}

	public void setId(Long id) {
		this.id = id;
	}

	public String getTitle() {
		return title;
	}

	public void setTitle(String title) {
		this.title = title;
	}

	public String getDescription() {
		return description;
	}

	public void setDescription(String description) {
		this.description = description;
	}

	public UserProfile getProfile() {
		return profile;
	}

	public void setProfile(UserProfile profile) {
		this.profile = profile;
	}

	public GMapsLocation getLocation() {
		return location;
	}

	public void setLocation(GMapsLocation location) {
		this.location = location;
	}

	public GMapsLocation getTargetLocation() {
		return targetLocation;
	}

	public void setTargetLocation(GMapsLocation targetLocation) {
		this.targetLocation = targetLocation;
	}

	public WeightCategory getShipmentCategory() {
		return weightCategory;
	}

	public void setShipmentCategory(WeightCategory weightCategory) {
		this.weightCategory = weightCategory;
	}

	public Long getViews() {
		return views;
	}

	public void setViews(Long views) {
		this.views = views;
	}

	public Set<Image> getPhotos() {
		return photos;
	}

	public void setPhotos(Set<Image> photos) {
		this.photos = photos;
	}

	public Set<Bid> getBids() {
		return bids;
	}

	public void setBids(Set<Bid> bids) {
		this.bids = bids;
	}
	
}