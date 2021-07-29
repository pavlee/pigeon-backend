package com.dteam.pigeon.service;

import com.dteam.pigeon.controller.exception.BadInputException;
import com.dteam.pigeon.controller.exception.ConflictException;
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
                throw new BadInputException(String.format("Can't vote on a canceled delivery"));
            }

            if (delivery.getStatus() != DeliveryStatus.SUCCESSFUL && delivery.getStatus() != DeliveryStatus.FAILED) {
                throw new BadInputException(String.format("In order to post a review a delivery needs to be in a completed state (successful or failed)"));
            }

            Date now = new Date();
            review.setCreatedDate(now);
            review.setModifiedDate(now);
            review.setPostedBy(user.getUsername());
            Profile profile = userService.getUser(user);

            Long posterId = null;
            // user that is reviewed
            Long userId = null;

            boolean userReviewer = profile instanceof UserProfile && review.getReviewType() == ReviewType.DELIVERER;
            boolean delivererReviewer = profile instanceof DelivererProfile && review.getReviewType() == ReviewType.USER;

            if (userReviewer) {
                posterId = ((UserProfile) profile).getId();
                userId = delivery.getDeliverer().getId();
                List<Review> reviews = listReviewsByPosterAndDelivery(deliveryId, posterId, ReviewType.DELIVERER);
                if (!reviews.isEmpty()) {
                    throw new ConflictException(String.format("User can't post more than one review on a single delivery"));
                }
            } else if (delivererReviewer) {
                posterId = ((DelivererProfile) profile).getId();
                userId = delivery.getUser().getId();
                List<Review> reviews = listReviewsByPosterAndDelivery(deliveryId, posterId, ReviewType.USER);
                if (!reviews.isEmpty()) {
                    throw new ConflictException(String.format("User can't post more than one review on a single delivery"));
                }
            } else {
                // TODO throw exception
            }

            review.setPosterId(posterId);
            review.setUserId(userId);
            review.setDeliveryId(deliveryId);

            review = reviewRepository.save(review);
            if (userReviewer) {
                delivery.setUserReview(review);
                List<Review> reviews = listReviewsByDelivererId(userId);
                Double rating = calculateAverageRating(reviews);
                UserProfile user = userService.getUserByID(userId);
                user.setRating(rating);
                userService.saveUser(user);
            } else if (delivererReviewer) {
                delivery.setDelivererReview(review);
                List<Review> reviews = listReviewsByUserId(userId);
                Double rating = calculateAverageRating(reviews);
                DelivererProfile user = userService.getDelivererByID(userId);
                user.setRating(rating);
                userService.saveUser(user);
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

    public List<Review> listReviewsByUserId(Long userId) {
        return reviewRepositoryCustom.findAllForUser(userId);
    }

    public List<Review> listReviewsByDelivererId(Long delivererId) {
        return reviewRepositoryCustom.findAllForDeliverer(delivererId);
    }

    public Page<Review> listReviewsByPosterId(Long posterId, Integer page, Integer pageSize, String sortColumn, Sort.Direction sortDirection) {
        Sort sort = Sort.by(sortDirection, sortColumn);
        Pageable pagination = PageRequest.of(page, pageSize, sort);
        return reviewRepositoryCustom.findByPosterID(posterId, pagination);
    }

    public List<Review> listReviewsByDeliveryID(Long deliveryID) {
        return reviewRepositoryCustom.findByDeliveryID(deliveryID);
    }

    public List<Review> listReviewsByPosterAndDelivery(Long deliveryId, Long posterId, ReviewType reviewType) {
        return reviewRepositoryCustom.findAllByDeliveryAndPoster(deliveryId, posterId, reviewType);
    }

    public Double calculateAverageRating(List<Review> reviews) {
        Double starsTotal = reviews.stream().map(Review::getStars).reduce(0, Integer::sum).doubleValue();
        return starsTotal / reviews.size();
    }

}