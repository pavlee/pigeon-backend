package com.dteam.pigeon.service;

import com.dteam.pigeon.data.DelivererProfileRepository;
import com.dteam.pigeon.data.UserProfileRepository;
import com.dteam.pigeon.enums.SecurityRole;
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
	private DelivererProfileRepository delivererProfileRepository;

	public Profile getUser(User user) {
		Profile profile = null;
		if (user.getRealmRoles().contains(SecurityRole.USER.getName())) {
			profile = userRepository.findByUsername(user.getUsername()).stream().findFirst().get();
		} else if (user.getRealmRoles().contains(SecurityRole.DELIVERER.getName())) {
			profile = delivererProfileRepository.findByUsername(user.getUsername()).stream().findFirst().get();
		} else {
			// FIXME throw an exception
		}
		return profile;
	}

}
