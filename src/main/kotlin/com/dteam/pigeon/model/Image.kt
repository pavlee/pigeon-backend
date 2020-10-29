package com.dteam.pigeon.model

import com.dteam.pigeon.model.base.Base
import javax.persistence.*

@Entity
@Table(schema = "main")
class Image : Base() {
    @Id
    @GeneratedValue(generator = "image_gen", strategy = GenerationType.SEQUENCE)
    @SequenceGenerator(name = "image_gen", sequenceName = "image_seq")
    var id: Long? = null
    var path: String? = null
    var thumbnailPath: String? = null
    var main = false

    companion object {
        /**
         *
         */
        private const val serialVersionUID = 1L
    }
}