package com.dteam.pigeon.controller;

import com.dteam.pigeon.data.DelivererProfileRepository;
import com.dteam.pigeon.data.UserProfileRepository;
import com.dteam.pigeon.model.DelivererProfile;
import com.dteam.pigeon.model.UserProfile;
import com.dteam.pigeon.model.base.Profile;
import com.dteam.pigeon.service.KeycloakAdminClient;
import java.util.Date;
import org.keycloak.representations.idm.CredentialRepresentation;
import org.keycloak.representations.idm.UserRepresentation;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.HttpStatus;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;
import org.springframework.web.server.ResponseStatusException;

@RestController
@RequestMapping("profile")
public class ProfilesController {

    @Autowired
    private DelivererProfileRepository deliverers;

    @Autowired
    private UserProfileRepository users;

    @Autowired
    private KeycloakAdminClient keycloak;

    @GetMapping
    public Profile getDelivererProfile(
            @RequestParam(value = "username") String username,
            @RequestParam(value = "type") String type) {
        if ("deliverer".equalsIgnoreCase(type)) {
            return deliverers.findByUsername(username).stream().findFirst().orElse(null);
        } else if ("user".equalsIgnoreCase(type)) {
            return users.findByUsername(username).stream().findFirst().orElse(null);
        } else {
            // FIXME poruka se ne prikazuje u odgovoru
            throw new ResponseStatusException(HttpStatus.BAD_REQUEST, "Invalid profile type. Possible types: [deliverer, user]", null);
        }
    }

    /*
     * Method is currently working by having two transactions on both keycloak and local database, which can be a problem in case of
     * failiure of database transaction. Moglo bi se pogledati kasnije da se ovo unaprijedi
     */
    @PostMapping(path = "user")
    public void createUserProfile(@RequestBody(required = true) UserProfile profile) {
        UserRepresentation keycloakUser = keycloak.mapAppUserToKeycloakRepresentation(profile);

        // if id is not null then user already exists in keycloak. In this case throw return failed response
        if (keycloakUser.getId() != null) {
            throw new ResponseStatusException(HttpStatus.CONFLICT, "User with the same email already exists", null);
        }

        // if id is null then the user is non existing in keycloak and credentials should be added
        // add credentials to the new user
        CredentialRepresentation credential = new CredentialRepresentation();
        // user field Password is transient, and should be available only when updating password or creating a new user
        credential.setValue(profile.getPassword());

        try {
            keycloak.addUserWithCredentials(keycloakUser, credential);

            Date now = new Date();
            profile.setCreatedDate(now);
            profile.setModifiedDate(now);
            users.save(profile);
        } catch (Exception e) {
            e.printStackTrace();
            throw new ResponseStatusException(HttpStatus.INTERNAL_SERVER_ERROR, "Something went wrong", null);
        }
    }

    @PostMapping(path = "deliverer")
    public void createDelivererProfile(@RequestBody(required = true) DelivererProfile profile) {
        UserRepresentation keycloakUser = keycloak.mapAppUserToKeycloakRepresentation(profile);

        if (keycloakUser.getId() != null) {
            throw new ResponseStatusException(HttpStatus.CONFLICT, "User with the same username already exists", null);
        }

        CredentialRepresentation credential = new CredentialRepresentation();
        credential.setValue(profile.getPassword());

        try {
            keycloak.addUserWithCredentials(keycloakUser, credential);

            Date now = new Date();
            profile.setCreatedDate(now);
            profile.setModifiedDate(now);
            deliverers.save(profile);
        } catch (Exception e) {
            e.printStackTrace();
            throw new ResponseStatusException(HttpStatus.INTERNAL_SERVER_ERROR, "Something went wrong", null);
        }
    }

}
