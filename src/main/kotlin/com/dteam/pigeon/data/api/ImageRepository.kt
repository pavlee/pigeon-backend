package com.dteam.pigeon.data.api

import com.dteam.pigeon.model.Image
import org.springframework.data.repository.PagingAndSortingRepository

interface ImageRepository : PagingAndSortingRepository<Image?, Long?> 