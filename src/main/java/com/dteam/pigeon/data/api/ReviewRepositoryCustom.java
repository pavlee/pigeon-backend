package com.dteam.pigeon.data.api;

import com.dteam.pigeon.model.Review;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;

public interface ReviewRepositoryCustom {

	Page<Review> findByUsername(String username, Pageable pageable);
	
}
