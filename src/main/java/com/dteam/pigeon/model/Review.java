package com.dteam.pigeon.model;

import com.dteam.pigeon.model.base.Base;
import javax.persistence.Entity;
import javax.persistence.FetchType;
import javax.persistence.GeneratedValue;
import javax.persistence.GenerationType;
import javax.persistence.Id;
import javax.persistence.ManyToOne;
import javax.persistence.SequenceGenerator;
import javax.persistence.Table;

@Entity
@Table(schema = "main")
public class Review extends Base {

    /**
     *
     */
    private static final long serialVersionUID = 1L;

    @Id
    @GeneratedValue(generator = "review_gen", strategy = GenerationType.SEQUENCE)
    @SequenceGenerator(name = "review_gen", sequenceName = "review_seq")
    private Long id;

    @ManyToOne(fetch = FetchType.LAZY)
    private DelivererProfile deliverer;

    @ManyToOne(fetch = FetchType.LAZY)
    private UserProfile user;

    private String postedBy;

    private String review;
    private Integer stars;

    public Long getId() {
        return id;
    }

    public void setId(Long id) {
        this.id = id;
    }

    public DelivererProfile getDeliverer() {
        return deliverer;
    }

    public void setDeliverer(DelivererProfile deliverer) {
        this.deliverer = deliverer;
    }

    public UserProfile getUser() {
        return user;
    }

    public void setUser(UserProfile user) {
        this.user = user;
    }

    public String getPostedBy() {
        return postedBy;
    }

    public void setPostedBy(String postedBy) {
        this.postedBy = postedBy;
    }

    public String getReview() {
        return review;
    }

    public void setReview(String review) {
        this.review = review;
    }

    public Integer getStars() {
        return stars;
    }

    public void setStars(Integer stars) {
        this.stars = stars;
    }

}