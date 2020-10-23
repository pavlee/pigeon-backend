package com.dteam.pigeon.model;

import com.dteam.pigeon.model.base.Profile;
import java.util.Set;
import javax.persistence.CascadeType;
import javax.persistence.Column;
import javax.persistence.Entity;
import javax.persistence.FetchType;
import javax.persistence.GeneratedValue;
import javax.persistence.GenerationType;
import javax.persistence.Id;
import javax.persistence.OneToMany;
import javax.persistence.OneToOne;
import javax.persistence.SequenceGenerator;
import javax.persistence.Table;

@Entity
@Table(schema = "main")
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

    @Column(columnDefinition = "TEXT")
    private String description;

    @OneToOne
    private Image idDocumentPhoto;

    private Integer numberOfVehicles;

    @OneToMany(mappedBy = "deliverer", fetch = FetchType.LAZY)
    private Set<Review> reviews;

    @OneToMany(mappedBy = "deliverer", fetch = FetchType.LAZY, cascade = CascadeType.ALL)
    private Set<Tariff> tariffs;

    private boolean legalEntity;

    public Long getId() {
        return id;
    }

    public void setId(Long id) {
        this.id = id;
    }

    public String getJmbg() {
        return jmbg;
    }

    public void setJmbg(String jmbg) {
        this.jmbg = jmbg;
    }

    public Image getIdDocumentPhoto() {
        return idDocumentPhoto;
    }

    public void setIdDocumentPhoto(Image idDocumentPhoto) {
        this.idDocumentPhoto = idDocumentPhoto;
    }

    public Integer getNumberOfVehicles() {
        return numberOfVehicles;
    }

    public void setNumberOfVehicles(Integer numberOfVehicles) {
        this.numberOfVehicles = numberOfVehicles;
    }

    public String getDescription() {
        return description;
    }

    public void setDescription(String description) {
        this.description = description;
    }

    public Set<Review> getReviews() {
        return reviews;
    }

    public void setReviews(Set<Review> reviews) {
        this.reviews = reviews;
    }

    public Set<Tariff> getTariffs() {
        return tariffs;
    }

    public void setTariffs(Set<Tariff> tariffs) {
        this.tariffs = tariffs;
    }

    public boolean isLegalEntity() {
        return legalEntity;
    }

    public void setLegalEntity(boolean legalEntity) {
        this.legalEntity = legalEntity;
    }
}
