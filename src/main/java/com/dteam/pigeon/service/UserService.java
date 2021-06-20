package com.dteam.pigeon.service;

import com.dteam.pigeon.data.api.DelivererProfileRepository;
import com.dteam.pigeon.data.api.UserProfileRepository;
import com.dteam.pigeon.enums.SecurityRole;
import com.dteam.pigeon.model.DelivererProfile;
import com.dteam.pigeon.model.UserProfile;
import com.dteam.pigeon.model.base.Profile;
import com.dteam.pigeon.model.pojo.security.User;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

@Service
@Transactional
public class UserService {

	@Autowired
	private UserProfileRepository userRepository;

	@Autowired
	private DelivererProfileRepository delivererRepository;

	public Profile getUser(String username) {
		Profile profile = userRepository.findByUsername(username).stream().findFirst().orElse(null);
		if (profile == null)
			profile = delivererRepository.findByUsername(username).stream().findFirst().get();

		return profile;
	}

	public UserProfile getUserProfile(String username) {
		return (UserProfile) userRepository.findByUsername(username).stream().findFirst().orElse(null);
	}

	public DelivererProfile getDelivererProfile(String username) {
		return (DelivererProfile) delivererRepository.findByUsername(username).stream().findFirst().orElse(null);
	}

	public Profile getUser(User user) {
		Profile profile = null;
		if (user.getRealmRoles().contains(SecurityRole.USER.getName())) {
			profile = userRepository.findByUsername(user.getUsername()).stream().findFirst().get();
		} else if (user.getRealmRoles().contains(SecurityRole.DELIVERER.getName())) {
			profile = delivererRepository.findByUsername(user.getUsername()).stream().findFirst().get();
		} else {
			// FIXME throw an exception
		}
		return profile;
	}

	public Profile saveUser(Profile profile) {
		if (profile instanceof UserProfile) {
			profile = userRepository.save((UserProfile) profile);
		} else if (profile instanceof DelivererProfile) {
			profile = delivererRepository.save((DelivererProfile) profile);
		}
		return profile;
	}



}
