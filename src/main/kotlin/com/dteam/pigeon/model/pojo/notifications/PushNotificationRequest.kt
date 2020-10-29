package com.dteam.pigeon.model.pojo.notifications

class PushNotificationRequest {
    var title: String? = null
    var message: String? = null
    var topic: String? = null
    var token: String? = null

    constructor() {}
    constructor(title: String?, messageBody: String?, topicName: String?) {
        this.title = title
        message = messageBody
        topic = topicName
    }

}