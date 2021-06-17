package com.dteam.pigeon.model;

import com.dteam.pigeon.model.base.Base;
import com.dteam.pigeon.model.enums.WeightCategory;
import com.fasterxml.jackson.annotation.JsonProperty;

import javax.persistence.CascadeType;
import javax.persistence.Entity;
import javax.persistence.EnumType;
import javax.persistence.Enumerated;
import javax.persistence.FetchType;
import javax.persistence.GeneratedValue;
import javax.persistence.GenerationType;
import javax.persistence.Id;
import javax.persistence.JoinColumn;
import javax.persistence.JoinTable;
import javax.persistence.ManyToOne;
import javax.persistence.OneToMany;
import javax.persistence.OneToOne;
import javax.persistence.SequenceGenerator;
import javax.persistence.Table;
import java.math.BigDecimal;
import java.util.ArrayList;
import java.util.Date;
import java.util.List;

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

    @JsonProperty(access = JsonProperty.Access.READ_ONLY)
    private boolean visible;

    @JsonProperty(access = JsonProperty.Access.READ_ONLY)
    private boolean deleted;

    private String title;
    private String description;

    @ManyToOne
    @JsonProperty(access = JsonProperty.Access.READ_ONLY)
    private UserProfile user;

    @ManyToOne
    @JsonProperty(access = JsonProperty.Access.READ_ONLY)
    private DelivererProfile deliverer;

    @OneToMany(fetch = FetchType.LAZY, cascade = CascadeType.ALL)
    @JoinTable(name = "delivery_photo", schema = "main",
            joinColumns = @JoinColumn(name = "delivery_id"),
            inverseJoinColumns = @JoinColumn(name = "photo_id"))
    @JsonProperty(access = JsonProperty.Access.READ_ONLY)
    private List<Image> photos = new ArrayList<>();

    @OneToOne
    private Review userReview;

    @OneToOne
    private Review delivererReview;

    @OneToOne(cascade = CascadeType.ALL)
    private GMapsLocation location;

    @OneToOne(cascade = CascadeType.ALL)
    private GMapsLocation targetLocation;

    @Enumerated(EnumType.STRING)
    private WeightCategory weightCategory;

    private Long views;

    private Date timeStarted;
    private Date timeConfirmed;

    private BigDecimal price;
    private Integer weight;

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

    public Long getViews() {
        return views;
    }

    public void setViews(Long views) {
        this.views = views;
    }

    public List<Image> getPhotos() {
        return photos;
    }

    public void setPhotos(List<Image> photos) {
        this.photos = photos;
    }

    public boolean isVisible() {
        return visible;
    }

    public void setVisible(boolean visible) {
        this.visible = visible;
    }

    public boolean isDeleted() {
        return deleted;
    }

    public void setDeleted(boolean deleted) {
        this.deleted = deleted;
    }

    public WeightCategory getWeightCategory() {
        return weightCategory;
    }

    public void setWeightCategory(WeightCategory weightCategory) {
        this.weightCategory = weightCategory;
    }

    public Date getTimeStarted() {
        return timeStarted;
    }

    public void setTimeStarted(Date timeStarted) {
        this.timeStarted = timeStarted;
    }

    public Date getTimeConfirmed() {
        return timeConfirmed;
    }

    public void setTimeConfirmed(Date timeConfirmed) {
        this.timeConfirmed = timeConfirmed;
    }

    public BigDecimal getPrice() {
        return price;
    }

    public void setPrice(BigDecimal price) {
        this.price = price;
    }

    public Integer getWeight() {
        return weight;
    }

    public void setWeight(Integer weight) {
        this.weight = weight;
    }

    public UserProfile getUser() {
        return user;
    }

    public void setUser(UserProfile user) {
        this.user = user;
    }

    public DelivererProfile getDeliverer() {
        return deliverer;
    }

    public void setDeliverer(DelivererProfile deliverer) {
        this.deliverer = deliverer;
    }
}