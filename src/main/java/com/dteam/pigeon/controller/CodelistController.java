package com.dteam.pigeon.controller;

import com.dteam.pigeon.dto.PageableDTO;
import com.dteam.pigeon.model.codelist.Municipality;
import com.dteam.pigeon.model.codelist.Place;
import com.dteam.pigeon.service.CodelistService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Sort;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

@RestController
@RequestMapping("codelists")
public class CodelistController {

	@Autowired
	private CodelistService codelistService;

	@GetMapping("/municipalities")
	public PageableDTO getMunicipality(@RequestParam(value = "page", defaultValue = "0") Integer page,
											  @RequestParam(value = "pageSize", defaultValue = "12") Integer pageSize,
											  @RequestParam(value = "sortColumn", defaultValue = "name") String sortColumn,
											  @RequestParam(value = "sortDirection", defaultValue = "ASC") Sort.Direction sortDirection)
	{
		Page<Municipality> result = codelistService.listMunicipalities(page, pageSize, sortColumn, sortDirection);
		Integer totalPages = result.getTotalPages();

		PageableDTO pageable = PageableDTO.builder()
				.page(page)
				.pageSize(pageSize)
				.totalPages(totalPages)
				.list(result.getContent()).build();
		return pageable;
	}

	@GetMapping("/places/{municipality}")
	public PageableDTO getPlaces(@PathVariable(value = "municipality", required = true) String municipality,
								 @RequestParam(value = "page", defaultValue = "0") Integer page,
								 @RequestParam(value = "pageSize", defaultValue = "12") Integer pageSize,
								 @RequestParam(value = "sortColumn", defaultValue = "name") String sortColumn,
								 @RequestParam(value = "sortDirection", defaultValue = "ASC") Sort.Direction sortDirection)
	{

		Page<Place> result = codelistService.listPlaces(municipality, page, pageSize, sortColumn, sortDirection);
		Integer totalPages = result.getTotalPages();

		PageableDTO pageable = PageableDTO.builder()
				.page(page)
				.pageSize(pageSize)
				.totalPages(totalPages)
				.list(result.getContent()).build();

		return pageable;
	}

}