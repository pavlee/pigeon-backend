package com.dteam.pigeon.data;

import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.PagingAndSortingRepository;

import com.dteam.pigeon.model.Review;

public interface ReviewRepository extends PagingAndSortingRepository<Review, Long> {

	
	@Query(name = "FROM Review r LEFT JOIN FETCH r.postedBy WHERE r.profile.username = ?1 AND r.deleted = false")
	Page<Review> findByProfile(String username, Pageable pageable);

	
}
