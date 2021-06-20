package com.dteam.pigeon.service;

import com.dteam.pigeon.controller.exception.BadInputException;
import com.dteam.pigeon.controller.exception.NotFoundException;
import com.dteam.pigeon.data.api.DeliveryRepository;
import com.dteam.pigeon.data.api.TakeRequestRepository;
import com.dteam.pigeon.enums.SecurityRole;
import com.dteam.pigeon.model.DelivererProfile;
import com.dteam.pigeon.model.Delivery;
import com.dteam.pigeon.model.TakeRequest;
import com.dteam.pigeon.model.UserProfile;
import com.dteam.pigeon.model.pojo.security.User;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.data.domain.Sort;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.ArrayList;
import java.util.Date;
import java.util.HashSet;
import java.util.List;

@Service
@Transactional
public class TakeRequestService {

    @Autowired
    private TakeRequestRepository takeRequestRepository;

    @Autowired
    private DeliveryRepository deliveryRepository;

    @Autowired
    private UserService userService;

    @Autowired
    private User user;

    public List<TakeRequest> findByUser(Long userId) {
        return takeRequestRepository.findByUserId(userId, Sort.by(Sort.Direction.DESC, "createdDate"));
    }

    public List<TakeRequest> findByDeliverer(Long delivererId) {
        return takeRequestRepository.findByDelivererId(delivererId, Sort.by(Sort.Direction.DESC, "createdDate"));
    }

    public List<TakeRequest> findForCurrentUser() {
        List<TakeRequest> requests = new ArrayList<>();
        if (user.getRealmRoles().contains(SecurityRole.USER.getName())) {
            UserProfile profile = userService.getUserProfile(user.getUsername());
            List<TakeRequest> result = findByUser(profile.getId());
            requests.addAll(result);
        }

        if (user.getRealmRoles().contains(SecurityRole.DELIVERER.getName())) {
            DelivererProfile profile = userService.getDelivererProfile(user.getUsername());
            List<TakeRequest> result = findByDeliverer(profile.getId());
            requests.addAll(result);
        }

        return new ArrayList<>(new HashSet<>(requests));
    }

    public TakeRequest createRequest(TakeRequest takeRequest) {
        Delivery delivery = deliveryRepository.findById(takeRequest.getDelivery().getId()).orElse(null);

        if (delivery == null) {
            throw new NotFoundException(String.format("Unable to create take request. Delivery with id %d was not found", takeRequest.getDelivery().getId()));
        }

        UserProfile userProfile = delivery.getUser();
        DelivererProfile delivererProfile = userService.getDelivererProfile(user.getUsername());

        if (!user.getRealmRoles().contains(SecurityRole.DELIVERER.getName())) {
            throw new BadInputException(String.format("Unable to create new take request. User must have Deliverer role in order to create a take request"));
        }

        if (delivery == null) {
            throw new BadInputException(String.format("Unable to create new take request. Delivery with id %d doesn't exist", takeRequest.getDelivery().getId()));
        }

        TakeRequest existingTakeRequest = takeRequestRepository.findByUserIdAndDeliveryId(delivery.getUser().getId(), takeRequest.getDelivery().getId()).orElse(null);
        if (existingTakeRequest != null) {
            throw new BadInputException(String.format("Take request %d already exists for this userId and deliveryId", existingTakeRequest.getId()));
        }

        Date now = new Date();
        takeRequest.setCreatedDate(now);
        takeRequest.setModifiedDate(now);
        takeRequest.setUser(userProfile);
        takeRequest.setDeliverer(delivererProfile);

        return takeRequestRepository.save(takeRequest);
    }

    public void confirmRequest(Long requestId) {

        if (!user.getRealmRoles().contains(SecurityRole.USER.getName())) {
            throw new BadInputException("Unable to perform operation. User doesn't have permission");
        }

        UserProfile userProfile = (UserProfile) userService.getUser(user.getUsername());
        TakeRequest request = takeRequestRepository.findById(requestId).orElse(null);

        if (request == null) {
            throw new BadInputException(String.format("Unable to confirm. Take request with id %d doesn't exist", requestId));
        }

        if (!userProfile.getId().equals(request.getUser().getId())) {
            throw new BadInputException("Unable to perform operation. User doesn't have permission to confirm this take request");
        }

        if (request.isConfirmed()) {
            throw new BadInputException("Take request is already in the status of 'confirmed'");
        }

        request.setConfirmed(true);
        takeRequestRepository.save(request);
    }

}