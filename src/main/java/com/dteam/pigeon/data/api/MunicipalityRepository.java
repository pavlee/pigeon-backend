package com.dteam.pigeon.data.api;

import com.dteam.pigeon.model.codelist.Municipality;
import org.springframework.data.repository.CrudRepository;
import org.springframework.data.repository.PagingAndSortingRepository;

public interface MunicipalityRepository extends PagingAndSortingRepository<Municipality, Long> {

}
