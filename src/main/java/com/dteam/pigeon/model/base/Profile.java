package com.dteam.pigeon.model.base;

import com.dteam.pigeon.model.Address;
import com.dteam.pigeon.model.Image;
import com.dteam.pigeon.model.UserSetting;
import com.dteam.pigeon.model.enums.ProfileType;
import lombok.Data;
import lombok.NoArgsConstructor;

import javax.persistence.CascadeType;
import javax.persistence.Column;
import javax.persistence.EnumType;
import javax.persistence.Enumerated;
import javax.persistence.FetchType;
import javax.persistence.ManyToMany;
import javax.persistence.MappedSuperclass;
import javax.persistence.OneToOne;
import java.util.Set;

@MappedSuperclass
@NoArgsConstructor
@Data
public abstract class Profile extends Base {

    /**
     *
     */
    private static final long serialVersionUID = 1L;

    @Column(length = 30)
    protected String name;

    @Column(length = 30)
    private String lastName;

    protected String username;

    protected String email;

    @OneToOne(cascade = CascadeType.ALL)
    protected Image photo;

    @OneToOne(cascade = CascadeType.ALL)
    protected Address address;

    protected String phoneNumber;

    // ovo se apdejtuje kroz posebni endpoint
    protected Double rating;

    protected Integer reviewCount;

    @ManyToMany(fetch = FetchType.LAZY, cascade = CascadeType.ALL)
    protected Set<UserSetting> settings;

    public Profile(String name, String lastName, String username, String email, Image photo, Address address, String phoneNumber, Double rating, Integer reviewCount) {
        this.name = name;
        this.lastName = lastName;
        this.username = username;
        this.email = email;
        this.photo = photo;
        this.address = address;
        this.phoneNumber = phoneNumber;
        this.rating = rating;
        this.reviewCount = reviewCount;
    }
}