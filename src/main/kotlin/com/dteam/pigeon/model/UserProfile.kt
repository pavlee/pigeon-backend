package com.dteam.pigeon.model

import com.dteam.pigeon.model.base.Profile
import javax.persistence.*

@Entity
@Table(schema = "main")
class UserProfile : Profile() {
    @Id
    @GeneratedValue(generator = "user_profile_gen", strategy = GenerationType.SEQUENCE)
    @SequenceGenerator(name = "user_profile_gen", sequenceName = "user_profile_seq")
    var id: Long? = null

    @Column(length = 30)
    var lastName: String? = null

    companion object {
        /**
         *
         */
        private const val serialVersionUID = 1L
    }
}