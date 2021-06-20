package com.dteam.pigeon.dto;

import com.fasterxml.jackson.annotation.JsonInclude;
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
@JsonInclude(JsonInclude.Include.NON_NULL)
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
