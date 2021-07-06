package com.dteam.pigeon.dto;

import com.dteam.pigeon.model.enums.DeliveryStatus;
import com.fasterxml.jackson.annotation.JsonInclude;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.io.Serializable;
import java.math.BigDecimal;
import java.util.ArrayList;
import java.util.Date;
import java.util.List;

@Data
@NoArgsConstructor
@AllArgsConstructor
@Builder
@JsonInclude(JsonInclude.Include.NON_NULL)
public class DeliveryDTO implements Serializable {

    private Long id;
    private boolean visible;
    private boolean deleted;
    private String title;
    private String description;
    private ProfileDTO user;
    private ProfileDTO deliverer;
    private List<ImageDTO> photos = new ArrayList<>();
    private GMapsLocationDTO location;
    private GMapsLocationDTO targetLocation;
    // commented out for now
    // private WeightCategory weightCategory;
    private Long views;
    private Date timeStarted;
    private Date timeConfirmed;
    private BigDecimal price;
    private Integer weight;
    private Long userReviewId;
    private Long delivererReviewId;
    private DeliveryStatus status;

    private Date createdDate;
    private Date modifiedDate;

    public Long getId() {
        return id;
    }

    public void setId(Long id) {
        this.id = id;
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

    public ProfileDTO getUser() {
        return user;
    }

    public void setUser(ProfileDTO user) {
        this.user = user;
    }

    public ProfileDTO getDeliverer() {
        return deliverer;
    }

    public void setDeliverer(ProfileDTO deliverer) {
        this.deliverer = deliverer;
    }

    public List<ImageDTO> getPhotos() {
        return photos;
    }

    public void setPhotos(List<ImageDTO> photos) {
        this.photos = photos;
    }

    public GMapsLocationDTO getLocation() {
        return location;
    }

    public void setLocation(GMapsLocationDTO location) {
        this.location = location;
    }

    public GMapsLocationDTO getTargetLocation() {
        return targetLocation;
    }

    public void setTargetLocation(GMapsLocationDTO targetLocation) {
        this.targetLocation = targetLocation;
    }

    public Long getViews() {
        return views;
    }

    public void setViews(Long views) {
        this.views = views;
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

    public Long getUserReviewId() {
        return userReviewId;
    }

    public void setUserReviewId(Long userReviewId) {
        this.userReviewId = userReviewId;
    }

    public Long getDelivererReviewId() {
        return delivererReviewId;
    }

    public void setDelivererReviewId(Long delivererReviewId) {
        this.delivererReviewId = delivererReviewId;
    }

    public DeliveryStatus getStatus() {
        return status;
    }

    public void setStatus(DeliveryStatus status) {
        this.status = status;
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
}
