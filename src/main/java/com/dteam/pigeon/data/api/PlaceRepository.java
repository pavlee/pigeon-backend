package com.dteam.pigeon.data.api;

import com.dteam.pigeon.model.codelist.Place;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.PagingAndSortingRepository;

import java.util.List;

public interface PlaceRepository extends PagingAndSortingRepository<Place, Long> {

    @Query(name = "FROM Place p LEFT JOIN FETCH p.municipality m WHERE p.municipality.code = :municipality")
    Page<Place> findByMunicipality(String municipality, Pageable pageable);

}
