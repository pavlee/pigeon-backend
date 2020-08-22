package com.dteam.pigeon.data;

import java.util.List;

import org.springframework.data.repository.CrudRepository;

import com.dteam.pigeon.model.UserProfile;

public interface UserProfileRepository extends CrudRepository<UserProfile, Long> {

	List<UserProfile> findByUsername(String username);

}
