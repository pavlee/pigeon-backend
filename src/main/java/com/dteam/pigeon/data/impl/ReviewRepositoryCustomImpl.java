package com.dteam.pigeon.data.impl;

import com.dteam.pigeon.data.api.ReviewRepositoryCustom;
import com.dteam.pigeon.model.Review;
import com.dteam.pigeon.model.enums.ReviewType;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.PageImpl;
import org.springframework.data.domain.Pageable;
import org.springframework.data.domain.Sort;
import org.springframework.stereotype.Service;

import javax.persistence.EntityManager;
import javax.persistence.PersistenceContext;
import java.util.List;

@Service
public class ReviewRepositoryCustomImpl implements ReviewRepositoryCustom {

	@PersistenceContext
	private EntityManager em;

	public List<Review> findAllByDeliveryAndPoster(Long deliveryId, Long posterId, ReviewType reviewType) {
		return em.createNamedQuery(Review.FIND_ALL_BY_DELIVERY_AND_POSTER, Review.class)
				.setParameter("deliveryId", deliveryId)
				.setParameter("posterId", posterId)
				.setParameter("reviewType", reviewType)
				.getResultList();
	}

	public List<Review> findAllForUser(Long userId) {
		return em.createNamedQuery(Review.FIND_ALL_FOR_USER, Review.class)
				.setParameter("userId", userId)
				.getResultList();
	}

	public List<Review> findAllForDeliverer(Long userId) {
		return em.createNamedQuery(Review.FIND_ALL_FOR_DELIVERER, Review.class)
				.setParameter("userId", userId)
				.getResultList();
	}

	public Page<Review> findByUserID(Long userId, Pageable pageable) {
		String queryBase = "FROM Review r WHERE r.userId = :userId";
		String query = "SELECT r " + queryBase;
		String countQuery = "SELECT COUNT(r) " + queryBase;

		Sort.Order sort = pageable.getSort().get().findFirst().orElse(null);
		if (sort != null) {
			query += " ORDER BY " + sort.getProperty() + " " + sort.getDirection().name();
		}

		List<Review> reviews = em.createQuery(query, Review.class)
				.setParameter("userId", userId)
				.setFirstResult((int) pageable.getOffset())
				.setMaxResults(pageable.getPageSize())
				.getResultList();

		Long totalCount = em.createQuery(countQuery, Long.class)
				.setParameter("userId", userId)
				.getSingleResult();
		return new PageImpl<>(reviews, pageable, totalCount);
	}

	public Page<Review> findByPosterID(Long posterID, Pageable pageable) {
		String queryBase = "FROM Review r WHERE r.posterId = :posterID";
		String query = "SELECT r " + queryBase;
		String countQuery = "SELECT COUNT(r) " + queryBase;

		Sort.Order sort = pageable.getSort().get().findFirst().orElse(null);
		if (sort != null) {
			query += " ORDER BY " + sort.getProperty() + " " + sort.getDirection().name();
		}

		List<Review> reviews = em.createQuery(query, Review.class)
				.setParameter("posterID", posterID)
				.setFirstResult((int) pageable.getOffset())
				.setMaxResults(pageable.getPageSize())
				.getResultList();

		Long totalCount = em.createQuery(countQuery, Long.class)
				.setParameter("posterID", posterID)
				.getSingleResult();
		return new PageImpl<>(reviews, pageable, totalCount);
	}

	public List<Review> findByDeliveryID(Long deliveryId) {
		String query = "SELECT r FROM Review r WHERE r.deliveryId = :deliveryId";
		List<Review> reviews = em.createQuery(query, Review.class)
				.setParameter("deliveryId", deliveryId)
				.getResultList();
		return reviews;
	}

}