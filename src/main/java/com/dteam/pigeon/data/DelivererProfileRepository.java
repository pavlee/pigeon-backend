package com.dteam.pigeon.data;

import java.util.List;

import org.springframework.data.repository.CrudRepository;

import com.dteam.pigeon.model.DelivererProfile;

public interface DelivererProfileRepository extends CrudRepository<DelivererProfile, Long> {

	List<DelivererProfile> findByUsername(String username);

}
