package com.dteam.pigeon.controller;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

import com.dteam.pigeon.data.ProfileRepository;
import com.dteam.pigeon.model.Profile;

@RestController
@RequestMapping("profile")
public class ProfilController {

	@Autowired
	private ProfileRepository repo;
	
	@GetMapping
	public Profile getProfile(@RequestParam(value = "username") String username) {
		return repo.findByUsername(username).stream().findFirst().orElse(null);
	}
	
	@PostMapping
	public void createProfile(@RequestBody(required = true) Profile profile) {
		repo.save(profile);
	}
	
}
