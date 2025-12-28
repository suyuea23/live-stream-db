package com.live.common;

import lombok.Data;

// 所有接口的统一返回格式
@Data
public class Result<T> {
    private Integer code; // 200=成功，500=失败
    private String msg;   // 提示信息
    private T data;       // 数据体

    public static <T> Result<T> success(T data) {
        Result<T> result = new Result<>();
        result.setCode(200);
        result.setMsg("请求成功");
        result.setData(data);
        return result;
    }

    public static <T> Result<T> error(String msg) {
        Result<T> result = new Result<>();
        result.setCode(500);
        result.setMsg(msg);
        result.setData(null);
        return result;
    }
}