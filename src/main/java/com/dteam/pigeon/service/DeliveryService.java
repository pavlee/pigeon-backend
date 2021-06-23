package com.dteam.pigeon.service;

import com.dteam.pigeon.controller.exception.InternalServerException;
import com.dteam.pigeon.data.api.DeliveryRepository;
import com.dteam.pigeon.model.DelivererProfile;
import com.dteam.pigeon.model.Delivery;
import com.dteam.pigeon.model.UserProfile;
import com.dteam.pigeon.model.base.Profile;
import com.dteam.pigeon.model.pojo.security.User;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.PageRequest;
import org.springframework.data.domain.Pageable;
import org.springframework.data.domain.Sort;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.web.multipart.MultipartFile;

import java.util.Date;

@Service
@Transactional
public class DeliveryService {

    @Autowired
    private DeliveryRepository deliveryRepository;

    @Autowired
    private UserService userService;

    @Autowired
    private ImageService imageService;

    @Autowired
    private User user;

    public Delivery createDelivery(Delivery delivery, MultipartFile[] files) {
        Profile profile = userService.getUser(user);

        if (profile instanceof UserProfile) {
            delivery.setUser((UserProfile) profile);
        } else {
            delivery.setDeliverer((DelivererProfile) profile);
        }

        delivery.setCreatedDate(new Date());
        delivery.setVisible(false);
        delivery.setDeleted(false);

        delivery = deliveryRepository.save(delivery);

        for (MultipartFile file : files) {
            try {
                imageService.saveDeliveryPhoto(delivery, file, false);
            } catch (Exception e) {
                e.printStackTrace();
                throw new InternalServerException(String.format("Erorr occurred when trying to save file '%s'", file.getOriginalFilename()));
            }
        }

        return delivery;
    }

    public Page<Delivery> listDeliveries(Integer page, Integer pageSize, String sortColumn, Sort.Direction sortDirection) {
        Sort sort = Sort.by(sortDirection, sortColumn);
        Pageable pagination = PageRequest.of(page, pageSize, sort);
        return deliveryRepository.findAllCustom(pagination);
    }

}