package com.dteam.pigeon.data.api;

import org.springframework.data.repository.PagingAndSortingRepository;

import com.dteam.pigeon.model.Bid;

public interface BidRepository extends PagingAndSortingRepository<Bid, Long> {

}
