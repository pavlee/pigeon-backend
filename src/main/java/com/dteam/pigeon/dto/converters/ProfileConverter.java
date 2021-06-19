package com.dteam.pigeon.dto.converters;

import com.dteam.pigeon.dto.ProfileDTO;
import com.dteam.pigeon.model.Address;
import com.dteam.pigeon.model.DelivererProfile;
import com.dteam.pigeon.model.Image;
import com.dteam.pigeon.model.UserProfile;
import com.dteam.pigeon.model.base.Profile;
import com.dteam.pigeon.model.enums.ProfileType;

public class ProfileConverter {

    public static ProfileDTO toDTO(Profile profile) {

        if (profile == null)
            return null;

        Long id = null;
        String lastName = null;
        if (profile instanceof DelivererProfile) {
            id = ((DelivererProfile) profile).getId();
        } else if (profile instanceof UserProfile) {
            id = ((UserProfile) profile).getId();
            lastName = ((UserProfile) profile).getLastName();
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
                .build();
        return dto;
    }

    public static Profile fromDTO(ProfileDTO dto) {

        if (dto == null)
            return null;

        Profile profile = null;
        if (dto.getProfileType() == ProfileType.USER) {
            profile = new UserProfile(dto.getId(), dto.getName(), dto.getLastName(), dto.getUsername(), dto.getEmail(),
                    ImageConverter.fromDTO(dto.getPhoto()), AddressConverter.fromDTO(dto.getAddress()), dto.getPhoneNumber(), dto.getRating(),
                    dto.getReviewCount());
        } else if (dto.getProfileType() == ProfileType.DELIVERER) {
            profile = new DelivererProfile(dto.getId(), dto.getJmbg(), dto.getName(), dto.getLastName(), dto.getUsername(), dto.getEmail(),
                    ImageConverter.fromDTO(dto.getPhoto()), AddressConverter.fromDTO(dto.getAddress()), dto.getPhoneNumber(), dto.getRating(),
                    dto.getReviewCount(), dto.isLegalEntity());
        }

        profile.setCreatedDate(dto.getCreatedDate());
        profile.setModifiedDate(dto.getModifiedDate());

        return profile;
    }

}
