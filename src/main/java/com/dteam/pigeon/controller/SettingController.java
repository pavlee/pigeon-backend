package com.dteam.pigeon.controller;

import com.dteam.pigeon.data.SettingRepository;
import com.dteam.pigeon.data.UserSettingRepository;
import com.dteam.pigeon.model.UserSetting;
import com.dteam.pigeon.model.codelist.Setting;
import com.dteam.pigeon.model.pojo.security.User;
import com.dteam.pigeon.service.UserService;
import java.util.List;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

@RestController
@RequestMapping("settings")
public class SettingController {

    @Autowired
    private UserService userService;

    @Autowired
    private UserSettingRepository userSettingRepository;

    @Autowired
    private SettingRepository settingRepository;

    @Autowired
    private User user;

    @GetMapping
    public List<UserSetting> getSettings() {
        return userSettingRepository.findByUsername(user.getUsername());
    }

    @PostMapping
    public void changeSetting(@RequestBody(required = true) UserSetting userSetting) {
        List<UserSetting> settings = userSettingRepository.findByUsername(user.getUsername());
        UserSetting chosenSetting = settings.stream().filter(s -> s.getSetting().getCode().equals(userSetting.getSetting().getCode())).findFirst().orElse(null);
        if (chosenSetting == null) {
            chosenSetting = userSetting;
            // FIXME handle in case of invalid code sent
            Setting setting = settingRepository.findByCode(userSetting.getSetting().getCode()).get();
            chosenSetting.setSetting(setting);
        } else {
            chosenSetting.setValue(userSetting.getValue());
        }

        userSettingRepository.save(chosenSetting);
    }

}