package com.dteam.pigeon.controller;

import java.util.Date;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.DeleteMapping;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import com.dteam.pigeon.data.BidRepository;
import com.dteam.pigeon.model.Bid;

@RestController
@RequestMapping("bids")
public class BidController {

	@Autowired
	private BidRepository bids;
	
	@PostMapping
	public void createBid(@RequestBody(required = true) Bid bid) {
		Date now = new Date();
		bid.setCreatedDate(now);
		bid.setModifiedDate(now);
		bids.save(bid);
	}
	
	@GetMapping(path = "/{id}")
	public Bid fetchBid(@PathVariable("id") Long id) {
		return bids.findById(id).orElseThrow();
	}
	
	@DeleteMapping(path = "/{id}")
	public void deleteBid(@PathVariable("id") Long id) {
		bids.deleteById(id);
	}
	
}