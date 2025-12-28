package com.live.entity;

import com.baomidou.mybatisplus.annotation.TableField;
import com.baomidou.mybatisplus.annotation.TableName;
import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableId;
import java.time.LocalDateTime;
import java.io.Serializable;
import io.swagger.v3.oas.annotations.media.Schema;
import io.swagger.v3.oas.annotations.media.Schema;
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
@TableName("user")
@Schema(name="User对象", description="")
public class User implements Serializable {

    private static final long serialVersionUID = 1L;

    @TableId(value = "user_id", type = IdType.AUTO)
    private Long userId;

    @Schema(description  = "登录账号")
    @TableField("account")
    private Long account;

    @TableField("user_pd")
    private String userPd;

    @TableField("nickname")
    private String nickname;

    @Schema(description = "角色：0 - 普通用户，1 - 主播，2 - 管理员（非空，主播 / 管理员需单独配置）")
    @TableField("role")
    private Integer role;

    @TableField("register_time")
    private LocalDateTime registerTime;


}
