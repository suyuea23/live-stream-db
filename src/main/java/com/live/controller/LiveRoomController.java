package com.live.controller;


import com.live.common.Result;
import com.live.entity.LiveRoom;
import com.live.service.ILiveRoomService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;

import org.springframework.web.bind.annotation.RestController;

import java.util.List;

/**
 * <p>
 *  前端控制器
 * </p>
 *
 * @author chofeng
 * @since 2025-12-27
 */
@RestController
@RequestMapping("/api/live")
public class LiveRoomController {

    @Autowired
    private ILiveRoomService liveRoomService;

    // 获取所有直播房间（对应数据库live_room表）
    @GetMapping("/hotList")
    public Result<List<LiveRoom>> getHotLiveList() {
        List<LiveRoom> liveRooms = liveRoomService.list(); // MyBatis-Plus的list()方法查询全表
        return Result.success(liveRooms);
    }
}