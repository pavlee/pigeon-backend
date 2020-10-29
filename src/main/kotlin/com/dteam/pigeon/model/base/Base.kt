package com.dteam.pigeon.model.base

import java.io.Serializable
import java.util.*
import javax.persistence.MappedSuperclass
import javax.persistence.Temporal
import javax.persistence.TemporalType

@MappedSuperclass
abstract class Base : Serializable {
    @Temporal(TemporalType.TIMESTAMP)
    var createdDate: Date? = null

    @Temporal(TemporalType.TIMESTAMP)
    var modifiedDate: Date? = null

    companion object {
        /**
         *
         */
        private const val serialVersionUID = 1L
    }
}