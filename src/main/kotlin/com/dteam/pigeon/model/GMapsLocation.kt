package com.dteam.pigeon.model

import java.io.Serializable
import java.math.BigDecimal
import javax.persistence.*

@Entity
@Table(schema = "main")
class GMapsLocation : Serializable {
    @Id
    @GeneratedValue(generator = "gmaps_location_gen", strategy = GenerationType.SEQUENCE)
    @SequenceGenerator(name = "gmaps_location_gen", sequenceName = "gmaps_location_seq")
    var id: Long? = null
    var place: String? = null
    var latitude: BigDecimal? = null
    var longitude: BigDecimal? = null

    companion object {
        /**
         *
         */
        private const val serialVersionUID = 1L
    }
}