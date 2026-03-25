package com.luwei.prospect;

import org.mybatis.spring.annotation.MapperScan;
import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;
import org.springframework.cache.annotation.EnableCaching;
import org.springframework.scheduling.annotation.EnableAsync;
import org.springframework.transaction.annotation.EnableTransactionManagement;

/**
 * 勘察云系统主启动类
 *
 * @author Prospect Team
 * @since 1.0.0
 */
@SpringBootApplication(scanBasePackages = "com.luwei.prospect")
@EnableTransactionManagement
@EnableCaching
@EnableAsync
@MapperScan("com.luwei.prospect.**.mapper")
public class ProspectApplication {

    public static void main(String[] args) {
        SpringApplication.run(ProspectApplication.class, args);
        System.out.println("""

                ========================================
                   ____        __        __ __
                   / __ \\____ _/ /_____ _/ //_/___  ____  _____
                  / /_/ / __ `/ __/ __ `/ // / __ \\/ __ \\/ ___/
                 / _, _/ /_/ / /_/ /_/ / // / /_/ / /_/ (__  )
                /_/ |_|\\__,_/\\__/\\__,_/_/ /_/\\___/\\____/____/
                       Cloud System v1.0.0
                ========================================
                勘察云系统启动成功！
                访问地址：http://localhost:8080
                API文档：http://localhost:8080/doc.html
                Druid监控：http://localhost:8080/druid
                ========================================
                """);
    }
}
