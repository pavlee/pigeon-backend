package com.dteam.pigeon.data.api;

import com.dteam.pigeon.model.Review;
import com.dteam.pigeon.model.enums.ReviewType;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;

import java.util.List;

public interface ReviewRepositoryCustom {

	List<Review> findAllByDeliveryAndPoster(Long deliveryId, Long posterId, ReviewType reviewType);
	List<Review> findAllForUser(Long userId);
	List<Review> findAllForDeliverer(Long userId);
	Page<Review> findByUserID(Long userId, Pageable pageable);
	Page<Review> findByPosterID(Long posterId, Pageable pageable);
	List<Review> findByDeliveryID(Long deliveryID);

}
