package com.dteam.pigeon.data.api;

import java.util.List;

import org.springframework.data.repository.CrudRepository;

import com.dteam.pigeon.model.DelivererProfile;
import org.springframework.data.repository.PagingAndSortingRepository;

public interface DelivererProfileRepository extends PagingAndSortingRepository<DelivererProfile, Long> {

	List<DelivererProfile> findByUsername(String username);

}
