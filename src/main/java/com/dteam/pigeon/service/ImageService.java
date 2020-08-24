package com.dteam.pigeon.service;

import java.awt.image.BufferedImage;
import java.io.ByteArrayInputStream;
import java.io.IOException;
import java.io.InputStream;
import java.net.URLConnection;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;
import java.text.SimpleDateFormat;
import java.util.Date;

import javax.imageio.ImageIO;

import org.imgscalr.Scalr;
import org.imgscalr.Scalr.Mode;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.web.multipart.MultipartFile;

import com.dteam.pigeon.data.DeliveryRepository;
import com.dteam.pigeon.model.Delivery;

@Service
@Transactional
public class ImageService {

	@Value("${images.dir}")
	private String IMAGES_DIR;

	@Value("${thumbnails.dir}")
	private String THUMBNAILS_DIR;
	
	private Integer THUMBNAILS_SIZE = 400;

	@Autowired
	private DeliveryRepository deliveries;

	public void saveDeliveryPhoto(Long deliveryId, MultipartFile file, boolean mainPhoto) throws IOException {
		// save full size image
		Path fullSizeImage = saveImage(file);
		
		// save thumbnail
		Path thumbnailImage = generateThumbnail(fullSizeImage);
		
		Delivery delivery = deliveries.findById(deliveryId).get();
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
		delivery.getPhotos().add(newImage);
		deliveries.save(delivery);
	}

	private Path saveImage(MultipartFile file) throws IOException {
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

		Path storageLocation = Paths.get(IMAGES_DIR);
		Path fullPath = storageLocation.resolve(fileName);

		// write photo to file system
		Files.write(fullPath, fileBytes);
		return fullPath;
	}

	private Path generateThumbnail(Path path) throws IOException {
		String fileName = path.getFileName().toString();
		String extension = fileName.substring(fileName.lastIndexOf('.') + 1);
		Path thumbnailPath = Paths.get(THUMBNAILS_DIR, fileName);
		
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
