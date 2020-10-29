package com.dteam.pigeon.service

import com.dteam.pigeon.data.api.SettingRepository
import com.dteam.pigeon.data.api.UserSettingRepository
import com.dteam.pigeon.model.UserSetting
import com.dteam.pigeon.model.pojo.security.User
import org.springframework.beans.factory.annotation.Autowired
import org.springframework.stereotype.Service
import org.springframework.transaction.annotation.Transactional

@Service
@Transactional
open class SettingService(private val userSettingRepository: UserSettingRepository,
                     private val settingRepository: SettingRepository,
                     private val userService: UserService) {

    @Autowired
    private val user: User? = null
    fun updateSettings(userSetting: UserSetting) {
        val settings = userSettingRepository.findByUsername(user!!.username)
        var chosenSetting = settings!!.stream().filter { s: UserSetting? -> s!!.setting!!.code == userSetting.setting!!.code }.findFirst().orElse(null)
        if (chosenSetting == null) {
            chosenSetting = userSetting
            // FIXME handle in case of invalid code sent
            val setting = settingRepository.findByCode(userSetting.setting!!.code)!!.get()
            chosenSetting.setting = setting
            chosenSetting.username = user.username
        } else {
            chosenSetting.value = userSetting.value
        }
        val setting = userSettingRepository.save<UserSetting>(chosenSetting)
        val profile = userService.getUser(user)
        profile!!.settings.add(setting)
        userService.saveUser(profile)
    }
}