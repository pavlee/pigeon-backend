package com.dteam.pigeon.dto;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.io.Serializable;
import java.util.List;

@Data
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class PageableDTO implements Serializable {

	private Integer page;
	private Integer pageSize;
	private Integer totalPages;

	private List<?> list;

}
