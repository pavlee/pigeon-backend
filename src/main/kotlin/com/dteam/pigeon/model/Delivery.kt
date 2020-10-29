package com.dteam.pigeon.model

import com.dteam.pigeon.model.base.Base
import com.dteam.pigeon.model.enums.WeightCategory
import com.fasterxml.jackson.annotation.JsonProperty
import java.math.BigDecimal
import javax.persistence.*

@Entity
@Table(schema = "main")
class Delivery : Base() {
    @Id
    @GeneratedValue(generator = "delivery_gen", strategy = GenerationType.SEQUENCE)
    @SequenceGenerator(name = "delivery_gen", sequenceName = "delivery_seq")
    var id: Long? = null

    @JsonProperty(access = JsonProperty.Access.READ_ONLY)
    var visible = false

    @JsonProperty(access = JsonProperty.Access.READ_ONLY)
    var deleted = false
    var title: String? = null
    var description: String? = null

    @ManyToOne
    @JsonProperty(access = JsonProperty.Access.READ_ONLY)
    var user: UserProfile? = null

    @ManyToOne
    @JsonProperty(access = JsonProperty.Access.READ_ONLY)
    var deliverer: DelivererProfile? = null

    @OneToMany(fetch = FetchType.LAZY, cascade = [CascadeType.ALL])
    @JoinTable(name = "delivery_photo", schema = "main", joinColumns = [JoinColumn(name = "delivery_id")], inverseJoinColumns = [JoinColumn(name = "photo_id")])
    @JsonProperty(access = JsonProperty.Access.READ_ONLY)
    var photos: MutableList<Image> = ArrayList()

    @OneToOne(cascade = [CascadeType.ALL])
    var location: GMapsLocation? = null

    @OneToOne(cascade = [CascadeType.ALL])
    var targetLocation: GMapsLocation? = null

    @Enumerated(EnumType.STRING)
    var weightCategory: WeightCategory? = null
    var views: Long? = null

    // hours should be for current day
    var startHour: Int? = null
    var endHour: Int? = null

    // should be set from tariff or entered manually if custom - both options should exist
    var price: BigDecimal? = null

    // should be set from tariff or entered manually if custom - both options should exist
    var weightFrom: Int? = null
    var weightTo: Int? = null

    companion object {
        /**
         *
         */
        private const val serialVersionUID = 1L
    }
}