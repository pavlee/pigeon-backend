package com.dteam.pigeon.model.codelist

import javax.persistence.*

@Entity
@Table(schema = "codelist")
class DeliveryProperty {
    @Id
    @GeneratedValue(generator = "delivery_property_gen", strategy = GenerationType.SEQUENCE)
    @SequenceGenerator(name = "delivery_property_gen", sequenceName = "delivery_property_seq")
    var id: Long? = null
    var name: String? = null

}