package com.live;

import org.mybatis.spring.annotation.MapperScan;
import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;

@SpringBootApplication
@MapperScan("com.live.mapper")
public class LiveStreamDbApplication {
    public static void main(String[] args) {
        SpringApplication.run(LiveStreamDbApplication.class, args);

    }

}
