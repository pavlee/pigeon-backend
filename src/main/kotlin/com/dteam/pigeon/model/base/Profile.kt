package com.dteam.pigeon.model.base

import com.dteam.pigeon.model.Address
import com.dteam.pigeon.model.Image
import com.dteam.pigeon.model.UserSetting
import com.fasterxml.jackson.annotation.JsonIgnore
import com.fasterxml.jackson.annotation.JsonProperty
import javax.persistence.*

@MappedSuperclass
abstract class Profile : Base() {
    @Column(length = 30)
    var name: String? = null
    var username: String? = null
    var email: String? = null

    @OneToOne(cascade = [CascadeType.ALL])
    var photo: Image? = null

    @OneToOne(cascade = [CascadeType.ALL])
    var address: Address? = null
    var phoneNumber: String? = null

    // ovo se apdejtuje kroz posebni endpoint
    @JsonProperty(access = JsonProperty.Access.READ_ONLY)
    var rating: Double? = null

    @JsonProperty(access = JsonProperty.Access.READ_ONLY)
    var reviewCount: Int? = null

    @get:JsonIgnore
    @ManyToMany(fetch = FetchType.LAZY, cascade = [CascadeType.ALL])
    var settings: MutableSet<UserSetting> = HashSet()

    @get:JsonIgnore
    @Transient
    var password: String? = null

    companion object {
        /**
         *
         */
        private const val serialVersionUID = 1L
    }
}