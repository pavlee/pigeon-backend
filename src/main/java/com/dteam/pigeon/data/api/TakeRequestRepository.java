package com.dteam.pigeon.data.api;

import com.dteam.pigeon.model.TakeRequest;
import org.springframework.data.domain.Sort;
import org.springframework.data.repository.PagingAndSortingRepository;

import java.util.List;
import java.util.Optional;

public interface TakeRequestRepository extends PagingAndSortingRepository<TakeRequest, Long> {

    List<TakeRequest> findByUser(Long userId, Sort sort);
    List<TakeRequest> findByDeliverer(Long delivererId, Sort sort);
    Optional<TakeRequest> findByUserAndDelivery(Long userId, Long deliveryId);
    Optional<TakeRequest> findByDelivererAndDelivery(Long delivererId, Long deliveryId);

}
