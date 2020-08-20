package com.dteam.pigeon.model;

import java.util.List;

import javax.persistence.Entity;
import javax.persistence.EnumType;
import javax.persistence.Enumerated;
import javax.persistence.FetchType;
import javax.persistence.GeneratedValue;
import javax.persistence.GenerationType;
import javax.persistence.Id;
import javax.persistence.ManyToMany;
import javax.persistence.ManyToOne;
import javax.persistence.OneToOne;
import javax.persistence.SequenceGenerator;
import javax.persistence.Table;

import com.dteam.pigeon.model.enums.ShipmentCategory;

@Entity
@Table(schema = "main")
public class Post extends Base {

	/**
	 * 
	 */
	private static final long serialVersionUID = 1L;

	@Id
	@GeneratedValue(generator = "post_gen", strategy = GenerationType.SEQUENCE)
	@SequenceGenerator(name = "post_gen", sequenceName = "post_seq")
	private Long id;

	private String title;
	private String description;
	
	@ManyToOne
	private Profile profile;
	
	@ManyToMany(fetch = FetchType.LAZY)
	private List<Image> photos;
	
	@OneToOne
	private GMapsLocation location;
	
	@OneToOne
	private GMapsLocation targetLocation;
	
	@Enumerated(EnumType.STRING)
	private ShipmentCategory shipmentCategory;
	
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

	public Profile getProfile() {
		return profile;
	}

	public void setProfile(Profile profile) {
		this.profile = profile;
	}

	public List<Image> getPhotos() {
		return photos;
	}

	public void setPhotos(List<Image> photos) {
		this.photos = photos;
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

	public ShipmentCategory getShipmentCategory() {
		return shipmentCategory;
	}

	public void setShipmentCategory(ShipmentCategory shipmentCategory) {
		this.shipmentCategory = shipmentCategory;
	}

	public Long getViews() {
		return views;
	}

	public void setViews(Long views) {
		this.views = views;
	}
	
}