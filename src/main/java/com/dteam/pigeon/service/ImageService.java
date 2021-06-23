package com.dteam.pigeon.service;

import com.dteam.pigeon.data.api.DelivererProfileRepository;
import com.dteam.pigeon.data.api.DeliveryRepository;
import com.dteam.pigeon.data.api.ImageRepository;
import com.dteam.pigeon.data.api.UserProfileRepository;
import com.dteam.pigeon.model.DelivererProfile;
import com.dteam.pigeon.model.Delivery;
import com.dteam.pigeon.model.Image;
import com.dteam.pigeon.model.UserProfile;
import com.dteam.pigeon.model.base.Profile;
import org.imgscalr.Scalr;
import org.imgscalr.Scalr.Mode;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.web.multipart.MultipartFile;

import javax.imageio.ImageIO;
import java.awt.image.BufferedImage;
import java.io.ByteArrayInputStream;
import java.io.IOException;
import java.io.InputStream;
import java.net.URLConnection;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;
import java.text.SimpleDateFormat;
import java.util.ArrayList;
import java.util.Date;

@Service
@Transactional
public class ImageService {

	@Value("${images.dir}")
	private String IMAGES_DIR;

	@Value("${thumbnails.dir}")
	private String THUMBNAILS_DIR;

	private String CONTEXT_DIR_PROFILES = "profiles";
	private String CONTEXT_DIR_DELIVERY = "deliveries";
	
	private Integer THUMBNAILS_SIZE = 400;

	@Autowired
	private DeliveryRepository deliveries;

	@Autowired
	private UserProfileRepository userRepository;

	@Autowired
	private DelivererProfileRepository delivererRepository;

	@Autowired
	private ImageRepository imageRepository;

	public Image saveProfilePhoto(String username, MultipartFile file) throws IOException {
		Path fullSizeImage = saveImage(file, CONTEXT_DIR_PROFILES);
		Path thumbnailImage = generateThumbnail(fullSizeImage, CONTEXT_DIR_PROFILES);

		com.dteam.pigeon.model.Image photo = new com.dteam.pigeon.model.Image();
		photo.setPath(fullSizeImage.getFileName().toString());
		photo.setThumbnailPath(thumbnailImage.getFileName().toString());

		Profile profile = userRepository.findByUsername(username).stream().findFirst().orElse(null);
		if (profile == null) {
			profile = delivererRepository.findByUsername(username).stream().findFirst().orElse(null);
		}

		Date now = new Date();
		photo.setCreatedDate(now);
		photo.setModifiedDate(now);

		photo = imageRepository.save(photo);

		profile.setPhoto(photo);

		if (profile instanceof UserProfile) {
			userRepository.save((UserProfile) profile);
		} else {
			delivererRepository.save((DelivererProfile) profile);
		}

		return photo;
	}

	public Image saveDeliveryPhoto(Long deliveryId, MultipartFile file, boolean mainPhoto) throws IOException {
		Delivery delivery = deliveries.findById(deliveryId).get();
		return saveDeliveryPhoto(delivery, file, mainPhoto);
	}

	public Image saveDeliveryPhoto(Delivery delivery, MultipartFile file, boolean mainPhoto) throws IOException {
		String contextDir = "deliveries";
		// save full size image
		Path fullSizeImage = saveImage(file, CONTEXT_DIR_DELIVERY);
		
		// save thumbnail
		Path thumbnailImage = generateThumbnail(fullSizeImage, CONTEXT_DIR_DELIVERY);
		com.dteam.pigeon.model.Image newImage = new com.dteam.pigeon.model.Image();
		
		if (mainPhoto) {
			newImage.setMain(true);
			for (com.dteam.pigeon.model.Image image : delivery.getPhotos()) {
				if (image.isMain()) {
					image.setMain(false);
					break;
				}
			}
		}
		
		newImage.setPath(fullSizeImage.getFileName().toString());
		newImage.setThumbnailPath(thumbnailImage.getFileName().toString());
		
		Date now = new Date();
		newImage.setCreatedDate(now);
		newImage.setModifiedDate(now);

		newImage = imageRepository.save(newImage);

		if (delivery.getPhotos() == null)
			delivery.setPhotos(new ArrayList<>());
		delivery.getPhotos().add(newImage);
		delivery = deliveries.save(delivery);
		return newImage;
	}

	private Path saveImage(MultipartFile file, String contextDir) throws IOException {
		byte[] fileBytes = file.getBytes();
		String originalFilename = file.getOriginalFilename();
		String extension;
		if (originalFilename != null && !originalFilename.isBlank()) {
			extension = originalFilename.substring(originalFilename.lastIndexOf('.') + 1);
		} else {
			InputStream is = new ByteArrayInputStream(fileBytes);
			// u slucaju image fajlova trebalo bi da je mimeType == ekstenzija
			String mimeType = URLConnection.guessContentTypeFromStream(is);
			extension = mimeType;
		}

		SimpleDateFormat sdf = new SimpleDateFormat("ddMMyyyy'T'HHmmss");
		String fileName = sdf.format(new Date());
		fileName = fileName + "." + extension;

		Path storageLocation = Paths.get(IMAGES_DIR, contextDir);
		Path fullPath = storageLocation.resolve(fileName);

		// write photo to file system
		Files.write(fullPath, fileBytes);
		return fullPath;
	}

	private Path generateThumbnail(Path path, String contextDir) throws IOException {
		String fileName = path.getFileName().toString();
		String extension = fileName.substring(fileName.lastIndexOf('.') + 1);
		Path thumbnailPath = Paths.get(THUMBNAILS_DIR, contextDir, fileName);
		
		BufferedImage image = ImageIO.read(path.toFile());
		int height = image.getHeight();
		int width = image.getWidth();

		if (THUMBNAILS_SIZE <= Math.min(height, width)) {
			Mode resizeMode = Mode.FIT_TO_HEIGHT;
			
			if (height > width) {
				resizeMode = Mode.FIT_TO_WIDTH;
			} else {
				resizeMode = Mode.FIT_TO_HEIGHT;
			}
			
			BufferedImage scaledImg = Scalr.resize(image, Scalr.Method.ULTRA_QUALITY, resizeMode, THUMBNAILS_SIZE);
			ImageIO.write(scaledImg, extension, thumbnailPath.toFile());
		} else {
			ImageIO.write(image, extension, thumbnailPath.toFile());
		}
		
		return thumbnailPath;
	}
	
}
