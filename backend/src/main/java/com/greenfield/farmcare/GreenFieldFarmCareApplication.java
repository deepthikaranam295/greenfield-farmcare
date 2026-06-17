package com.greenfield.farmcare;

import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;
import org.springframework.data.mongodb.config.EnableMongoAuditing;

@SpringBootApplication
@EnableMongoAuditing
public class GreenFieldFarmCareApplication {

    public static void main(String[] args) {
        SpringApplication.run(GreenFieldFarmCareApplication.class, args);
    }
}
