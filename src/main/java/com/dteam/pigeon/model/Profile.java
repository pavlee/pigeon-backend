package com.dteam.pigeon.model;

import javax.persistence.Column;
import javax.persistence.Entity;
import javax.persistence.GeneratedValue;
import javax.persistence.GenerationType;
import javax.persistence.Id;
import javax.persistence.OneToOne;
import javax.persistence.SequenceGenerator;
import javax.persistence.Table;

import com.dteam.pigeon.model.codelist.Municipality;

@Entity
@Table(schema = "main")
public class Profile extends Base {

	/**
	 * 
	 */
	private static final long serialVersionUID = 1L;

	@Id
	@GeneratedValue(generator = "profile_gen", strategy = GenerationType.SEQUENCE)
	@SequenceGenerator(name = "profile_gen", sequenceName = "profile_seq")
	private Long id;

	@Column(length = 13)
	private String jmbg;

	@Column(length = 30)
	private String name;

	@Column(length = 30)
	private String lastName;

	@Column(columnDefinition = "TEXT")
	private String description;

	private boolean legalEntity;
	
	private String username;

	@OneToOne
	private Image photo;

	@OneToOne
	private Image idDocumentPhoto;

	@OneToOne
	private Municipality municipality;

	private Double rating;
	private Integer ratingCount;
	private Integer numberOfVehicles;

	public Long getId() {
		return id;
	}

	public void setId(Long id) {
		this.id = id;
	}

	public String getJmbg() {
		return jmbg;
	}

	public void setJmbg(String jmbg) {
		this.jmbg = jmbg;
	}

	public String getName() {
		return name;
	}

	public void setName(String name) {
		this.name = name;
	}

	public String getLastName() {
		return lastName;
	}

	public void setLastName(String lastName) {
		this.lastName = lastName;
	}

	public String getDescription() {
		return description;
	}

	public void setDescription(String description) {
		this.description = description;
	}

	public boolean isLegalEntity() {
		return legalEntity;
	}

	public void setLegalEntity(boolean legalEntity) {
		this.legalEntity = legalEntity;
	}

	public Image getPhoto() {
		return photo;
	}

	public void setPhoto(Image photo) {
		this.photo = photo;
	}

	public Image getIdDocumentPhoto() {
		return idDocumentPhoto;
	}

	public void setIdDocumentPhoto(Image idDocumentPhoto) {
		this.idDocumentPhoto = idDocumentPhoto;
	}

	public Municipality getMunicipality() {
		return municipality;
	}

	public void setMunicipality(Municipality municipality) {
		this.municipality = municipality;
	}

	public Double getRating() {
		return rating;
	}

	public void setRating(Double rating) {
		this.rating = rating;
	}

	public Integer getRatingCount() {
		return ratingCount;
	}

	public void setRatingCount(Integer ratingCount) {
		this.ratingCount = ratingCount;
	}

	public Integer getNumberOfVehicles() {
		return numberOfVehicles;
	}

	public void setNumberOfVehicles(Integer numberOfVehicles) {
		this.numberOfVehicles = numberOfVehicles;
	}

	public String getUsername() {
		return username;
	}

	public void setUsername(String username) {
		this.username = username;
	}

}
