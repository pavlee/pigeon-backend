package com.dteam.pigeon.controller

import com.dteam.pigeon.data.api.ImageRepository
import com.dteam.pigeon.service.ImageService
import org.springframework.beans.factory.annotation.Autowired
import org.springframework.http.HttpStatus
import org.springframework.http.ResponseEntity
import org.springframework.web.bind.annotation.*
import org.springframework.web.multipart.MultipartFile
import java.io.IOException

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
        return try {
            imageService.saveDeliveryPhoto(deliveryId, file, main)
            ResponseEntity.status(HttpStatus.CREATED).build<Any>()
        } catch (e: IOException) {
            ResponseEntity.status(HttpStatus.INTERNAL_SERVER_ERROR).build<Any>()
        }
    }

    @PostMapping("/user/{username}")
    fun uploadProfilePhoto(@PathVariable("username") username: String,
                           @RequestParam("file") file: MultipartFile): ResponseEntity<*> {
        return try {
            imageService.saveProfilePhoto(username, file)
            ResponseEntity.status(HttpStatus.CREATED).build<Any>()
        } catch (e: IOException) {
            e.printStackTrace()
            ResponseEntity.status(HttpStatus.INTERNAL_SERVER_ERROR).build<Any>()
        }
    }

    @DeleteMapping(path = ["/{id}"])
    fun deleteImage(@PathVariable("id") id: Long) {
        images.deleteById(id)
    }
}