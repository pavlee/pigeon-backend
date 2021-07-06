package com.dteam.pigeon.dto.converters;

import com.dteam.pigeon.dto.TakeRequestDTO;
import com.dteam.pigeon.model.Delivery;
import com.dteam.pigeon.model.TakeRequest;

public class TakeRequestConverter {

    public static TakeRequestDTO toDTO(TakeRequest request) {

        if (request == null)
            return null;

        TakeRequestDTO dto = TakeRequestDTO.builder()
                .id(request.getId())
                .createdDate(request.getCreatedDate())
                .modifiedDate(request.getModifiedDate())
                .user(ProfileConverter.toDTO(request.getUser()))
                .deliverer(ProfileConverter.toDTO(request.getDeliverer()))
                .delivery(DeliveryConverter.toDTO(request.getDelivery()))
                .confirmed(request.isConfirmed())
                .price(request.getPrice()).build();
        return dto;
    }

    public static TakeRequest fromDTO(TakeRequestDTO dto) {

        if (dto == null)
            return null;

        TakeRequest bid = TakeRequest.builder()
                .id(dto.getId())
                .delivery(new Delivery(dto.getDeliveryId()))
                .price(dto.getPrice())
                .build();

        return bid;
    }

}