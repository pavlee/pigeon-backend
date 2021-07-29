package com.dteam.pigeon.dto.converters;

import com.dteam.pigeon.dto.DeliveryDTO;
import com.dteam.pigeon.model.DelivererProfile;
import com.dteam.pigeon.model.Delivery;
import com.dteam.pigeon.model.UserProfile;

import java.util.ArrayList;
import java.util.List;
import java.util.stream.Collectors;

public class DeliveryConverter {

    public static List<DeliveryDTO> toDTOs(List<Delivery> deliveries) {
        if (deliveries == null || deliveries.isEmpty())
            return new ArrayList<>();

        return deliveries.stream().map(DeliveryConverter::toDTO).collect(Collectors.toList());
    }

    public static DeliveryDTO toDTO(Delivery delivery) {
        DeliveryDTO dto = DeliveryDTO.builder()
                .id(delivery.getId())
                .deliverer(ProfileConverter.toDTO(delivery.getDeliverer()))
                .user(ProfileConverter.toDTO(delivery.getUser()))
                .createdDate(delivery.getCreatedDate())
                .modifiedDate(delivery.getModifiedDate())
                .price(delivery.getPrice())
                .title(delivery.getTitle())
                .description(delivery.getDescription())
                .photos(ImageConverter.toDTOs(delivery.getPhotos()))
                .location(GMapsLocationConverter.toDTO(delivery.getLocation()))
                .targetLocation(GMapsLocationConverter.toDTO(delivery.getTargetLocation()))
                .timeConfirmed(delivery.getTimeConfirmed())
                .timeStarted(delivery.getTimeStarted())
                .deadline(delivery.getDeadline())
                .views(delivery.getViews())
                .weight(delivery.getWeight())
                .userReviewId(delivery.getUserReview() != null ? delivery.getUserReview().getId() : null)
                .delivererReviewId(delivery.getDelivererReview() != null ? delivery.getDelivererReview().getId() : null)
                .status(delivery.getStatus())
                .build();
        return dto;
    }

    public static Delivery fromDTO(DeliveryDTO dto) {
        Delivery delivery = Delivery.builder()
                .id(dto.getId())
                .deliverer((DelivererProfile) ProfileConverter.fromDTO(dto.getDeliverer()))
                .user((UserProfile) ProfileConverter.fromDTO(dto.getUser()))
                .description(dto.getDescription())
                .title(dto.getTitle())
                .location(GMapsLocationConverter.fromDTO(dto.getLocation()))
                .targetLocation(GMapsLocationConverter.fromDTO(dto.getTargetLocation()))
                .price(dto.getPrice())
                .timeConfirmed(dto.getTimeConfirmed())
                .timeStarted(dto.getTimeStarted())
                .deadline(dto.getDeadline())
                .weight(dto.getWeight())
                .build();

        return delivery;
    }

}