package com.dteam.pigeon.data.api;

import com.dteam.pigeon.model.codelist.Setting;
import java.util.Optional;
import org.springframework.data.repository.CrudRepository;

public interface SettingRepository extends CrudRepository<Setting, Long> {

    Optional<Setting> findByCode(String code);

}
