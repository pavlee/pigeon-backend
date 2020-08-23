package com.dteam.pigeon.controller;

import java.util.Date;
import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.PageRequest;
import org.springframework.data.domain.Pageable;
import org.springframework.data.domain.Sort;
import org.springframework.data.domain.Sort.Direction;
import org.springframework.web.bind.annotation.DeleteMapping;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

import com.dteam.pigeon.data.ReviewRepository;
import com.dteam.pigeon.model.Review;

@RestController
@RequestMapping("reviews")
public class ReviewController {

	@Autowired
	private ReviewRepository reviews;
	
	@GetMapping
	public List<Review> getReviews(
			@RequestParam(value = "offset", defaultValue = "0") Integer offset, 
			@RequestParam(value = "limit", defaultValue = "12") Integer limit,
			@RequestParam(value = "username", required = true) String username)
	{
		Sort sort = Sort.by(Direction.DESC, "createdDate");
		Pageable pagination = PageRequest.of(offset, limit, sort);
		Page<Review> result = reviews.findByProfile(username, pagination);
		return result.getContent();
	}
	
	@PostMapping
	public void createReview(@RequestBody(required = true) Review review) {
		review.setCreatedDate(new Date());
		reviews.save(review);
	}
	
	@DeleteMapping(path = "/{id}")
	public void deleteReview(@PathVariable("id") Long id) {
		reviews.deleteById(id);
	}
	
}