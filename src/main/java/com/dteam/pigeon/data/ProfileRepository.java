package com.dteam.pigeon.data;

import java.util.List;

import org.springframework.data.repository.CrudRepository;

import com.dteam.pigeon.model.Profile;

public interface ProfileRepository extends CrudRepository<Profile, Long> {

	List<Profile> findByUsername(String username);
}
