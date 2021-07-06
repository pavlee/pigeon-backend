package com.dteam.pigeon.controller;

import com.dteam.pigeon.data.api.ReviewRepository;
import com.dteam.pigeon.dto.PageableDTO;
import com.dteam.pigeon.dto.ReviewDTO;
import com.dteam.pigeon.dto.converters.ReviewConverter;
import com.dteam.pigeon.model.Review;
import com.dteam.pigeon.service.ReviewService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Sort.Direction;
import org.springframework.web.bind.annotation.DeleteMapping;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

import java.util.List;

@RestController
@RequestMapping("reviews")
public class ReviewController {

	@Autowired
	private ReviewRepository reviewRepository;

	@Autowired
	private ReviewService reviewService;

	@GetMapping("/user/{userId}")
	public PageableDTO getReviewsByUser(
			@RequestParam(value = "page", defaultValue = "0") Integer page,
			@RequestParam(value = "pageSize", defaultValue = "12") Integer pageSize,
			@RequestParam(value = "sortColumn", defaultValue = "createdDate") String sortColumn,
			@RequestParam(value = "sortDirection", defaultValue = "DESC") Direction sortDirection,
			@PathVariable("userId") Long userId)
	{
		Page<Review> result = reviewService.listReviewsByUserId(userId, page, pageSize, sortColumn, sortDirection);
		List<ReviewDTO> dtos = ReviewConverter.toDTOs(result.getContent());

		Integer totalPages = result.getTotalPages();

		PageableDTO pageable = PageableDTO.builder()
				.page(page)
				.pageSize(pageSize)
				.totalPages(totalPages)
				.list(dtos)
				.build();

		return pageable;
	}

	@GetMapping("/poster/{userId}")
	public PageableDTO getReviewsByPoster(
			@RequestParam(value = "page", defaultValue = "0") Integer page,
			@RequestParam(value = "pageSize", defaultValue = "12") Integer pageSize,
			@RequestParam(value = "sortColumn", defaultValue = "createdDate") String sortColumn,
			@RequestParam(value = "sortDirection", defaultValue = "DESC") Direction sortDirection,
			@PathVariable("userId") Long userId)
	{
		Page<Review> result = reviewService.listReviewsByPosterId(userId, page, pageSize, sortColumn, sortDirection);
		List<ReviewDTO> dtos = ReviewConverter.toDTOs(result.getContent());

		Integer totalPages = result.getTotalPages();

		PageableDTO pageable = PageableDTO.builder()
				.page(page)
				.pageSize(pageSize)
				.totalPages(totalPages)
				.list(dtos)
				.build();

		return pageable;
	}

	@GetMapping("/{deliveryId}")
	public List<ReviewDTO> getReviewsByDeliveryID(@PathVariable("deliveryId") Long deliveryId)
	{
		List<Review> result = reviewService.listReviewsByDeliveryID(deliveryId);
		List<ReviewDTO> dtos = ReviewConverter.toDTOs(result);
		return dtos;
	}

	@PostMapping(path = "/{deliveryId}")
	public ReviewDTO createReview(@RequestBody(required = true) ReviewDTO reviewDTO,
							 @PathVariable("deliveryId") Long deliveryId) {
		return ReviewConverter.toDTO(reviewService.createReview(deliveryId, ReviewConverter.fromDTO(reviewDTO)));
	}
	
	@DeleteMapping(path = "/{id}")
	public void deleteReview(@PathVariable("id") Long id) {
		reviewRepository.deleteById(id);
	}
	
}