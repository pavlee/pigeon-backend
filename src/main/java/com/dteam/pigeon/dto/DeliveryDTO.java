package com.dteam.pigeon.dto;

import com.dteam.pigeon.model.enums.DeliveryStatus;
import com.fasterxml.jackson.annotation.JsonFormat;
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
    private Date deadline;
    private BigDecimal price;
    private BigDecimal weight;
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
}
