package com.dteam.pigeon.service

import com.dteam.pigeon.model.pojo.notifications.PushNotificationRequest
import org.slf4j.LoggerFactory
import org.springframework.beans.factory.annotation.Value
import org.springframework.scheduling.annotation.Scheduled
import org.springframework.stereotype.Service
import java.time.LocalDateTime
import java.util.*
import java.util.concurrent.ExecutionException

@Service
class PushNotificationService(private val fcmService: FCMService) {
    @Value("#{\${app.notifications.defaults}}")
    private val defaults: Map<String, String>? = null
    private val logger = LoggerFactory.getLogger(PushNotificationService::class.java)

    @Scheduled(initialDelay = 60000, fixedDelay = 60000)
    fun sendSamplePushNotification() {
        try {
            fcmService.sendMessageWithoutData(samplePushNotificationRequest)
        } catch (e: InterruptedException) {
            logger.error(e.message)
        } catch (e: ExecutionException) {
            logger.error(e.message)
        }
    }

    fun sendPushNotification(request: PushNotificationRequest) {
        try {
            fcmService.sendMessage(samplePayloadData, request)
        } catch (e: InterruptedException) {
            logger.error(e.message)
        } catch (e: ExecutionException) {
            logger.error(e.message)
        }
    }

    fun sendPushNotificationWithoutData(request: PushNotificationRequest) {
        try {
            fcmService.sendMessageWithoutData(request)
        } catch (e: InterruptedException) {
            logger.error(e.message)
        } catch (e: ExecutionException) {
            logger.error(e.message)
        }
    }

    fun sendPushNotificationToToken(request: PushNotificationRequest) {
        try {
            fcmService.sendMessageToToken(request)
        } catch (e: InterruptedException) {
            logger.error(e.message)
        } catch (e: ExecutionException) {
            logger.error(e.message)
        }
    }

    private val samplePayloadData: Map<String, String?>
        private get() {
            val pushData: MutableMap<String, String?> = HashMap()
            pushData["messageId"] = defaults!!["payloadMessageId"]
            pushData["text"] = defaults["payloadData"].toString() + " " + LocalDateTime.now()
            return pushData
        }

    private val samplePushNotificationRequest: PushNotificationRequest
        private get() = PushNotificationRequest(defaults!!["title"],
                defaults["message"],
                defaults["topic"])

}