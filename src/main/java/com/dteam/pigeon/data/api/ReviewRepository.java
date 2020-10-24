package com.dteam.pigeon.data.api;

import com.dteam.pigeon.model.Review;
import org.springframework.data.repository.CrudRepository;

public interface ReviewRepository extends CrudRepository<Review, Long> {

}
