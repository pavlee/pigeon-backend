package com.dteam.pigeon.dto;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.math.BigDecimal;
import java.util.Date;

@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class BidDTO {

    private Long id;
    private Date createdDate;
    private Date modifiedDate;
    private Long delivererId;
    private Long deliveryId;
    private BigDecimal price;

}
