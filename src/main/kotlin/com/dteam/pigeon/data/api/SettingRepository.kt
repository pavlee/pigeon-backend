package com.dteam.pigeon.data.api

import com.dteam.pigeon.model.codelist.Setting
import org.springframework.data.repository.CrudRepository
import java.util.*

interface SettingRepository : CrudRepository<Setting?, Long?> {
    fun findByCode(code: String?): Optional<Setting?>?
}