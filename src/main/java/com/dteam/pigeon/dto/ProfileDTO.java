package com.dteam.pigeon.dto;

import com.dteam.pigeon.model.enums.ProfileType;
import com.fasterxml.jackson.annotation.JsonInclude;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.util.Date;

@Data
@NoArgsConstructor
@AllArgsConstructor
@Builder
@JsonInclude(JsonInclude.Include.NON_NULL)
public class ProfileDTO {

    private Long id;
    private String jmbg;
    private String name;
    private String lastName;
    private String username;
    private String email;
    private ImageDTO photo;
    private AddressDTO address;
    private String phoneNumber;

    private Date createdDate;
    private Date modifiedDate;

    private ProfileType profileType;
    private boolean legalEntity;

    // read only fields
    private Double rating;
    private Integer reviewCount;

    private String password;

}