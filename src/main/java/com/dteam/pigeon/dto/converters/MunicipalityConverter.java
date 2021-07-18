package com.dteam.pigeon.dto.converters;

import com.dteam.pigeon.dto.MunicipalityDTO;
import com.dteam.pigeon.model.codelist.Municipality;

public class MunicipalityConverter {

    public static MunicipalityDTO toDTO(Municipality municipality) {

        if (municipality == null)
            return null;

        MunicipalityDTO dto = MunicipalityDTO.builder()
                .id(municipality.getId())
                .name(municipality.getName())
                .code(municipality.getCode())
                .build();
        return dto;
    }

    public static Municipality fromDTO(MunicipalityDTO dto) {

        if (dto == null)
            return null;

        Municipality municipality = Municipality.builder()
                .id(dto.getId())
                .name(dto.getName())
                .code(dto.getCode()).build();
        return municipality;
    }

}
