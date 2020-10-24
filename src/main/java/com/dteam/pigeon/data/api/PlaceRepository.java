package com.dteam.pigeon.data.api;

import com.dteam.pigeon.model.codelist.Place;
import java.util.List;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.CrudRepository;

public interface PlaceRepository extends CrudRepository<Place, Long> {

    @Query(name = "FROM Place p LEFT JOIN FETCH p.municipality m WHERE p.municipality.code = :municipality")
    List<Place> findByMunicipality(String municipality);

}
