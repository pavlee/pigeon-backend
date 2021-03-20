package com.dteam.pigeon.data.api;

import java.util.List;

import org.springframework.data.repository.CrudRepository;

import com.dteam.pigeon.model.UserProfile;
import org.springframework.data.repository.PagingAndSortingRepository;

public interface UserProfileRepository extends PagingAndSortingRepository<UserProfile, Long> {

	List<UserProfile> findByUsername(String username);

}
