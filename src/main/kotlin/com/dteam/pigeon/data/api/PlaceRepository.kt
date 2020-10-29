package com.dteam.pigeon.data.api

import com.dteam.pigeon.model.codelist.Place
import org.springframework.data.jpa.repository.Query
import org.springframework.data.repository.CrudRepository

interface PlaceRepository : CrudRepository<Place?, Long?> {
    @Query(name = "FROM Place p LEFT JOIN FETCH p.municipality m WHERE p.municipality.code = :municipality")
    fun findByMunicipality(municipality: String?): MutableList<Place?>?
}