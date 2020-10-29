package com.dteam.pigeon.model

import com.dteam.pigeon.model.base.Base
import java.math.BigDecimal
import javax.persistence.*

@Entity
@Table(schema = "main")
class Bid : Base() {

    @Id
    @GeneratedValue(generator = "bid_gen", strategy = GenerationType.SEQUENCE)
    @SequenceGenerator(name = "bid_gen", sequenceName = "bid_seq")
    var id: Long? = null

    @ManyToOne
    var deliverer: DelivererProfile? = null

    @ManyToOne
    var delivery: Delivery? = null
    var price: BigDecimal? = null

    companion object {
        /**
         *
         */
        private const val serialVersionUID = 1L
    }
}