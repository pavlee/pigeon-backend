package com.dteam.pigeon.model.base;

import com.dteam.pigeon.model.Address;
import com.dteam.pigeon.model.Image;
import com.dteam.pigeon.model.UserSetting;
import com.fasterxml.jackson.annotation.JsonIgnore;
import com.fasterxml.jackson.annotation.JsonProperty;
import com.fasterxml.jackson.annotation.JsonSetter;

import javax.persistence.CascadeType;
import javax.persistence.Column;
import javax.persistence.FetchType;
import javax.persistence.ManyToMany;
import javax.persistence.MappedSuperclass;
import javax.persistence.OneToOne;
import javax.persistence.Transient;
import java.util.Set;

@MappedSuperclass
public abstract class Profile extends Base {

    /**
     *
     */
    private static final long serialVersionUID = 1L;

    @Column(length = 30)
    protected String name;

    protected String username;

    protected String email;

    @OneToOne(cascade = CascadeType.ALL)
    protected Image photo;

    @OneToOne(cascade = CascadeType.ALL)
    protected Address address;

    protected String phoneNumber;

    // ovo se apdejtuje kroz posebni endpoint
    @JsonProperty(access = JsonProperty.Access.READ_ONLY)
    protected Double rating;

    @JsonProperty(access = JsonProperty.Access.READ_ONLY)
    protected Integer reviewCount;

    @ManyToMany(fetch = FetchType.LAZY, cascade = CascadeType.ALL)
    protected Set<UserSetting> settings;

    @Transient
    // this is only sent once on creation of the profile
    protected String password;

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

    public Image getPhoto() {
        return photo;
    }

    public void setPhoto(Image photo) {
        this.photo = photo;
    }

    public Address getAddress() {
        return address;
    }

    public void setAddress(Address address) {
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

    @JsonIgnore
    public Set<UserSetting> getSettings() {
        return settings;
    }

    public void setSettings(Set<UserSetting> settings) {
        this.settings = settings;
    }

    public String getEmail() {
        return email;
    }

    public void setEmail(String email) {
        this.email = email;
    }

    @JsonIgnore
    public String getPassword() {
        return password;
    }

    @JsonSetter
    public void setPassword(String password) {
        this.password = password;
    }

    public String getPhoneNumber() {
        return phoneNumber;
    }

    public void setPhoneNumber(String phoneNumber) {
        this.phoneNumber = phoneNumber;
    }
}