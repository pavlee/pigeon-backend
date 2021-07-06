package com.dteam.pigeon.model;

import com.dteam.pigeon.model.base.Base;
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
import java.math.BigDecimal;

@Entity
@Table(schema = "main")
@NoArgsConstructor
@AllArgsConstructor
@Builder
@Data
public class TakeRequest extends Base {

	/**
	 * 
	 */
	private static final long serialVersionUID = 1L;

	@Id
	@GeneratedValue(generator = "take_request_gen", strategy = GenerationType.SEQUENCE)
	@SequenceGenerator(name = "take_request_gen", sequenceName = "take_request_seq")
	private Long id;
	
	@ManyToOne
	private DelivererProfile deliverer;

	@ManyToOne
	private UserProfile user;
	
	@ManyToOne
	private Delivery delivery;

	private BigDecimal price;

	private boolean confirmed;

}