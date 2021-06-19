package com.dteam.pigeon.controller;

import com.dteam.pigeon.data.api.DelivererProfileRepository;
import com.dteam.pigeon.data.api.UserProfileRepository;
import com.dteam.pigeon.dto.PageableDTO;
import com.dteam.pigeon.dto.ProfileDTO;
import com.dteam.pigeon.dto.converters.ProfileConverter;
import com.dteam.pigeon.model.DelivererProfile;
import com.dteam.pigeon.model.UserProfile;
import com.dteam.pigeon.model.base.Profile;
import com.dteam.pigeon.service.KeycloakAdminClient;
import com.dteam.pigeon.service.UserService;
import org.keycloak.representations.idm.CredentialRepresentation;
import org.keycloak.representations.idm.UserRepresentation;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.PageRequest;
import org.springframework.data.domain.Pageable;
import org.springframework.data.domain.Sort;
import org.springframework.http.HttpStatus;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;
import org.springframework.web.server.ResponseStatusException;

import java.util.Date;
import java.util.List;

@RestController
@RequestMapping("profile")
public class ProfilesController {

    @Autowired
    private DelivererProfileRepository deliverers;

    @Autowired
    private UserProfileRepository users;

    @Autowired
    private KeycloakAdminClient keycloak;

    @Autowired
    private UserService userService;

    @GetMapping
    public ProfileDTO getProfile(
            @RequestParam(value = "username") String username) {
        Profile profile = userService.getUser(username);
        ProfileDTO dto = ProfileConverter.toDTO(profile);
        return dto;
    }

    @GetMapping("/list")
    public PageableDTO getProfiles(@RequestParam(value = "page", defaultValue = "0") Integer page,
                                   @RequestParam(value = "pageSize", defaultValue = "12") Integer pageSize,
                                   @RequestParam(value = "sortColumn", defaultValue = "rating") String sortColumn,
                                   @RequestParam(value = "sortDirection", defaultValue = "DESC") Sort.Direction sortDirection,
                                   @RequestParam(value = "deliverers", defaultValue = "true") boolean delivererProfiles) {

        Sort sort = Sort.by(sortDirection, sortColumn);
        Pageable pagination = PageRequest.of(page, pageSize, sort);
        Page<?> result = null;

        if (delivererProfiles)
            result = deliverers.findAll(pagination);
        else
            result = users.findAll(pagination);

        Integer totalPages = result.getTotalPages();
        List<Profile> profileList = (List<Profile>) result.getContent();
        List<ProfileDTO> dtos = ProfileConverter.toDTOs(profileList);

        PageableDTO pageable = PageableDTO.builder()
                .page(page)
                .pageSize(pageSize)
                .totalPages(totalPages)
                .list(dtos)
                .build();

        return pageable;
    }

    /*
     * Method is currently working by having two transactions on both keycloak and local database, which can be a problem in case of
     * failiure of database transaction. Moglo bi se pogledati kasnije da se ovo unaprijedi
     */
    @PostMapping(path = "user")
    public ProfileDTO createUserProfile(@RequestBody(required = true) ProfileDTO profileDTO) {

        UserProfile profile = (UserProfile) ProfileConverter.fromDTO(profileDTO);
        UserRepresentation keycloakUser = keycloak.mapAppUserToKeycloakRepresentation(profile);

        // if id is not null then user already exists in keycloak. In this case throw return failed response
        if (keycloakUser.getId() != null) {
            throw new ResponseStatusException(HttpStatus.CONFLICT, "User with the same email already exists", null);
        }

        // if id is null then the user is non existing in keycloak and credentials should be added
        // add credentials to the new user
        CredentialRepresentation credential = new CredentialRepresentation();
        // user field Password is transient, and should be available only when updating password or creating a new user
        credential.setValue(profileDTO.getPassword());
        credential.setType("password");

        try {
            keycloak.addUserWithCredentials(keycloakUser, credential);

            Date now = new Date();
            profile.setCreatedDate(now);
            profile.setModifiedDate(now);
            return ProfileConverter.toDTO(users.save(profile));
        } catch (Exception e) {
            e.printStackTrace();
            throw new ResponseStatusException(HttpStatus.INTERNAL_SERVER_ERROR, "Something went wrong", null);
        }
    }

    @PostMapping(path = "deliverer")
    public ProfileDTO createDelivererProfile(@RequestBody(required = true) ProfileDTO profileDTO) {

        DelivererProfile profile = (DelivererProfile) ProfileConverter.fromDTO(profileDTO);
        UserRepresentation keycloakUser = keycloak.mapAppUserToKeycloakRepresentation(profile);

        if (keycloakUser.getId() != null) {
            throw new ResponseStatusException(HttpStatus.CONFLICT, "User with the same username already exists", null);
        }

        CredentialRepresentation credential = new CredentialRepresentation();
        credential.setValue(profileDTO.getPassword());

        try {
            keycloak.addUserWithCredentials(keycloakUser, credential);

            Date now = new Date();
            profile.setCreatedDate(now);
            profile.setModifiedDate(now);
            return ProfileConverter.toDTO(deliverers.save(profile));
        } catch (Exception e) {
            e.printStackTrace();
            throw new ResponseStatusException(HttpStatus.INTERNAL_SERVER_ERROR, "Something went wrong", null);
        }
    }

}
