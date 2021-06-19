package com.dteam.pigeon.controller;

import com.dteam.pigeon.data.api.MunicipalityRepository;
import com.dteam.pigeon.data.api.PlaceRepository;
import com.dteam.pigeon.model.codelist.Municipality;
import com.dteam.pigeon.model.codelist.Place;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import java.util.ArrayList;
import java.util.List;

@RestController
@RequestMapping("codelists")
public class CodelistController {

	@Autowired
	private MunicipalityRepository municipalityRepository;

	@Autowired
	private PlaceRepository placeRepository;

	@GetMapping("/municipalities")
	public List<Municipality> getMunicipality()
	{
		List<Municipality> municipalities = new ArrayList<>();
		Iterable<Municipality> it = municipalityRepository.findAll();
		it.forEach(municipalities::add);
		return municipalities;
	}

	@GetMapping("/places/{municipality}")
	public List<Place> getPlaces(@PathVariable(value = "municipality", required = true) String municipality)
	{
		return placeRepository.findByMunicipality(municipality);
	}

}