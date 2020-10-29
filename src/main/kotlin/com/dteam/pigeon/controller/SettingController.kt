package com.dteam.pigeon.controller

import com.dteam.pigeon.data.api.UserSettingRepository
import com.dteam.pigeon.model.UserSetting
import com.dteam.pigeon.model.pojo.security.User
import com.dteam.pigeon.service.SettingService
import org.springframework.beans.factory.annotation.Autowired
import org.springframework.web.bind.annotation.*

@RestController
@RequestMapping("settings")
class SettingController {
    @Autowired
    private lateinit var userSettingRepository: UserSettingRepository

    @Autowired
    private lateinit var settingService: SettingService

    @Autowired
    private val user: User? = null

    @get:GetMapping
    val settings: MutableList<UserSetting>
        get() = userSettingRepository.findByUsername(user!!.username) as MutableList<UserSetting>

    @PostMapping
    fun changeSetting(@RequestBody(required = true) userSetting: UserSetting) {
        settingService.updateSettings(userSetting)
    }
}