package com.dteam.pigeon.dto;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.util.Date;

@Data
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class ImageDTO {

    private Long id;
    private String path;
    private String thumbnailPath;
    private boolean main;

    private Date createdDate;
    private Date modifiedDate;

}
