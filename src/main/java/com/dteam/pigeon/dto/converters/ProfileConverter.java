package com.dteam.pigeon.dto.converters;

import com.dteam.pigeon.dto.ProfileDTO;
import com.dteam.pigeon.model.DelivererProfile;
import com.dteam.pigeon.model.UserProfile;
import com.dteam.pigeon.model.base.Profile;
import com.dteam.pigeon.model.enums.ProfileType;

import java.util.ArrayList;
import java.util.List;
import java.util.stream.Collectors;

public class ProfileConverter {

    public static List<ProfileDTO> toDTOs(List<Profile> profiles) {
        if (profiles == null || profiles.isEmpty())
            return new ArrayList<>();

        return profiles.stream().map(ProfileConverter::toDTO).collect(Collectors.toList());
    }

    public static ProfileDTO toDTO(Profile profile) {

        if (profile == null)
            return null;

        Long id = null;
        String lastName = null;
        ProfileType profileType = null;
        if (profile instanceof DelivererProfile) {
            id = ((DelivererProfile) profile).getId();
            profileType = ProfileType.DELIVERER;
        } else if (profile instanceof UserProfile) {
            id = ((UserProfile) profile).getId();
            lastName = ((UserProfile) profile).getLastName();
            profileType = ProfileType.USER;
        }

        ProfileDTO dto = ProfileDTO.builder()
                .id(id)
                .address(AddressConverter.toDTO(profile.getAddress()))
                .createdDate(profile.getCreatedDate())
                .modifiedDate(profile.getModifiedDate())
                .email(profile.getEmail())
                .name(profile.getName())
                .lastName(lastName)
                .phoneNumber(profile.getPhoneNumber())
                .username(profile.getUsername())
                .photo(ImageConverter.toDTO(profile.getPhoto()))
                .reviewCount(profile.getReviewCount())
                .rating(profile.getRating())
                .profileType(profileType)
                .build();
        return dto;
    }

    public static Profile fromDTO(ProfileDTO dto) {

        if (dto == null)
            return null;

        Profile profile = null;
        if (dto.getProfileType() == ProfileType.USER) {
            profile = new UserProfile(dto.getId(), dto.getName(), dto.getLastName(), dto.getUsername(), dto.getEmail(),
                    ImageConverter.fromDTO(dto.getPhoto()), AddressConverter.fromDTO(dto.getAddress()), dto.getPhoneNumber());
            profile.setPassword(dto.getPassword());
        } else if (dto.getProfileType() == ProfileType.DELIVERER) {
            profile = new DelivererProfile(dto.getId(), dto.getJmbg(), dto.getName(), dto.getLastName(), dto.getUsername(), dto.getEmail(),
                    ImageConverter.fromDTO(dto.getPhoto()), AddressConverter.fromDTO(dto.getAddress()), dto.getPhoneNumber(), dto.isLegalEntity());
            profile.setPassword(dto.getPassword());
        }

        return profile;
    }

}
