package com.dteam.pigeon.model

import com.dteam.pigeon.model.base.Profile
import javax.persistence.*

@Entity
@Table(schema = "main")
class DelivererProfile : Profile() {
    @Id
    @GeneratedValue(generator = "deliverer_profile_gen", strategy = GenerationType.SEQUENCE)
    @SequenceGenerator(name = "deliverer_profile_gen", sequenceName = "deliverer_profile_seq")
    var id: Long? = null

    @Column(length = 13)
    var jmbg: String? = null

    @Column(columnDefinition = "TEXT")
    var description: String? = null

    @OneToOne
    var idDocumentPhoto: Image? = null
    var numberOfVehicles: Int? = null

    @OneToMany(mappedBy = "deliverer", fetch = FetchType.LAZY, cascade = [CascadeType.ALL])
    var tariffs: Set<Tariff>? = null
    var legalEntity = false

    companion object {
        /**
         *
         */
        private const val serialVersionUID = 1L
    }
}