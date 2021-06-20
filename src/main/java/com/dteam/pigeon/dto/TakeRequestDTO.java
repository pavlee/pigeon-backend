package com.dteam.pigeon.dto;

import com.fasterxml.jackson.annotation.JsonInclude;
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
@JsonInclude(JsonInclude.Include.NON_NULL)
public class TakeRequestDTO {

    private Long id;
    private Date createdDate;
    private Date modifiedDate;
    private ProfileDTO user;
    private ProfileDTO deliverer;
    private DeliveryDTO delivery;
    private Long deliveryId;
    private BigDecimal price;
    private boolean confirmed;

}
