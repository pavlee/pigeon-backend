package com.dteam.pigeon.data.impl;

import com.dteam.pigeon.data.api.ReviewRepositoryCustom;
import com.dteam.pigeon.model.Review;
import java.util.List;
import javax.persistence.EntityManager;
import javax.persistence.PersistenceContext;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.PageImpl;
import org.springframework.data.domain.Pageable;
import org.springframework.data.domain.Sort;
import org.springframework.stereotype.Service;

@Service
public class ReviewRepositoryCustomImpl implements ReviewRepositoryCustom {

	@PersistenceContext
	private EntityManager em;

	public Page<Review> findByUsername(String username, Pageable pageable) {
		String queryBase = "FROM Review r";
		String query = "SELECT r " + queryBase;
		String countQuery = "SELECT COUNT(r) " + queryBase;

		Sort.Order sort = pageable.getSort().get().findFirst().orElse(null);
		if (sort != null) {
			query += " ORDER BY " + sort.getProperty() + " " + sort.getDirection().name();
		}

		List<Review> reviews = em.createQuery(query, Review.class)
//				.setParameter("username", username)
				.setFirstResult((int) pageable.getOffset())
				.setMaxResults(pageable.getPageSize())
				.getResultList();

		Long totalCount = em.createQuery(countQuery, Long.class)
//				.setParameter("username", username)
				.getSingleResult();
		return new PageImpl<>(reviews, pageable, totalCount);
	}

	
}
