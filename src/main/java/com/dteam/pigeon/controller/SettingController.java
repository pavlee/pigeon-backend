package com.dteam.pigeon.controller;

import com.dteam.pigeon.data.api.UserSettingRepository;
import com.dteam.pigeon.model.UserSetting;
import com.dteam.pigeon.model.pojo.security.User;
import com.dteam.pigeon.service.SettingService;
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
    private UserSettingRepository userSettingRepository;

    @Autowired
    private SettingService settingService;

    @Autowired
    private User user;

    @GetMapping
    public List<UserSetting> getSettings() {
        return userSettingRepository.findByUsername(user.getUsername());
    }

    @PostMapping
    public void changeSetting(@RequestBody(required = true) UserSetting userSetting) {
        settingService.updateSettings(userSetting);
    }

}