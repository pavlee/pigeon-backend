package com.dteam.pigeon.dto.converters;

import com.dteam.pigeon.dto.DeliveryDTO;
import com.dteam.pigeon.model.DelivererProfile;
import com.dteam.pigeon.model.Delivery;
import com.dteam.pigeon.model.UserProfile;

public class DeliveryConverter {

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
                .views(delivery.getViews())
                .weight(delivery.getWeight())
                .userReviewId(delivery.getUserReview() != null ? delivery.getUserReview().getId() : null)
                .delivererReviewId(delivery.getDelivererReview() != null ? delivery.getDelivererReview().getId() : null)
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
                .weight(dto.getWeight())
                .build();

        delivery.setCreatedDate(dto.getCreatedDate());
        delivery.setModifiedDate(dto.getModifiedDate());

        return delivery;
    }

}
