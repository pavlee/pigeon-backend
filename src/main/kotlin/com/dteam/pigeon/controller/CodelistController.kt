package com.dteam.pigeon.controller

import com.dteam.pigeon.data.api.MunicipalityRepository
import com.dteam.pigeon.data.api.PlaceRepository
import com.dteam.pigeon.model.codelist.Municipality
import com.dteam.pigeon.model.codelist.Place
import org.springframework.beans.factory.annotation.Autowired
import org.springframework.web.bind.annotation.GetMapping
import org.springframework.web.bind.annotation.PathVariable
import org.springframework.web.bind.annotation.RequestMapping
import org.springframework.web.bind.annotation.RestController

@RestController
@RequestMapping("codelists")
class CodelistController {
    @Autowired
    private val municipalityRepository: MunicipalityRepository? = null

    @Autowired
    private val placeRepository: PlaceRepository? = null

    @GetMapping("/municipalities")
    fun getMunicipalities() : MutableList<Municipality?> {
        val it = municipalityRepository!!.findAll()
        return it.toMutableList();
    }

    @GetMapping("/places/{municipality}")
    fun getPlaces(@PathVariable(value = "municipality", required = true) municipality: String?): MutableList<Place?>? {
        return placeRepository!!.findByMunicipality(municipality)
    }
}