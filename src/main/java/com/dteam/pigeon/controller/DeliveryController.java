package com.dteam.pigeon.controller;

import com.dteam.pigeon.data.api.DeliveryRepository;
import com.dteam.pigeon.dto.PageableDTO;
import com.dteam.pigeon.model.DelivererProfile;
import com.dteam.pigeon.model.Delivery;
import com.dteam.pigeon.model.UserProfile;
import com.dteam.pigeon.model.base.Profile;
import com.dteam.pigeon.model.pojo.security.User;
import com.dteam.pigeon.service.UserService;
import java.util.Date;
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

@RestController
@RequestMapping("deliveries")
public class DeliveryController {

	@Autowired
	private DeliveryRepository deliveries;

	@Autowired
	private User user;

	@Autowired
	private UserService userService;
	
	@GetMapping
	public PageableDTO getDeliveries(
			@RequestParam(value = "page", defaultValue = "0") Integer page,
			@RequestParam(value = "pageSize", defaultValue = "12") Integer pageSize,
			@RequestParam(value = "sortColumn", defaultValue = "createdDate") String sortColumn,
			@RequestParam(value = "sortDirection", defaultValue = "DESC") Direction sortDirection)
	{
		Sort sort = Sort.by(sortDirection, sortColumn);
		Pageable pagination = PageRequest.of(page, pageSize, sort);
		Page<Delivery> result = deliveries.findAllCustom(pagination);
		
		Integer totalPages = result.getTotalPages();
		
		PageableDTO pageable = new PageableDTO();
		pageable.setPage(page);
		pageable.setPageSize(pageSize);
		pageable.setTotalPages(totalPages);
		pageable.setList(result.getContent());
		
		return pageable;
	}
	
	@PostMapping
	public void createDelivery(@RequestBody(required = true) Delivery delivery) {
		Profile profile = userService.getUser(user);

		if (profile instanceof UserProfile) {
			delivery.setUser((UserProfile) profile);
		} else {
			delivery.setDeliverer((DelivererProfile) profile);
		}

		delivery.setCreatedDate(new Date());
		delivery.setVisible(false);
		delivery.setDeleted(false);
		deliveries.save(delivery);
	}
	
	@DeleteMapping(path = "/{id}")
	public void deleteDelivery(@PathVariable("id") Long id) {
		deliveries.deleteById(id);
	}

}