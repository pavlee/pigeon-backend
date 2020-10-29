package com.dteam.pigeon.model.codelist

import javax.persistence.*

@Entity
@Table(schema = "codelist")
class Municipality {
    @Id
    @GeneratedValue(generator = "municipality_gen", strategy = GenerationType.SEQUENCE)
    @SequenceGenerator(name = "municipality_gen", sequenceName = "municipality_seq")
    var id: Long? = null
    var name: String? = null
    var code: String? = null

}