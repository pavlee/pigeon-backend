package com.dteam.pigeon.service;

import com.dteam.pigeon.controller.exception.ConflictException;
import com.dteam.pigeon.controller.exception.InternalServerException;
import com.dteam.pigeon.controller.exception.NotFoundException;
import com.dteam.pigeon.data.api.DelivererProfileRepository;
import com.dteam.pigeon.data.api.UserProfileRepository;
import com.dteam.pigeon.enums.SecurityRole;
import com.dteam.pigeon.model.DelivererProfile;
import com.dteam.pigeon.model.UserProfile;
import com.dteam.pigeon.model.base.Profile;
import com.dteam.pigeon.model.pojo.security.User;
import org.keycloak.representations.idm.CredentialRepresentation;
import org.keycloak.representations.idm.UserRepresentation;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.PageRequest;
import org.springframework.data.domain.Pageable;
import org.springframework.data.domain.Sort;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import javax.persistence.EntityManager;
import javax.persistence.PersistenceContext;
import java.util.ArrayList;
import java.util.Date;
import java.util.List;

@Service
@Transactional
public class UserService {

	@Autowired
	private UserProfileRepository userRepository;

	@Autowired
	private DelivererProfileRepository delivererRepository;

	@Autowired
	private KeycloakAdminClient keycloak;

	@Autowired
	private User user;

	@PersistenceContext
	private EntityManager em;

	public UserProfile getUserByID(Long id) {
		return userRepository.findById(id)
				.orElseThrow(() -> new NotFoundException(String.format("Couldn't find user with id %d", id)));
	}

	public DelivererProfile getDelivererByID(Long id) {
		return delivererRepository.findById(id)
				.orElseThrow(() -> new NotFoundException(String.format("Couldn't find deliverer with id %d", id)));
	}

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

	public Page<? extends Profile> getUsers(int page, int pageSize, String sortColumn, Sort.Direction sortDirection, boolean delivererProfiles) {
		Sort sort = Sort.by(sortDirection, sortColumn);
		Pageable pagination = PageRequest.of(page, pageSize, sort);
		Page<? extends Profile> result = null;

		if (delivererProfiles)
			result = delivererRepository.findAll(pagination);
		else
			result = userRepository.findAll(pagination);

		return result;
	}

	public DelivererProfile createDelivererProfile(DelivererProfile deliverer, boolean kcUserExists) {
		return (DelivererProfile) createUser(deliverer, kcUserExists);
	}

	public UserProfile createUserProfile(UserProfile user, boolean kcUserExists) {
		return (UserProfile) createUser(user, kcUserExists);
	}

	public Profile createUser(Profile profile, boolean kcUserExists) {
		UserRepresentation keycloakUser = keycloak.mapAppUserToKeycloakRepresentation(profile, profile.getUsername());

		if (!kcUserExists && keycloakUser.getId() != null) {
			throw new ConflictException(String.format("User with username %s already exists", profile.getUsername()));
		}

		if (!userRepository.findByUsername(profile.getUsername()).isEmpty()) {
			throw new ConflictException(String.format("User with username %s already exists in the database", profile.getUsername()));
		}

		try {
			Date now = new Date();
			profile.setCreatedDate(now);
			profile.setModifiedDate(now);
			String password = profile.getPassword();

			if (profile instanceof DelivererProfile) {
				profile = delivererRepository.save((DelivererProfile) profile);
			} else {
				profile = userRepository.save((UserProfile) profile);
			}

			if (!kcUserExists) {
				CredentialRepresentation credential = new CredentialRepresentation();
				credential.setValue(password);
				keycloak.addUserWithCredentials(keycloakUser, credential);
			} else {
				// in the case of existing user just add roles to keycloak. This is mainly the case with social logins
				// using external identity providers, where the keycloak user is created upon first login, but we don't
				// have any roles assigned to it, and the user profile doesn't exist inside our database
				List<String> roles = new ArrayList<>();
				if (profile instanceof DelivererProfile) {
					roles.add(SecurityRole.DELIVERER.getName());
				} else {
					roles.add(SecurityRole.USER.getName());
				}

				keycloak.addRealmRolesToUser(keycloakUser.getId(), roles);
			}
			return profile;
		} catch (Exception e) {
			e.printStackTrace();
			throw new InternalServerException("Failed to create user");
		}
	}

	public DelivererProfile updateDelivererProfile(DelivererProfile deliverer) {
		return (DelivererProfile) updateUser(deliverer);
	}

	public UserProfile updateUserProfile(UserProfile user) {
		return (UserProfile) updateUser(user);
	}

	public Profile updateUser(Profile profile) {
		Profile currentProfile = null;
		if (profile instanceof DelivererProfile)
			currentProfile = delivererRepository.findById(profile.getId()).orElseThrow(() -> new NotFoundException("User with this id doesn't exist"));
		else
			currentProfile = userRepository.findById(profile.getId()).orElseThrow(() -> new NotFoundException("User with this id doesn't exist"));

		em.detach(currentProfile);

		try {
			Date now = new Date();
			profile.setModifiedDate(now);

			if (profile instanceof DelivererProfile)
				profile = delivererRepository.save((DelivererProfile) profile);
			else
				profile = userRepository.save((UserProfile) profile);

			keycloak.updateUser(profile, currentProfile);
			return profile;
		} catch (Exception e) {
			e.printStackTrace();
			throw new InternalServerException(String.format("Updating user %s failed", currentProfile.getUsername()));
		}
	}

	public void resetPassword() {
		Profile profile = getUser(user);
		keycloak.sendResetPasswordEmail(profile);
	}

}
