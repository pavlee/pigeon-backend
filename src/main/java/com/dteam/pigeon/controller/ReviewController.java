package com.dteam.pigeon.controller;

import com.dteam.pigeon.data.DelivererProfileRepository;
import com.dteam.pigeon.data.ReviewRepository;
import com.dteam.pigeon.data.UserProfileRepository;
import com.dteam.pigeon.dto.PageableDTO;
import com.dteam.pigeon.model.DelivererProfile;
import com.dteam.pigeon.model.Review;
import com.dteam.pigeon.model.UserProfile;
import com.dteam.pigeon.model.pojo.security.User;
import java.util.Date;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.PageRequest;
import org.springframework.data.domain.Pageable;
import org.springframework.data.domain.Sort;
import org.springframework.data.domain.Sort.Direction;
import org.springframework.http.HttpStatus;
import org.springframework.web.bind.annotation.DeleteMapping;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;
import org.springframework.web.server.ResponseStatusException;

@RestController
@RequestMapping("reviews")
public class ReviewController {

	@Autowired
	private ReviewRepository reviews;
	
	@Autowired
	private DelivererProfileRepository deliverers;

	@Autowired
	private UserProfileRepository users;

	@Autowired
	private User user;

	@GetMapping
	public PageableDTO getReviews(
			@RequestParam(value = "page", defaultValue = "0") Integer page,
			@RequestParam(value = "pageSize", defaultValue = "12") Integer pageSize,
			@RequestParam(value = "sortColumn", defaultValue = "createdDate") String sortColumn,
			@RequestParam(value = "sortDirection", defaultValue = "DESC") Direction sortDirection,
			@RequestParam(value = "username", required = true) String username)
	{
		Sort sort = Sort.by(sortDirection, sortColumn);
		Pageable pagination = PageRequest.of(page, pageSize, sort);
		Page<Review> result = reviews.findByProfile(username, pagination);

		Integer totalPages = result.getTotalPages();

		PageableDTO pageable = new PageableDTO();
		pageable.setPage(page);
		pageable.setPageSize(pageSize);
		pageable.setTotalPages(totalPages);
		pageable.setList(result.getContent());

		return pageable;
	}
	
	@PostMapping(path = "/{username}")
	public void createReview(@RequestBody(required = true) Review review,
							 @PathVariable("username") String username,
							 @RequestParam(value = "account", defaultValue = "deliverer") String account) {

		if (account.equals("deliverer")) {
			DelivererProfile profile = deliverers.findByUsername(username).stream().findFirst().orElse(null);
			review.setDeliverer(profile);
		} else if (account.equals("user")) {
			UserProfile profile = users.findByUsername(username).stream().findFirst().orElse(null);
			review.setUser(profile);
		} else {
			throw new ResponseStatusException(HttpStatus.BAD_REQUEST, "Invalid profile type. Possible types: [deliverer, user]", null);
		}
		
		Date now = new Date();
		review.setCreatedDate(now);
		review.setModifiedDate(now);
		review.setPostedBy(user.getUsername());
		reviews.save(review);
	}
	
	@DeleteMapping(path = "/{id}")
	public void deleteReview(@PathVariable("id") Long id) {
		reviews.deleteById(id);
	}
	
}