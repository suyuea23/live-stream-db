package com.live.entity;

import java.math.BigDecimal;

import com.baomidou.mybatisplus.annotation.TableField;
import com.baomidou.mybatisplus.annotation.TableName;
import com.baomidou.mybatisplus.annotation.IdType;
import java.time.LocalDateTime;
import com.baomidou.mybatisplus.annotation.TableId;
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
@TableName("recharge")
@Schema(name="Recharge对象", description="")
public class Recharge implements Serializable {

    private static final long serialVersionUID = 1L;

    @TableId(value = "recharge_id", type = IdType.AUTO)
    private Long rechargeId;

    @TableField("user_id")
    private Long userId;

    @TableField("rmb_amount")
    private BigDecimal rmbAmount;

    @TableField("vitual_amount")
    private Integer vitualAmount;

    @TableField("pay_type")
    private String payType;

    @Schema(description = "支付状态：0－待支付，1－成功，2－失败(默认0)")
    @TableField("status")
    private Integer status;

    @TableField("create_time")
    private LocalDateTime createTime;


}
