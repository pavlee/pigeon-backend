package com.dteam.pigeon.model.codelist

import javax.persistence.*

@Entity
@Table(schema = "codelist")
class Place {
    @Id
    @GeneratedValue(generator = "place_gen", strategy = GenerationType.SEQUENCE)
    @SequenceGenerator(name = "place_gen", sequenceName = "place_seq")
    var id: Long? = null

    @ManyToOne
    var municipality: Municipality? = null
    var name: String? = null
    var code: String? = null

}