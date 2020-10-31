package com.dteam.pigeon.controller.exception

import com.dteam.pigeon.exception.keycloak.ProblemCreatingUserException
import com.dteam.pigeon.exception.keycloak.UserAlreadyExistsException
import org.springframework.http.HttpStatus
import org.springframework.validation.FieldError
import org.springframework.validation.ObjectError
import org.springframework.web.bind.MethodArgumentNotValidException
import org.springframework.web.bind.annotation.ExceptionHandler
import org.springframework.web.bind.annotation.ResponseStatus
import org.springframework.web.bind.annotation.RestControllerAdvice
import org.springframework.web.method.annotation.MethodArgumentTypeMismatchException
import java.io.IOException
import java.util.function.Consumer


@RestControllerAdvice
class ExceptionAdvice {

    @ResponseStatus(HttpStatus.BAD_REQUEST)
    @ExceptionHandler(MethodArgumentNotValidException::class)
    fun handleValidationExceptions(ex: MethodArgumentNotValidException): ApiError {
        val error: ApiError = ApiError(HttpStatus.BAD_REQUEST, "Bad request. Check that the request is correctly sent", ex)
        ex.bindingResult.allErrors.forEach(Consumer { e: ObjectError ->
            val fieldName = (e as FieldError).field
            val rejectedValue = (e as FieldError).rejectedValue
            val errorMessage = e.getDefaultMessage()

            val subError: ApiSubError = ApiValidationError(fieldName, rejectedValue, errorMessage)
            error.subErrors.add(subError)
        })
        return error
    }

    @ResponseStatus(HttpStatus.BAD_REQUEST)
    @ExceptionHandler(MethodArgumentTypeMismatchException::class)
    fun handleMethodArgumentTypeMismatch(ex: MethodArgumentTypeMismatchException): ApiError {
        var error: ApiError = ApiError(HttpStatus.BAD_REQUEST, "Parameter type mismatch error", ex)
        return error
    }

    @ResponseStatus(HttpStatus.INTERNAL_SERVER_ERROR)
    @ExceptionHandler(IOException::class)
    fun handleIOException(ex: IOException): ApiError {
        val error: ApiError = ApiError(HttpStatus.INTERNAL_SERVER_ERROR, "I/O exception occurred while saving file", ex)
        return error
    }

    @ResponseStatus(HttpStatus.INTERNAL_SERVER_ERROR)
    @ExceptionHandler(ProblemCreatingUserException::class)
    fun handleProblemCreatingUserException(ex: ProblemCreatingUserException): ApiError {
        val error: ApiError = ApiError(HttpStatus.INTERNAL_SERVER_ERROR, "Problem occurred when creating user ${ex.username}", ex)
        return error
    }

    @ResponseStatus(HttpStatus.CONFLICT)
    @ExceptionHandler(UserAlreadyExistsException::class)
    fun handleProblemCreatingUserException(ex: UserAlreadyExistsException): ApiError {
        val error: ApiError = ApiError(HttpStatus.CONFLICT, ex.message, ex)
        return error
    }


}