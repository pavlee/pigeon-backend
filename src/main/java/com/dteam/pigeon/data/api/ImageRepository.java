package com.dteam.pigeon.data.api;

import org.springframework.data.repository.PagingAndSortingRepository;

import com.dteam.pigeon.model.Image;

public interface ImageRepository extends PagingAndSortingRepository<Image, Long> {

}
