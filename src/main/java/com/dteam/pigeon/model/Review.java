package com.dteam.pigeon.model;

import com.dteam.pigeon.model.base.Base;
import com.dteam.pigeon.model.enums.ReviewType;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

import javax.persistence.Entity;
import javax.persistence.EnumType;
import javax.persistence.Enumerated;
import javax.persistence.GeneratedValue;
import javax.persistence.GenerationType;
import javax.persistence.Id;
import javax.persistence.NamedQueries;
import javax.persistence.NamedQuery;
import javax.persistence.SequenceGenerator;
import javax.persistence.Table;

@Entity
@NamedQueries({
    @NamedQuery(name = Review.FIND_ALL_FOR_USER, query = "SELECT r FROM Review r WHERE r.userId = :userId AND r.reviewType = 'USER'"),
    @NamedQuery(name = Review.FIND_ALL_FOR_DELIVERER, query = "SELECT r FROM Review r WHERE r.userId = :userId AND r.reviewType = 'DELIVERER'"),
    @NamedQuery(name = Review.FIND_ALL_BY_DELIVERY_AND_POSTER, query = "SELECT r FROM Review r WHERE r.deliveryId = :deliveryId AND r.posterId = :posterId AND r.reviewType = :reviewType")
})
@Table(schema = "main")
@Data
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class Review extends Base {

    /**
     *
     */
    private static final long serialVersionUID = 1L;

    public static final String FIND_ALL_FOR_USER = "Review.findAllForUser";
    public static final String FIND_ALL_FOR_DELIVERER = "Review.findAllForDeliverer";
    public static final String FIND_ALL_BY_DELIVERY_AND_POSTER = "Review.findAllByDeliveryAndPoster";

    @Id
    @GeneratedValue(generator = "review_gen", strategy = GenerationType.SEQUENCE)
    @SequenceGenerator(name = "review_gen", sequenceName = "review_seq")
    private Long id;

    private Long deliveryId;
    private Long userId;
    private Long posterId;
    private String postedBy;
    private String review;
    private Integer stars;

    @Enumerated(EnumType.STRING)
    private ReviewType reviewType;

}