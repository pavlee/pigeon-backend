package com.dteam.pigeon.data.api;

import com.dteam.pigeon.model.TakeRequest;
import org.springframework.data.domain.Sort;
import org.springframework.data.repository.PagingAndSortingRepository;

import java.util.List;
import java.util.Optional;

public interface TakeRequestRepository extends PagingAndSortingRepository<TakeRequest, Long> {

    List<TakeRequest> findByUserId(Long userId, Sort sort);
    List<TakeRequest> findByDelivererId(Long delivererId, Sort sort);
    Optional<TakeRequest> findByUserIdAndDeliveryId(Long userId, Long deliveryId);
    Optional<TakeRequest> findByDelivererIdAndDeliveryId(Long delivererId, Long deliveryId);

}
