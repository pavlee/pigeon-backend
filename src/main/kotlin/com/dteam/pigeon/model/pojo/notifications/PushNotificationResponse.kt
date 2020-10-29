package com.dteam.pigeon.model.pojo.notifications

class PushNotificationResponse {
    var status = 0
    var message: String? = null

    constructor() {}
    constructor(status: Int, message: String?) {
        this.status = status
        this.message = message
    }

}