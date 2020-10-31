package com.dteam.pigeon.controller.exception

open class ApiValidationError constructor(
        private val field: String?,
        private val rejectedValue: Any?,
        private val message: String?
) : ApiSubError() {

}