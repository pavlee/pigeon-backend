package com.dteam.pigeon.model;

import com.dteam.pigeon.model.base.Base;
import com.dteam.pigeon.model.enums.WeightCategory;
import com.fasterxml.jackson.annotation.JsonProperty;
import java.math.BigDecimal;
import java.util.ArrayList;
import java.util.List;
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

    @OneToOne(cascade = CascadeType.ALL)
    private GMapsLocation location;

    @OneToOne(cascade = CascadeType.ALL)
    private GMapsLocation targetLocation;

    @Enumerated(EnumType.STRING)
    private WeightCategory weightCategory;

    private Long views;

    // hours should be for current day
    private Integer startHour;
    private Integer endHour;

    // should be set from tariff or entered manually if custom - both options should exist
    private BigDecimal price;

    // should be set from tariff or entered manually if custom - both options should exist
    private Integer weightFrom;
    private Integer weightTo;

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

    public Integer getStartHour() {
        return startHour;
    }

    public void setStartHour(Integer startHour) {
        this.startHour = startHour;
    }

    public Integer getEndHour() {
        return endHour;
    }

    public void setEndHour(Integer endHour) {
        this.endHour = endHour;
    }

    public BigDecimal getPrice() {
        return price;
    }

    public void setPrice(BigDecimal price) {
        this.price = price;
    }

    public Integer getWeightFrom() {
        return weightFrom;
    }

    public void setWeightFrom(Integer weightFrom) {
        this.weightFrom = weightFrom;
    }

    public Integer getWeightTo() {
        return weightTo;
    }

    public void setWeightTo(Integer weightTo) {
        this.weightTo = weightTo;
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