package com.dteam.pigeon.service

import com.dteam.pigeon.data.api.DelivererProfileRepository
import com.dteam.pigeon.data.api.DeliveryRepository
import com.dteam.pigeon.data.api.UserProfileRepository
import com.dteam.pigeon.model.DelivererProfile
import com.dteam.pigeon.model.Image
import com.dteam.pigeon.model.UserProfile
import com.dteam.pigeon.model.base.Profile
import org.imgscalr.Scalr
import org.springframework.beans.factory.annotation.Value
import org.springframework.stereotype.Service
import org.springframework.transaction.annotation.Transactional
import org.springframework.web.multipart.MultipartFile
import java.io.ByteArrayInputStream
import java.io.IOException
import java.io.InputStream
import java.net.URLConnection
import java.nio.file.Files
import java.nio.file.Path
import java.nio.file.Paths
import java.text.SimpleDateFormat
import java.util.*
import javax.imageio.ImageIO
import kotlin.jvm.Throws

@Service
@Transactional
open class ImageService(private val deliveries: DeliveryRepository,
                        private val userRepository: UserProfileRepository,
                        private val delivererRepository: DelivererProfileRepository,
                        @Value("\${images.dir}") private val IMAGES_DIR: String,
                        @Value("\${thumbnails.dir}") private val THUMBNAILS_DIR: String) {

    private val CONTEXT_DIR_PROFILES = "profiles"
    private val CONTEXT_DIR_DELIVERY = "deliveries"
    private val THUMBNAILS_SIZE = 400

    @Throws(IOException::class)
    fun saveProfilePhoto(username: String, file: MultipartFile) {
        val fullSizeImage = saveImage(file, CONTEXT_DIR_PROFILES)
        val thumbnailImage = generateThumbnail(fullSizeImage, CONTEXT_DIR_PROFILES)
        val photo = Image()
        photo.path = fullSizeImage.fileName.toString()
        photo.thumbnailPath = thumbnailImage.fileName.toString()
        var profile: Profile = userRepository.findByUsername(username)!!.stream().findFirst().orElse(null)!!
        if (profile == null) {
            profile = delivererRepository.findByUsername(username).stream().findFirst().orElse(null)!!
        }
        val now = Date()
        photo.createdDate = now
        photo.modifiedDate = now
        profile.photo = photo
        if (profile is UserProfile) {
            userRepository.save(profile)
        } else {
            delivererRepository.save(profile as DelivererProfile)
        }
    }

    @Throws(IOException::class)
    fun saveDeliveryPhoto(deliveryId: Long, file: MultipartFile, mainPhoto: Boolean) {
        val contextDir = "deliveries"
        // save full size image
        val fullSizeImage = saveImage(file, CONTEXT_DIR_DELIVERY)

        // save thumbnail
        val thumbnailImage = generateThumbnail(fullSizeImage, CONTEXT_DIR_DELIVERY)
        val delivery = deliveries.findById(deliveryId).get()
        val newImage = Image()
        if (mainPhoto) {
            newImage.main = true
            for (image in delivery.photos) {
                if (image.main) {
                    image.main = false
                    break
                }
            }
        }
        newImage.path = fullSizeImage.fileName.toString()
        newImage.thumbnailPath = thumbnailImage.fileName.toString()
        val now = Date()
        newImage.createdDate = now
        newImage.modifiedDate = now
        delivery.photos.add(newImage)
        deliveries.save(delivery)
    }

    @Throws(IOException::class)
    private fun saveImage(file: MultipartFile, contextDir: String): Path {
        val fileBytes = file.bytes
        val originalFilename = file.originalFilename
        val extension: String
        extension = if (originalFilename != null && !originalFilename.isBlank()) {
            originalFilename.substring(originalFilename.lastIndexOf('.') + 1)
        } else {
            val `is`: InputStream = ByteArrayInputStream(fileBytes)
            // u slucaju image fajlova trebalo bi da je mimeType == ekstenzija
            val mimeType = URLConnection.guessContentTypeFromStream(`is`)
            mimeType
        }
        val sdf = SimpleDateFormat("ddMMyyyy'T'HHmmss")
        var fileName = sdf.format(Date())
        fileName = "$fileName.$extension"
        val storageLocation = Paths.get(IMAGES_DIR, contextDir)
        val fullPath = storageLocation.resolve(fileName)

        // write photo to file system
        Files.write(fullPath, fileBytes)
        return fullPath
    }

    @Throws(IOException::class)
    private fun generateThumbnail(path: Path, contextDir: String): Path {
        val fileName = path.fileName.toString()
        val extension = fileName.substring(fileName.lastIndexOf('.') + 1)
        val thumbnailPath = Paths.get(THUMBNAILS_DIR, contextDir, fileName)
        val image = ImageIO.read(path.toFile())
        val height = image.height
        val width = image.width
        if (THUMBNAILS_SIZE <= Math.min(height, width)) {
            var resizeMode = Scalr.Mode.FIT_TO_HEIGHT
            resizeMode = if (height > width) {
                Scalr.Mode.FIT_TO_WIDTH
            } else {
                Scalr.Mode.FIT_TO_HEIGHT
            }
            val scaledImg = Scalr.resize(image, Scalr.Method.ULTRA_QUALITY, resizeMode, THUMBNAILS_SIZE)
            ImageIO.write(scaledImg, extension, thumbnailPath.toFile())
        } else {
            ImageIO.write(image, extension, thumbnailPath.toFile())
        }
        return thumbnailPath
    }
}