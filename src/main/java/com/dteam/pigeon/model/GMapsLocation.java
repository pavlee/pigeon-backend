package com.dteam.pigeon.model;

import com.dteam.pigeon.model.codelist.Municipality;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

import javax.persistence.Entity;
import javax.persistence.GeneratedValue;
import javax.persistence.GenerationType;
import javax.persistence.Id;
import javax.persistence.ManyToOne;
import javax.persistence.SequenceGenerator;
import javax.persistence.Table;
import java.io.Serializable;
import java.math.BigDecimal;

@Entity
@Table(schema = "main")
@Data
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class GMapsLocation implements Serializable {

	/**
	 * 
	 */
	private static final long serialVersionUID = 1L;

	@Id
	@GeneratedValue(generator = "gmaps_location_gen", strategy = GenerationType.SEQUENCE)
	@SequenceGenerator(name = "gmaps_location_gen", sequenceName = "gmaps_location_seq")
	private Long id;

	@ManyToOne
	private Municipality municipality;

	private String place;
	private String address;
	private BigDecimal latitude;
	private BigDecimal longitude;

	public Long getId() {
		return id;
	}

	public void setId(Long id) {
		this.id = id;
	}

}