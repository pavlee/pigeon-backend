package com.dteam.pigeon.model

import com.dteam.pigeon.model.base.Base
import javax.persistence.*

@Entity
@Table(schema = "main")
class Review : Base() {
    @Id
    @GeneratedValue(generator = "review_gen", strategy = GenerationType.SEQUENCE)
    @SequenceGenerator(name = "review_gen", sequenceName = "review_seq")
    var id: Long? = null

    @ManyToOne(fetch = FetchType.LAZY)
    var deliverer: DelivererProfile? = null

    @ManyToOne(fetch = FetchType.LAZY)
    var user: UserProfile? = null
    var postedBy: String? = null
    var review: String? = null
    var stars: Int? = null

    companion object {
        /**
         *
         */
        private const val serialVersionUID = 1L
    }
}