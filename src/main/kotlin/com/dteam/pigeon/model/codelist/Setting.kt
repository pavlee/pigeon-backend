package com.dteam.pigeon.model.codelist

import java.io.Serializable
import javax.persistence.Entity
import javax.persistence.Id
import javax.persistence.Table

@Entity
@Table(schema = "main")
class Setting : Serializable {
    @Id
    var code: String? = null
    var dataType: String? = null

    companion object {
        /**
         *
         */
        private const val serialVersionUID = 1L
    }
}