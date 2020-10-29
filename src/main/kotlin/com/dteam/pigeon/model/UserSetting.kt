package com.dteam.pigeon.model

import com.dteam.pigeon.model.codelist.Setting
import java.io.Serializable
import javax.persistence.*

@Entity
@Table(schema = "main")
class UserSetting : Serializable {
    @Id
    @GeneratedValue(generator = "settings_gen", strategy = GenerationType.SEQUENCE)
    @SequenceGenerator(name = "settings_gen", sequenceName = "settings_seq")
    var id: Long? = null

    @ManyToOne
    var setting: Setting? = null
    var value: String? = null
    var username: String? = null

    companion object {
        /**
         *
         */
        private const val serialVersionUID = 1L
    }
}