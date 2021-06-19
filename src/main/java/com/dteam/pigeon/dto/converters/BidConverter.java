package com.dteam.pigeon.dto.converters;

import com.dteam.pigeon.dto.BidDTO;
import com.dteam.pigeon.model.Bid;
import com.dteam.pigeon.model.DelivererProfile;
import com.dteam.pigeon.model.Delivery;

public class BidConverter {

    public static BidDTO toDTO(Bid bid) {

        if (bid == null)
            return null;

        BidDTO dto = BidDTO.builder()
                .id(bid.getId())
                .createdDate(bid.getCreatedDate())
                .modifiedDate(bid.getModifiedDate())
                .delivererId(bid.getDeliverer() != null ? bid.getDeliverer().getId() : null)
                .deliveryId(bid.getDelivery() != null ? bid.getDelivery().getId() : null)
                .price(bid.getPrice()).build();
        return dto;
    }

    public static Bid fromDTO(BidDTO dto) {

        if (dto == null)
            return null;

        Bid bid = Bid.builder()
                .id(dto.getId())
                .deliverer(new DelivererProfile(dto.getDelivererId()))
                .delivery(new Delivery(dto.getDeliveryId()))
                .price(dto.getPrice())
                .build();

        bid.setCreatedDate(dto.getCreatedDate());
        bid.setModifiedDate(dto.getModifiedDate());
        return bid;
    }

}
