package com.dteam.pigeon.dto;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.math.BigDecimal;

@Data
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class GMapsLocationDTO {

    private Long id;
    private String address;
    private BigDecimal latitude;
    private BigDecimal longitude;

}
