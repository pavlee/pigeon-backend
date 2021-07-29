package com.dteam.pigeon.model;

import com.dteam.pigeon.model.base.Base;
import com.dteam.pigeon.model.enums.DeliveryStatus;
import com.dteam.pigeon.model.enums.WeightCategory;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

import javax.persistence.CascadeType;
import javax.persistence.Entity;
import javax.persistence.EnumType;
import javax.persistence.Enumerated;
import javax.persistence.FetchType;
import javax.persistence.GeneratedValue;
import javax.persistence.GenerationType;
import javax.persistence.Id;
import javax.persistence.JoinColumn;
import javax.persistence.JoinTable;
import javax.persistence.ManyToOne;
import javax.persistence.OneToMany;
import javax.persistence.OneToOne;
import javax.persistence.SequenceGenerator;
import javax.persistence.Table;
import java.math.BigDecimal;
import java.util.ArrayList;
import java.util.Date;
import java.util.List;

@Entity
@Table(schema = "main")
@Data
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class Delivery extends Base {

    /**
     *
     */
    private static final long serialVersionUID = 1L;

    @Id
    @GeneratedValue(generator = "delivery_gen", strategy = GenerationType.SEQUENCE)
    @SequenceGenerator(name = "delivery_gen", sequenceName = "delivery_seq")
    private Long id;

    private boolean visible;
    private boolean deleted;

    private String title;
    private String description;

    @ManyToOne
    private UserProfile user;

    @ManyToOne
    private DelivererProfile deliverer;

    @OneToMany(fetch = FetchType.LAZY, cascade = CascadeType.ALL)
    @JoinTable(name = "delivery_photo", schema = "main",
            joinColumns = @JoinColumn(name = "delivery_id"),
            inverseJoinColumns = @JoinColumn(name = "photo_id"))
    private List<Image> photos = new ArrayList<>();

    @OneToOne
    private Review userReview;

    @OneToOne
    private Review delivererReview;

    @OneToOne(cascade = CascadeType.ALL)
    private GMapsLocation location;

    @OneToOne(cascade = CascadeType.ALL)
    private GMapsLocation targetLocation;

    @Enumerated(EnumType.STRING)
    private WeightCategory weightCategory;

    @Enumerated(EnumType.STRING)
    private DeliveryStatus status;

    private Long views;

    private Date timeStarted;
    private Date timeConfirmed;
    private Date deadline;

    private BigDecimal price;
    private BigDecimal weight;

    public Delivery(Long id) {
        this.id = id;
    }

}