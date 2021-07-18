package com.dteam.pigeon.dto.converters;

import com.dteam.pigeon.dto.GMapsLocationDTO;
import com.dteam.pigeon.model.GMapsLocation;

public class GMapsLocationConverter {

    public static GMapsLocationDTO toDTO(GMapsLocation location) {

        if (location == null)
            return null;

        GMapsLocationDTO dto = GMapsLocationDTO.builder()
                .id(location.getId())
                .address(location.getAddress())
                .latitude(location.getLatitude())
                .longitude(location.getLongitude())
                .municipality(MunicipalityConverter.toDTO(location.getMunicipality()))
                .build();
        return dto;
    }

    public static GMapsLocation fromDTO(GMapsLocationDTO dto) {

        if (dto == null)
            return null;

        GMapsLocation location = GMapsLocation.builder()
                .id(dto.getId())
                .address(dto.getAddress())
                .latitude(dto.getLatitude())
                .longitude(dto.getLongitude())
                .municipality(MunicipalityConverter.fromDTO(dto.getMunicipality()))
                .build();
        return location;
    }

}
