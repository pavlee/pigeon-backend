package com.dteam.pigeon.data.api;

import com.dteam.pigeon.model.UserSetting;
import java.util.List;
import org.springframework.data.repository.CrudRepository;

public interface UserSettingRepository extends CrudRepository<UserSetting, Long> {

    List<UserSetting> findByUsername(String username);

}
