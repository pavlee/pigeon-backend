package com.dteam.pigeon.service;

import com.dteam.pigeon.data.api.SettingRepository;
import com.dteam.pigeon.data.api.UserSettingRepository;
import com.dteam.pigeon.model.UserSetting;
import com.dteam.pigeon.model.base.Profile;
import com.dteam.pigeon.model.codelist.Setting;
import com.dteam.pigeon.model.pojo.security.User;
import java.util.List;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

@Service
@Transactional
public class SettingService {

	@Autowired
	private UserSettingRepository userSettingRepository;

	@Autowired
	private SettingRepository settingRepository;

	@Autowired
	private UserService userService;

	@Autowired
	private User user;

	public void updateSettings(UserSetting userSetting) {
		List<UserSetting> settings = userSettingRepository.findByUsername(user.getUsername());
		UserSetting chosenSetting = settings.stream().filter(s -> s.getSetting().getCode().equals(userSetting.getSetting().getCode())).findFirst().orElse(null);
		if (chosenSetting == null) {
			chosenSetting = userSetting;
			// FIXME handle in case of invalid code sent
			Setting setting = settingRepository.findByCode(userSetting.getSetting().getCode()).get();
			chosenSetting.setSetting(setting);
			chosenSetting.setUsername(user.getUsername());
		} else {
			chosenSetting.setValue(userSetting.getValue());
		}

		UserSetting setting = userSettingRepository.save(chosenSetting);
		Profile profile = userService.getUser(user);
		profile.getSettings().add(setting);
		userService.saveUser(profile);
	}

}
