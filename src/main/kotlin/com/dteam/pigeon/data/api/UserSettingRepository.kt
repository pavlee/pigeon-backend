package com.dteam.pigeon.data.api

import com.dteam.pigeon.model.UserSetting
import org.springframework.data.repository.CrudRepository

interface UserSettingRepository : CrudRepository<UserSetting?, Long?> {
    fun findByUsername(username: String?): MutableList<UserSetting?>?
}