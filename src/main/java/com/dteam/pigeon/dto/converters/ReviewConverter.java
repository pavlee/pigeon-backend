package com.dteam.pigeon.dto.converters;

import com.dteam.pigeon.dto.ReviewDTO;
import com.dteam.pigeon.model.Review;
import com.dteam.pigeon.model.enums.ReviewType;

import java.util.ArrayList;
import java.util.List;
import java.util.stream.Collectors;

public class ReviewConverter {

    public static List<ReviewDTO> toDTOs(List<Review> reviews) {

        if (reviews == null || reviews.isEmpty())
            return new ArrayList<>();

        return reviews.stream().map(ReviewConverter::toDTO).collect(Collectors.toList());
    }

    public static ReviewDTO toDTO(Review review) {

        if (review == null)
            return null;

        ReviewDTO dto = ReviewDTO.builder()
                .id(review.getId())
                .review(review.getReview())
                .deliveryId(review.getDeliveryId())
                .reviewType(review.getReviewType().name())
                .postedBy(review.getPostedBy())
                .posterId(review.getPosterId())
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
                .reviewType(ReviewType.valueOf(dto.getReviewType()))
                .stars(dto.getStars()).build();

        return review;
    }

}
