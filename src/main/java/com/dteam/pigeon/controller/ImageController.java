package com.dteam.pigeon.controller;

import java.io.IOException;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.DeleteMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;
import org.springframework.web.multipart.MultipartFile;

import com.dteam.pigeon.data.api.ImageRepository;
import com.dteam.pigeon.service.ImageService;

@RestController
@RequestMapping("images")
public class ImageController {

	@Autowired
	private ImageService imageService;
	
	@Autowired
	private ImageRepository images;
	
	@PostMapping("/delivery/{deliveryId}")
	public ResponseEntity createImage(@PathVariable("deliveryId") Long deliveryId,
    		@RequestParam("file") MultipartFile file,
    		@RequestParam(defaultValue = "false") Boolean main) {
    	
		try {
			imageService.saveDeliveryPhoto(deliveryId, file, main);
			return ResponseEntity.status(HttpStatus.CREATED).build();
		} catch (IOException e) {
			e.printStackTrace();
			return ResponseEntity.status(HttpStatus.INTERNAL_SERVER_ERROR).build();
		}
	}

	@PostMapping("/user/{username}")
	public ResponseEntity uploadProfilePhoto(@PathVariable("username") String username,
									  @RequestParam("file") MultipartFile file) {

		try {
			imageService.saveProfilePhoto(username, file);
			return ResponseEntity.status(HttpStatus.CREATED).build();
		} catch (IOException e) {
			e.printStackTrace();
			return ResponseEntity.status(HttpStatus.INTERNAL_SERVER_ERROR).build();
		}
	}
	
	@DeleteMapping(path = "/{id}")
	public void deleteImage(@PathVariable("id") Long id) {
		images.deleteById(id);
	}
	
}