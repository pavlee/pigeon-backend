package com.dteam.pigeon.controller

import com.dteam.pigeon.model.pojo.notifications.PushNotificationRequest
import com.dteam.pigeon.model.pojo.notifications.PushNotificationResponse
import com.dteam.pigeon.service.PushNotificationService
import org.springframework.http.HttpStatus
import org.springframework.http.ResponseEntity
import org.springframework.web.bind.annotation.GetMapping
import org.springframework.web.bind.annotation.PostMapping
import org.springframework.web.bind.annotation.RequestBody
import org.springframework.web.bind.annotation.RestController

@RestController
class PushNotificationController(private val pushNotificationService: PushNotificationService) {
    @PostMapping("/notification/topic")
    fun sendNotification(@RequestBody request: PushNotificationRequest): ResponseEntity<*> {
        pushNotificationService.sendPushNotificationWithoutData(request)
        return ResponseEntity(PushNotificationResponse(HttpStatus.OK.value(), "Notification has been sent."), HttpStatus.OK)
    }

    @PostMapping("/notification/token")
    fun sendTokenNotification(@RequestBody request: PushNotificationRequest): ResponseEntity<*> {
        pushNotificationService.sendPushNotificationToToken(request)
        return ResponseEntity(PushNotificationResponse(HttpStatus.OK.value(), "Notification has been sent."), HttpStatus.OK)
    }

    @PostMapping("/notification/data")
    fun sendDataNotification(@RequestBody request: PushNotificationRequest): ResponseEntity<*> {
        pushNotificationService.sendPushNotification(request)
        return ResponseEntity(PushNotificationResponse(HttpStatus.OK.value(), "Notification has been sent."), HttpStatus.OK)
    }

    @GetMapping("/notification")
    fun sendSampleNotification(): ResponseEntity<*> {
        pushNotificationService.sendSamplePushNotification()
        return ResponseEntity(PushNotificationResponse(HttpStatus.OK.value(), "Notification has been sent."), HttpStatus.OK)
    }

}