package com.live.controller;

import com.live.common.Result;
import com.live.entity.Gift;
import com.live.entity.GiftRecord;
import com.live.entity.User;
import com.live.service.IGiftRecordService;
import com.live.service.IGiftService;
import com.live.service.IUserService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

import java.util.List;
import java.util.stream.Collectors;

/**
 * <p>
 *  前端控制器
 * </p>
 *
 * @author chofeng
 * @since 2025-12-27
 */

class GiftRecordVO extends GiftRecord {
    private String giftName;      // 礼物名称（关联gift表）
    private String anchorNickname;// 主播昵称（关联user表）

    // Getter/Setter（Lombok的@Data也可以）
    public String getGiftName() { return giftName; }
    public void setGiftName(String giftName) { this.giftName = giftName; }
    public String getAnchorNickname() { return anchorNickname; }
    public void setAnchorNickname(String anchorNickname) { this.anchorNickname = anchorNickname; }
}

@RestController
@RequestMapping("/api/giftRecord")
public class GiftRecordController {

    @Autowired
    private IGiftRecordService giftRecordService;
    @Autowired
    private IGiftService giftService;
    @Autowired
    private IUserService userService;

    // 根据user_id获取该用户的礼物赠送记录
    @GetMapping("/list")
    public Result<List<GiftRecordVO>> getGiftRecordByUserId(@RequestParam Long userId) {
        // 1. 查询该用户的所有礼物记录
        List<GiftRecord> records = giftRecordService.lambdaQuery()
                .eq(GiftRecord::getUserId, userId)
                .list();

        // 2. 关联gift表和user表，补充礼物名称、主播昵称
        List<GiftRecordVO> voList = records.stream().map(record -> {
            GiftRecordVO vo = new GiftRecordVO();
            // 复制原记录字段
            org.springframework.beans.BeanUtils.copyProperties(record, vo);
            // 补充礼物名称（关联gift表）
            Gift gift = giftService.getById(record.getGiftId());
            vo.setGiftName(gift.getName());
            // 补充主播昵称（关联user表的account字段）
            User anchor = userService.lambdaQuery()
                    .eq(User::getAccount, record.getAnchorId())
                    .one();
            vo.setAnchorNickname(anchor.getNickname());
            return vo;
        }).collect(Collectors.toList());

        return Result.success(voList);
    }
}