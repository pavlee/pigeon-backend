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
import org.springframework.data.domain.PageImpl;
import org.springframework.data.domain.PageRequest;
import org.springframework.data.domain.Pageable;
import org.springframework.data.domain.Sort;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.web.multipart.MultipartFile;

import javax.persistence.EntityManager;
import javax.persistence.PersistenceContext;
import javax.persistence.TypedQuery;
import java.math.BigDecimal;
import java.time.LocalDate;
import java.time.ZoneId;
import java.util.Date;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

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

    @PersistenceContext
    private EntityManager em;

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

        if (files != null && files.length > 0) {
            for (MultipartFile file : files) {
                if (file == null) continue;
                try {
                    imageService.saveDeliveryPhoto(delivery, file, false);
                } catch (Exception e) {
                    e.printStackTrace();
                    throw new InternalServerException(String.format("Erorr occurred when trying to save file '%s'", file.getOriginalFilename()));
                }
            }
        }

        return delivery;
    }

    public Page<Delivery> listDeliveries(LocalDate dateFrom, BigDecimal priceFrom, BigDecimal priceTo, BigDecimal weightFrom, BigDecimal weightTo,
                                         List<String> municipalities, Integer page, Integer pageSize, String sortColumn, Sort.Direction sortDirection) {
        Sort sort = Sort.by(sortDirection, sortColumn);
        Pageable pagination = PageRequest.of(page, pageSize, sort);

        Map<String, Object> params = new HashMap<>();

        // QUERY
        String queryString = listDeliveriesQuery(false, dateFrom, priceFrom, priceTo, weightFrom, weightTo, municipalities, sortColumn, sortDirection, params);
        TypedQuery<Delivery> query = em.createQuery(queryString, Delivery.class);

        for (String paramKey : params.keySet()) {
            Object param = params.get(paramKey);
            query.setParameter(paramKey, param);
        }

        query.setFirstResult(page * pageSize);
        query.setMaxResults(pageSize);

        // COUNT QUERY
        params = new HashMap<>();
        String countQueryString = listDeliveriesQuery(true, dateFrom, priceFrom, priceTo, weightFrom, weightTo, municipalities, sortColumn, sortDirection, params);
        TypedQuery<Long> countQuery = em.createQuery(countQueryString, Long.class);

        for (String paramKey : params.keySet()) {
            Object param = params.get(paramKey);
            countQuery.setParameter(paramKey, param);
        }

        List<Delivery> deliveryList = query.getResultList();
        Long totalCount = countQuery.getSingleResult();

        Page<Delivery> result = new PageImpl<>(deliveryList, pagination, totalCount);
        return result;
    }

    public String listDeliveriesQuery(boolean countQuery, LocalDate dateFrom, BigDecimal priceFrom, BigDecimal priceTo, BigDecimal weightFrom, BigDecimal weightTo,
                                      List<String> municipalities, String sortColumn, Sort.Direction sortDirection, Map<String, Object> params) {

        String select;
        if (!countQuery) {
            select = "DISTINCT d";
        } else {
            select = "COUNT(d)";
        }

        StringBuilder sb = new StringBuilder("SELECT " + select + " FROM Delivery d");

//        if (!countQuery) {
//            sb.append(" LEFT JOIN FETCH d.photos");
//        }

        sb.append(" WHERE d.deleted = false");

        if (dateFrom != null) {
            sb.append(" AND d.createdDate > :dateFrom");
            Date utilDate = java.util.Date.from(dateFrom.atStartOfDay()
                    .atZone(ZoneId.systemDefault())
                    .toInstant());
            params.put("dateFrom", utilDate);
        }

        if (priceFrom != null && priceTo != null) {
            sb.append(" AND d.price BETWEEN :priceFrom AND :priceTo");
            params.put("priceFrom", priceFrom);
            params.put("priceTo", priceTo);
        }

        if (weightFrom != null && weightTo != null) {
            sb.append(" AND d.weight BETWEEN :weightFrom AND :weightTo");
            params.put("weightFrom", weightFrom);
            params.put("weightTo", weightTo);
        }

        if (municipalities != null && !municipalities.isEmpty()) {
            sb.append(" AND d.location.municipality.code IN (:municipalities)");
            params.put("municipalities", municipalities);
        }

        if (!countQuery && sortColumn != null && !sortColumn.trim().isEmpty()) {
            sb.append(" ORDER BY d." + sortColumn.trim());
            if (sortDirection != null)
                if (sortDirection.isAscending()) {
                    sb.append(" ASC");
                } else {
                    sb.append(" DESC");
                }
        }

        return sb.toString();
    }

}