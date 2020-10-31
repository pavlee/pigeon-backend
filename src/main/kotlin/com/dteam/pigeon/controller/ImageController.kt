package com.dteam.pigeon.controller

import com.dteam.pigeon.data.api.ImageRepository
import com.dteam.pigeon.service.ImageService
import org.springframework.beans.factory.annotation.Autowired
import org.springframework.http.HttpStatus
import org.springframework.http.ResponseEntity
import org.springframework.web.bind.annotation.*
import org.springframework.web.multipart.MultipartFile

@RestController
@RequestMapping("images")
class ImageController {
    @Autowired
    private lateinit var imageService: ImageService

    @Autowired
    private lateinit var images: ImageRepository

    @PostMapping("/delivery/{deliveryId}")
    fun createImage(@PathVariable("deliveryId") deliveryId: Long,
                    @RequestParam("file") file: MultipartFile,
                    @RequestParam(defaultValue = "false") main: Boolean): ResponseEntity<*> {
        imageService.saveDeliveryPhoto(deliveryId, file, main)
        return ResponseEntity.status(HttpStatus.CREATED).build<Any>()
    }

    @PostMapping("/user/{username}")
    fun uploadProfilePhoto(@PathVariable("username") username: String, @RequestParam("file") file: MultipartFile): ResponseEntity<*> {
        imageService.saveProfilePhoto(username, file)
        return ResponseEntity.status(HttpStatus.CREATED).build<Any>()
    }

    @DeleteMapping(path = ["/{id}"])
    fun deleteImage(@PathVariable("id") id: Long) {
        images.deleteById(id)
    }
}