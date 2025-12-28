package com.live.entity;

import com.baomidou.mybatisplus.annotation.TableField;
import com.baomidou.mybatisplus.annotation.TableName;
import com.baomidou.mybatisplus.annotation.IdType;
import java.time.LocalDateTime;
import com.baomidou.mybatisplus.annotation.TableId;
import java.io.Serializable;
import io.swagger.v3.oas.annotations.media.Schema;  // 修改这里
import lombok.Data;
import lombok.EqualsAndHashCode;
import lombok.experimental.Accessors;

/**
 * <p>
 *
 * </p>
 *
 * @author chofeng
 * @since 2025-12-27
 */
@Data
@EqualsAndHashCode(callSuper = false)
@Accessors(chain = true)
@TableName("live_room")
@Schema(name = "LiveRoom对象", description = "直播间")  // 修改这里
public class LiveRoom implements Serializable {

    private static final long serialVersionUID = 1L;

    @TableId(value = "room_id", type = IdType.AUTO)
    @Schema(description = "直播间ID")  // 修改这里
    private Long roomId;

    @TableField("anchor_id")
    @Schema(description = "主播ID")  // 修改这里
    private Long anchorId;

    @TableField("title")
    @Schema(description = "直播间标题")  // 修改这里
    private String title;

    @TableField("status")
    @Schema(description = "直播间状态：0-未开播，1-直播中，2-已结束")  // 修改这里
    private Integer status;

    @TableField("online_count")
    @Schema(description = "在线人数")  // 修改这里
    private Integer onlineCount;

    @TableField("start_time")
    @Schema(description = "开播时间")  // 修改这里
    private LocalDateTime startTime;

    @TableField("end_time")
    @Schema(description = "结束时间")  // 修改这里
    private LocalDateTime endTime;
}