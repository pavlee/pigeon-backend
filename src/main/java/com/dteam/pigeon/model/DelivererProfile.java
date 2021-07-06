package com.dteam.pigeon.model;

import com.dteam.pigeon.model.base.Profile;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

import javax.persistence.Column;
import javax.persistence.Entity;
import javax.persistence.GeneratedValue;
import javax.persistence.GenerationType;
import javax.persistence.Id;
import javax.persistence.OneToOne;
import javax.persistence.SequenceGenerator;
import javax.persistence.Table;

@Entity
@Table(schema = "main")
@Data
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class DelivererProfile extends Profile {

    /**
     *
     */
    private static final long serialVersionUID = 1L;

    @Id
    @GeneratedValue(generator = "deliverer_profile_gen", strategy = GenerationType.SEQUENCE)
    @SequenceGenerator(name = "deliverer_profile_gen", sequenceName = "deliverer_profile_seq")
    private Long id;

    @Column(length = 13)
    private String jmbg;

    @OneToOne
    private Image idDocumentPhoto;

    private boolean legalEntity;

    public DelivererProfile(Long id) {
        this.id = id;
    }

    public DelivererProfile(Long id, String jmbg, String name, String lastName, String username, String email, Image photo, Address address, String phoneNumber, boolean legalEntity) {
        super(name, lastName, username, email, photo, address, phoneNumber);
        this.jmbg = jmbg;
        this.legalEntity = legalEntity;
        this.id = id;
    }

    public Long getId() {
        return id;
    }

    public void setId(Long id) {
        this.id = id;
    }

}
