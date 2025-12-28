package com.live.controller;


import com.live.common.Result;
import com.live.entity.User;
import com.live.service.IUserService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;

import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

/**
 * <p>
 *  前端控制器
 * </p>
 *
 * @author chofeng
 * @since 2025-12-27
 */
@RestController
@RequestMapping("/api/user")
public class UserController {

    @Autowired
    private IUserService userService;

    // 根据user_id获取用户信息（对应user表）
    @GetMapping("/info")
    public Result<User> getUserInfo(@RequestParam Long userId) {
        User user = userService.getById(userId); // 根据主键查询
        return Result.success(user);
    }

    // 根据主播的account（即live_room表的anchor_id）获取主播信息
    @GetMapping("/anchorInfo")
    public Result<User> getAnchorInfo(@RequestParam Long anchorId) {
        // 构造查询条件：user表的account字段等于anchorId
        return Result.success(userService.lambdaQuery()
                .eq(User::getAccount, anchorId)
                .one());
    }
}