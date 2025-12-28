package com.live.controller;

import com.live.common.Result;
import com.live.entity.VirtualAccount;
import com.live.service.IVirtualAccountService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

/**
 * <p>
 * 虚拟币账户表 前端控制器
 * </p>
 *
 * @author chofeng
 * @since 2025-12-27
 */
@RestController
@RequestMapping("/api/virtualAccount")
public class VirtualAccountController {

    @Autowired
    private IVirtualAccountService virtualAccountService;

    // 根据user_id获取虚拟账户余额
    @GetMapping("/balance")
    public Result<VirtualAccount> getBalanceByUserId(@RequestParam Long userId) {
        VirtualAccount account = virtualAccountService.lambdaQuery()
                .eq(VirtualAccount::getUserId, userId)
                .one();
        return Result.success(account);
    }
}