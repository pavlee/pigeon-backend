package com.dteam.pigeon.model;

import com.dteam.pigeon.model.base.Base;
import com.dteam.pigeon.model.enums.TransportType;
import com.dteam.pigeon.model.enums.WeightCategory;
import java.math.BigDecimal;
import javax.persistence.Entity;
import javax.persistence.EnumType;
import javax.persistence.Enumerated;
import javax.persistence.GeneratedValue;
import javax.persistence.GenerationType;
import javax.persistence.Id;
import javax.persistence.ManyToOne;
import javax.persistence.SequenceGenerator;
import javax.persistence.Table;

//@Entity
//@Table(schema = "main")
public class Tariff extends Base {

	/**
	 * 
	 */
	private static final long serialVersionUID = 1L;

	@Id
	@GeneratedValue(generator = "tariff_gen", strategy = GenerationType.SEQUENCE)
	@SequenceGenerator(name = "tariff_gen", sequenceName = "tariff_seq")
	private Long id;
	
	@ManyToOne
	private DelivererProfile deliverer;
	
	@Enumerated(EnumType.STRING)
	private WeightCategory weightCategory;
	
	@Enumerated(EnumType.STRING)
	private TransportType transportType;

	// tezina u kilogramima
	private Integer maxWeight;
	private BigDecimal price;
	
	public Long getId() {
		return id;
	}

	public void setId(Long id) {
		this.id = id;
	}

	public DelivererProfile getDeliverer() {
		return deliverer;
	}

	public void setDeliverer(DelivererProfile deliverer) {
		this.deliverer = deliverer;
	}

	public BigDecimal getPrice() {
		return price;
	}

	public void setPrice(BigDecimal price) {
		this.price = price;
	}

	public WeightCategory getWeightCategory() {
		return weightCategory;
	}

	public void setWeightCategory(WeightCategory weightCategory) {
		this.weightCategory = weightCategory;
	}

	public TransportType getTransportType() {
		return transportType;
	}

	public void setTransportType(TransportType transportType) {
		this.transportType = transportType;
	}

	public Integer getMaxWeight() {
		return maxWeight;
	}

	public void setMaxWeight(Integer maxWeight) {
		this.maxWeight = maxWeight;
	}

}