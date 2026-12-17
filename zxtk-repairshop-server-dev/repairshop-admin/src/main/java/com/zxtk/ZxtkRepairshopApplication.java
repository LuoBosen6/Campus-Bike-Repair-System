package com.zxtk;

import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;
import org.springframework.boot.autoconfigure.jdbc.DataSourceAutoConfiguration;
import org.springframework.scheduling.annotation.EnableScheduling;

/**
 * 启动程序
 *
 * @autho0r zxtk
 */
@EnableScheduling
@SpringBootApplication(exclude = {DataSourceAutoConfiguration.class})
public class ZxtkRepairshopApplication {
    public static void main(String[] args) {
        SpringApplication.run(ZxtkRepairshopApplication.class, args);
        System.out.println("修车铺系统启动了");
    }
}
