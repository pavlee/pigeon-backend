package com.dteam.pigeon.dto.converters;

import com.dteam.pigeon.dto.ReviewDTO;
import com.dteam.pigeon.model.Review;

public class ReviewConverter {

    public static ReviewDTO toDTO(Review review) {

        if (review == null)
            return null;

        ReviewDTO dto = ReviewDTO.builder()
                .id(review.getId())
                .review(review.getReview())
                .deliveryId(review.getDeliveryId())
                .reviewType(review.getReviewType())
                .postedBy(review.getPostedBy())
                .userId(review.getUserId())
                .stars(review.getStars())
                .createdDate(review.getCreatedDate())
                .modifiedDate(review.getModifiedDate())
                .build();
        return dto;
    }

    public static Review fromDTO(ReviewDTO dto) {

        if (dto == null)
            return null;

        Review review = Review.builder()
                .id(dto.getId())
                .review(dto.getReview())
                .reviewType(dto.getReviewType())
                .deliveryId(dto.getDeliveryId())
                .userId(dto.getUserId())
                .postedBy(dto.getPostedBy())
                .stars(dto.getStars()).build();
        review.setCreatedDate(dto.getCreatedDate());
        review.setModifiedDate(dto.getModifiedDate());
        return review;
    }

}
