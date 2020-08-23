package com.dteam.pigeon.controller;

import java.util.Date;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.HttpStatus;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;
import org.springframework.web.server.ResponseStatusException;

import com.dteam.pigeon.data.DelivererProfileRepository;
import com.dteam.pigeon.data.UserProfileRepository;
import com.dteam.pigeon.model.DelivererProfile;
import com.dteam.pigeon.model.UserProfile;
import com.dteam.pigeon.model.base.Profile;

@RestController
@RequestMapping("profile")
public class ProfilesController {

	@Autowired
	private DelivererProfileRepository deliverers;
	
	@Autowired
	private UserProfileRepository users;
	
	@GetMapping
	public Profile getDelivererProfile(
			@RequestParam(value = "username") String username, 
			@RequestParam(value = "type") String type)
	{
		if ("deliverer".equalsIgnoreCase(type)) {
			return deliverers.findByUsername(username).stream().findFirst().orElse(null);
		} else if ("user".equalsIgnoreCase(type)) {
			return users.findByUsername(username).stream().findFirst().orElse(null);
		} else {
			// FIXME poruka se ne prikazuje u odgovoru
			throw new ResponseStatusException(HttpStatus.BAD_REQUEST, "Invalid profile type. Possible types: [deliverer, user]", null);
		}
	}
	
	@PostMapping(path = "user")
	public void createUserProfile(@RequestBody(required = true) UserProfile profile) {
		Date now = new Date();
		profile.setCreatedDate(now);
		profile.setModifiedDate(now);
		users.save(profile);
	}
	
	@PostMapping(path = "deliverer")
	public void createDelivererProfile(@RequestBody(required = true) DelivererProfile profile) {
		Date now = new Date();
		profile.setCreatedDate(now);
		profile.setModifiedDate(now);
		deliverers.save(profile);
	}
	
}
