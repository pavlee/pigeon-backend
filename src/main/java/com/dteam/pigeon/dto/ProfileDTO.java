package com.dteam.pigeon.dto;

import com.dteam.pigeon.model.Address;
import com.dteam.pigeon.model.Image;
import com.fasterxml.jackson.annotation.JsonProperty;

import java.util.Date;

public class ProfileDTO {

    protected String name;
    protected String username;
    protected String email;
    protected ImageDTO photo;
    protected AddressDTO address;
    protected String phoneNumber;

    private Date createdDate;
    private Date modifiedDate;

    @JsonProperty(access = JsonProperty.Access.READ_ONLY)
    protected Double rating;

    @JsonProperty(access = JsonProperty.Access.READ_ONLY)
    protected Integer reviewCount;

    public String getName() {
        return name;
    }

    public void setName(String name) {
        this.name = name;
    }

    public String getUsername() {
        return username;
    }

    public void setUsername(String username) {
        this.username = username;
    }

    public String getEmail() {
        return email;
    }

    public void setEmail(String email) {
        this.email = email;
    }

    public ImageDTO getPhoto() {
        return photo;
    }

    public void setPhoto(ImageDTO photo) {
        this.photo = photo;
    }

    public AddressDTO getAddress() {
        return address;
    }

    public void setAddress(AddressDTO address) {
        this.address = address;
    }

    public String getPhoneNumber() {
        return phoneNumber;
    }

    public void setPhoneNumber(String phoneNumber) {
        this.phoneNumber = phoneNumber;
    }

    public Date getCreatedDate() {
        return createdDate;
    }

    public void setCreatedDate(Date createdDate) {
        this.createdDate = createdDate;
    }

    public Date getModifiedDate() {
        return modifiedDate;
    }

    public void setModifiedDate(Date modifiedDate) {
        this.modifiedDate = modifiedDate;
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
