package com.dteam.pigeon.service;

import com.dteam.pigeon.data.api.DeliveryRepository;
import com.dteam.pigeon.data.api.ReviewRepository;
import com.dteam.pigeon.data.api.ReviewRepositoryCustom;
import com.dteam.pigeon.model.DelivererProfile;
import com.dteam.pigeon.model.Delivery;
import com.dteam.pigeon.model.Review;
import com.dteam.pigeon.model.UserProfile;
import com.dteam.pigeon.model.base.Profile;
import com.dteam.pigeon.model.enums.DeliveryStatus;
import com.dteam.pigeon.model.enums.ReviewType;
import com.dteam.pigeon.model.pojo.security.User;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.PageRequest;
import org.springframework.data.domain.Pageable;
import org.springframework.data.domain.Sort;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.Date;
import java.util.List;

@Service
@Transactional
public class ReviewService {

    @Autowired
    private ReviewRepository reviewRepository;

    @Autowired
    private ReviewRepositoryCustom reviewRepositoryCustom;

    @Autowired
    private UserService userService;

    @Autowired
    private DeliveryRepository deliveryRepository;

    @Autowired
    private User user;

    public Review createReview(Long deliveryId, Review review) {
        Delivery delivery = deliveryRepository.findById(deliveryId).orElse(null);

        if (delivery != null) {

            if (delivery.getStatus() == DeliveryStatus.CANCELED) {
                // TODO can't vote on canceled delivery
                return null;
            }

            if (delivery.getStatus() != DeliveryStatus.SUCCESSFUL && delivery.getStatus() != DeliveryStatus.FAILED) {
                // TODO can vote only after delivery is in one of these phases
                return null;
            }

            Date now = new Date();
            review.setCreatedDate(now);
            review.setModifiedDate(now);
            review.setPostedBy(user.getUsername());
            Profile profile = userService.getUser(user);

            Long posterId = null;
            // user that is reviewed
            Long userId = null;

            boolean userReviewer = profile instanceof UserProfile && ReviewType.valueOf(review.getReviewType()) == ReviewType.DELIVERER;
            boolean delivererReviewer = profile instanceof DelivererProfile && ReviewType.valueOf(review.getReviewType()) == ReviewType.USER;

            if (userReviewer) {
                posterId = ((UserProfile) profile).getId();
                userId = delivery.getDeliverer().getId();
            } else if (delivererReviewer) {
                posterId = ((DelivererProfile) profile).getId();
                userId = delivery.getUser().getId();
            } else {
                // TODO throw exception
            }

            review.setPosterId(posterId);
            review.setUserId(userId);
            review.setDeliveryId(deliveryId);

            review = reviewRepository.save(review);
            if (userReviewer) {
                delivery.setUserReview(review);
            } else if (delivererReviewer) {
                delivery.setDelivererReview(review);
            }

            deliveryRepository.save(delivery);
            return review;
        } else {
            // TODO throw error
        }
        return null;
    }

    public Page<Review> listReviewsByUserId(Long userId, Integer page, Integer pageSize, String sortColumn, Sort.Direction sortDirection) {
        Sort sort = Sort.by(sortDirection, sortColumn);
        Pageable pagination = PageRequest.of(page, pageSize, sort);
        return reviewRepositoryCustom.findByUserID(userId, pagination);
    }

    public Page<Review> listReviewsByPosterId(Long posterId, Integer page, Integer pageSize, String sortColumn, Sort.Direction sortDirection) {
        Sort sort = Sort.by(sortDirection, sortColumn);
        Pageable pagination = PageRequest.of(page, pageSize, sort);
        return reviewRepositoryCustom.findByPosterID(posterId, pagination);
    }

    public List<Review> listReviewsByDeliveryID(Long deliveryID) {
        return reviewRepositoryCustom.findByDeliveryID(deliveryID);
    }

}