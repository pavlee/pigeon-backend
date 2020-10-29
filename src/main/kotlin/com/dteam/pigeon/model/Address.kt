package com.dteam.pigeon.model

import com.dteam.pigeon.model.base.Base
import com.dteam.pigeon.model.codelist.Place
import javax.persistence.*

@Entity
@Table(schema = "main")
class Address : Base() {
    @Id
    @GeneratedValue(generator = "address_gen", strategy = GenerationType.SEQUENCE)
    @SequenceGenerator(name = "address_gen", sequenceName = "address_seq")
    private val id: Long? = null

    @ManyToOne
    var place: Place? = null
    var address: String? = null

    companion object {
        /**
         *
         */
        private const val serialVersionUID = 1L
    }
}