package com.dteam.pigeon.dto;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.io.Serializable;
import java.util.Date;

@Data
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class ReviewDTO implements Serializable {

    private Long id;
    private Long deliveryId;
    private Long userId;
    private Long posterId;
    private String postedBy;
    private String review;
    private Integer stars;
    private String reviewType;
    private Date createdDate;
    private Date modifiedDate;

}
