package com.dteam.pigeon.service;

import com.dteam.pigeon.data.api.MunicipalityRepository;
import com.dteam.pigeon.data.api.PlaceRepository;
import com.dteam.pigeon.model.codelist.Municipality;
import com.dteam.pigeon.model.codelist.Place;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.PageRequest;
import org.springframework.data.domain.Pageable;
import org.springframework.data.domain.Sort;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

@Service
@Transactional
public class CodelistService {

    @Autowired
    private MunicipalityRepository municipalityRepository;

    @Autowired
    private PlaceRepository placeRepository;

    public Page<Municipality> listMunicipalities(Integer page, Integer pageSize, String sortColumn, Sort.Direction sortDirection) {
        Sort sort = Sort.by(sortDirection, sortColumn);
        Pageable pagination = PageRequest.of(page, pageSize, sort);
        return municipalityRepository.findAll(pagination);
    }

    public Page<Place> listPlaces(String municipalityCode, Integer page, Integer pageSize, String sortColumn, Sort.Direction sortDirection) {
        Sort sort = Sort.by(sortDirection, sortColumn);
        Pageable pagination = PageRequest.of(page, pageSize, sort);
        return placeRepository.findByMunicipality(municipalityCode, pagination);
    }

}