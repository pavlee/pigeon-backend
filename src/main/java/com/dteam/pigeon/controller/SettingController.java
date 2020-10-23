package com.dteam.pigeon.controller;

import com.dteam.pigeon.data.SettingRepository;
import com.dteam.pigeon.model.UserSetting;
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
    private SettingRepository settingRepository;

    @Autowired
    private User user;

    @GetMapping
    public List<UserSetting> getSettings() {
        return settingRepository.findByUsername(user.getUsername());
    }

    @PostMapping
    public void changeSetting(@RequestBody(required = true) UserSetting userSetting) {
        List<UserSetting> settings = settingRepository.findByUsername(user.getUsername());
        UserSetting chosenSetting = settings.stream().filter(s -> s.getSetting().getCode().equals(userSetting.getSetting().getCode())).findFirst().orElse(null);
        if (chosenSetting == null) {
            chosenSetting = userSetting;
        } else {
            chosenSetting.setValue(userSetting.getValue());
        }

        settingRepository.save(chosenSetting);
    }

}