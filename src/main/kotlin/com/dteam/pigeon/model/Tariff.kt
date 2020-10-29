package com.dteam.pigeon.model

import com.dteam.pigeon.model.base.Base
import com.dteam.pigeon.model.enums.TransportType
import com.dteam.pigeon.model.enums.WeightCategory
import java.math.BigDecimal
import javax.persistence.*

@Entity
@Table(schema = "main")
class Tariff : Base() {
    @Id
    @GeneratedValue(generator = "tariff_gen", strategy = GenerationType.SEQUENCE)
    @SequenceGenerator(name = "tariff_gen", sequenceName = "tariff_seq")
    var id: Long? = null

    @ManyToOne
    var deliverer: DelivererProfile? = null

    @Enumerated(EnumType.STRING)
    var weightCategory: WeightCategory? = null

    @Enumerated(EnumType.STRING)
    var transportType: TransportType? = null

    // tezina u kilogramima
    var maxWeight: Int? = null
    var price: BigDecimal? = null

    companion object {
        /**
         *
         */
        private const val serialVersionUID = 1L
    }
}