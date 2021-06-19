package com.dteam.pigeon.model;

import java.math.BigDecimal;

import javax.persistence.Entity;
import javax.persistence.GeneratedValue;
import javax.persistence.GenerationType;
import javax.persistence.Id;
import javax.persistence.ManyToOne;
import javax.persistence.SequenceGenerator;
import javax.persistence.Table;

import com.dteam.pigeon.model.base.Base;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

@Entity
@Table(schema = "main")
@NoArgsConstructor
@AllArgsConstructor
@Builder
@Data
public class Bid extends Base {

	/**
	 * 
	 */
	private static final long serialVersionUID = 1L;

	@Id
	@GeneratedValue(generator = "bid_gen", strategy = GenerationType.SEQUENCE)
	@SequenceGenerator(name = "bid_gen", sequenceName = "bid_seq")
	private Long id;
	
	@ManyToOne
	private DelivererProfile deliverer;
	
	@ManyToOne
	private Delivery delivery;
	
	private BigDecimal price;

	public Bid(Long id) {
		this.id = id;
	}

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

	public Delivery getDelivery() {
		return delivery;
	}

	public void setDelivery(Delivery delivery) {
		this.delivery = delivery;
	}
	
}