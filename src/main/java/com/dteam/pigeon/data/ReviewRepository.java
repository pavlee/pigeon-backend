package com.dteam.pigeon.data;

import com.dteam.pigeon.model.Review;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.PagingAndSortingRepository;

public interface ReviewRepository extends PagingAndSortingRepository<Review, Long> {

	
	@Query(name = "FROM Review r WHERE (r.user.username = ?1 OR r.deliverer.username = ?1) AND r.deleted = false")
	Page<Review> findByUser(String username, Pageable pageable);

	
}
