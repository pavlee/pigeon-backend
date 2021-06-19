package com.dteam.pigeon.dto.converters;

import com.dteam.pigeon.dto.ImageDTO;
import com.dteam.pigeon.model.Image;

import java.util.ArrayList;
import java.util.List;
import java.util.stream.Collectors;

public class ImageConverter {

    public static List<ImageDTO> toDTOs(List<Image> images) {
        if (images == null || images.isEmpty())
            return new ArrayList<>();

        return images.stream().map(ImageConverter::toDTO).collect(Collectors.toList());
    }

    public static ImageDTO toDTO(Image image) {

        if (image == null)
            return null;

        ImageDTO dto = ImageDTO.builder()
                .id(image.getId())
                .path(image.getPath())
                .thumbnailPath(image.getThumbnailPath())
                .main(image.isMain())
                .createdDate(image.getCreatedDate())
                .modifiedDate(image.getModifiedDate())
                .build();
        return dto;
    }

    public static Image fromDTO(ImageDTO dto) {

        if (dto == null)
            return null;

        Image image = Image.builder()
                .id(dto.getId())
                .main(dto.isMain())
                .path(dto.getPath())
                .thumbnailPath(dto.getThumbnailPath())
                .build();

        image.setCreatedDate(dto.getCreatedDate());
        image.setModifiedDate(dto.getModifiedDate());
        return image;
    }

}