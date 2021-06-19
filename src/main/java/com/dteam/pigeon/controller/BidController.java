package com.dteam.pigeon.controller;

import com.dteam.pigeon.data.api.BidRepository;
import com.dteam.pigeon.data.api.DeliveryRepository;
import com.dteam.pigeon.model.Bid;
import com.dteam.pigeon.model.Delivery;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.HttpStatus;
import org.springframework.web.bind.annotation.DeleteMapping;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;
import org.springframework.web.server.ResponseStatusException;

import java.util.Date;

@RestController
@RequestMapping("bids")
public class BidController {

    @Autowired
    private BidRepository bids;

    @Autowired
    private DeliveryRepository deliveries;

    @PostMapping(path = "/{deliveryId}")
    public void createBid(@RequestBody(required = true) Bid bid,
                          @PathVariable("deliveryId") Long deliveryId) {
        Delivery delivery = deliveries.findById(deliveryId).orElse(null);

        if (delivery == null) {
            throw new ResponseStatusException(HttpStatus.BAD_REQUEST, "Invalid delivery ID", null);
        }

        bid.setDelivery(delivery);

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