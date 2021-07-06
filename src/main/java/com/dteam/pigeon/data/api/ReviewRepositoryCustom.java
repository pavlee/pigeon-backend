package com.dteam.pigeon.data.api;

import com.dteam.pigeon.model.Review;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;

import java.util.List;

public interface ReviewRepositoryCustom {

	Page<Review> findByUserID(Long userId, Pageable pageable);
	Page<Review> findByPosterID(Long posterId, Pageable pageable);
	List<Review> findByDeliveryID(Long deliveryID);

}
