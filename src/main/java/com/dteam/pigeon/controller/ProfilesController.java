package com.dteam.pigeon.controller;

import com.dteam.pigeon.dto.PageableDTO;
import com.dteam.pigeon.dto.ProfileDTO;
import com.dteam.pigeon.dto.converters.ProfileConverter;
import com.dteam.pigeon.model.DelivererProfile;
import com.dteam.pigeon.model.UserProfile;
import com.dteam.pigeon.model.base.Profile;
import com.dteam.pigeon.service.UserService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Sort;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.PutMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

import javax.validation.constraints.NotNull;
import javax.ws.rs.DefaultValue;
import javax.ws.rs.QueryParam;
import java.util.List;

@RestController
@RequestMapping("profile")
public class ProfilesController {

    @Autowired
    private UserService userService;

    @GetMapping
    public ProfileDTO getProfile(@RequestParam(value = "username") String username) {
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

        Page<? extends Profile> result = userService.getUsers(page, pageSize, sortColumn, sortDirection, delivererProfiles);
        List<Profile> profileList = (List<Profile>) result.getContent();

        List<ProfileDTO> dtos = ProfileConverter.toDTOs(profileList);
        PageableDTO pageable = PageableDTO.builder()
                .page(page)
                .pageSize(pageSize)
                .totalPages(result.getTotalPages())
                .list(dtos)
                .build();

        return pageable;
    }

    @PostMapping(path = "user")
    public ProfileDTO createUserProfile(@RequestBody(required = true) ProfileDTO profileDTO, @QueryParam(value = "kcUserExists") @DefaultValue("false") boolean kcUserExists) {
        UserProfile profile = (UserProfile) ProfileConverter.fromDTO(profileDTO);
        profile = userService.createUserProfile(profile, kcUserExists);
        return ProfileConverter.toDTO(profile);
    }

    @PostMapping(path = "deliverer")
    public ProfileDTO createDelivererProfile(@RequestBody(required = true) ProfileDTO profileDTO, @QueryParam(value = "kcUserExists") @DefaultValue("false") boolean kcUserExists) {
        DelivererProfile profile = (DelivererProfile) ProfileConverter.fromDTO(profileDTO);
        profile = userService.createDelivererProfile(profile, kcUserExists);
        return ProfileConverter.toDTO(profile);
    }

    @PutMapping(path = "user")
    public ProfileDTO updateUserProfile(@RequestBody(required = true) ProfileDTO profileDTO) {
        UserProfile profile = (UserProfile) ProfileConverter.fromDTO(profileDTO);
        profile = userService.updateUserProfile(profile);
        return ProfileConverter.toDTO(profile);
    }

    @PutMapping(path = "deliverer")
    public ProfileDTO updateDelivererProfile(@RequestBody(required = true) ProfileDTO profileDTO) {
        DelivererProfile profile = (DelivererProfile) ProfileConverter.fromDTO(profileDTO);
        profile = userService.updateDelivererProfile(profile);
        return ProfileConverter.toDTO(profile);
    }

    @PostMapping(path = "reset-password")
    public void resetPassword() {
        userService.resetPassword();
    }

}