package com.dteam.pigeon.controller;

import com.dteam.pigeon.controller.exception.NotFoundException;
import com.dteam.pigeon.data.api.DeliveryRepository;
import com.dteam.pigeon.dto.DeliveryDTO;
import com.dteam.pigeon.dto.PageableDTO;
import com.dteam.pigeon.dto.converters.DeliveryConverter;
import com.dteam.pigeon.model.Delivery;
import com.dteam.pigeon.service.DeliveryService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Sort.Direction;
import org.springframework.format.annotation.DateTimeFormat;
import org.springframework.web.bind.annotation.DeleteMapping;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RequestPart;
import org.springframework.web.bind.annotation.RestController;
import org.springframework.web.multipart.MultipartFile;

import java.math.BigDecimal;
import java.time.LocalDate;
import java.util.List;

@RestController
@RequestMapping("deliveries")
public class DeliveryController {

	@Autowired
	private DeliveryService deliveryService;

	@Autowired
	private DeliveryRepository deliveryRepository;
	
	@GetMapping
	public PageableDTO getDeliveries(
			@RequestParam(value = "page", defaultValue = "0") Integer page,
			@RequestParam(value = "pageSize", defaultValue = "12") Integer pageSize,
			@RequestParam(value = "sortColumn", defaultValue = "createdDate") String sortColumn,
			@RequestParam(value = "sortDirection", defaultValue = "DESC") Direction sortDirection,
			@RequestParam(value = "municipality", required = false) List<String> municipalities,
			@RequestParam(value = "dateFrom", required = false) @DateTimeFormat(iso = DateTimeFormat.ISO.DATE) LocalDate dateFrom,
			@RequestParam(value = "priceFrom", required = false) BigDecimal priceFrom,
			@RequestParam(value = "priceTo", required = false) BigDecimal priceTo,
			@RequestParam(value = "weightFrom", required = false) BigDecimal weightFrom,
			@RequestParam(value = "weightTo", required = false) BigDecimal weightTo)
	{
		Page<Delivery> result = deliveryService.listDeliveries(dateFrom, priceFrom, priceTo, weightFrom, weightTo, municipalities,
				page, pageSize, sortColumn, sortDirection);

		List<DeliveryDTO> dtos = DeliveryConverter.toDTOs(result.getContent());
		Integer totalPages = result.getTotalPages();
		
		PageableDTO pageable = PageableDTO.builder()
				.page(page)
				.pageSize(pageSize)
				.totalPages(totalPages)
				.list(dtos).build();
		
		return pageable;
	}

	@PostMapping
	public DeliveryDTO createDelivery(@RequestPart("delivery") DeliveryDTO deliveryDTO, @RequestPart("files") MultipartFile[] files) {
		Delivery delivery = DeliveryConverter.fromDTO(deliveryDTO);
		delivery = deliveryService.createDelivery(delivery, files);
		return DeliveryConverter.toDTO(delivery);
	}

	@GetMapping("/{id}")
	public DeliveryDTO getDeliveryByID(@PathVariable("id") Long id) {
		Delivery delivery = deliveryRepository.findById(id)
				.orElseThrow(() -> new NotFoundException(String.format("Delivery with ID %d could not be found", id)));
		return DeliveryConverter.toDTO(delivery);
	}
	
	@DeleteMapping(path = "/{id}")
	public void deleteDelivery(@PathVariable("id") Long id) {
		deliveryRepository.deleteById(id);
	}

}