package com.dteam.pigeon.model.base;

import com.dteam.pigeon.model.Address;
import com.dteam.pigeon.model.Image;
import com.dteam.pigeon.model.UserSetting;
import lombok.Data;
import lombok.NoArgsConstructor;

import javax.persistence.CascadeType;
import javax.persistence.Column;
import javax.persistence.FetchType;
import javax.persistence.ManyToMany;
import javax.persistence.MappedSuperclass;
import javax.persistence.OneToOne;
import javax.persistence.Transient;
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

    protected Double rating;

    protected Integer reviewCount;

    @ManyToMany(fetch = FetchType.LAZY, cascade = CascadeType.ALL)
    protected Set<UserSetting> settings;

    @Transient
    protected transient String password;

    public Profile(String name, String lastName, String username, String email, Image photo, Address address, String phoneNumber) {
        this.name = name;
        this.lastName = lastName;
        this.username = username;
        this.email = email;
        this.photo = photo;
        this.address = address;
        this.phoneNumber = phoneNumber;
    }

    abstract public Long getId();
    abstract public void setId(Long id);

}