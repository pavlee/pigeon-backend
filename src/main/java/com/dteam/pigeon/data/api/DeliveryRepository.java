package com.dteam.pigeon.data.api;

import java.math.BigDecimal;
import java.time.LocalDate;
import java.util.Optional;

import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.PagingAndSortingRepository;

import com.dteam.pigeon.model.Delivery;

public interface DeliveryRepository extends PagingAndSortingRepository<Delivery, Long> {
	
	@Query(value = "SELECT DISTINCT d FROM Delivery d LEFT JOIN FETCH d.photos", countQuery = "select count(DISTINCT d) FROM Delivery d")
	Page<Delivery> findAllCustom(LocalDate dateFrom, BigDecimal priceFrom, BigDecimal priceTo, BigDecimal weightFrom, BigDecimal weightTo, Pageable pageable);

	@Query(name = "FROM Delivery d LEFT JOIN FETCH d.photos LEFT JOIN FETCH d.bids WHERE d.id = ?1")
	Optional<Delivery> findById(Long id);

}