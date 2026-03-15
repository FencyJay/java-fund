package com.fency.javafundament;

import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;
import org.springframework.boot.web.servlet.ServletComponentScan;

@SpringBootApplication
@ServletComponentScan
public class JavaFundamentApplication {

    public static void main(String[] args) {
        SpringApplication.run(JavaFundamentApplication.class, args);
    }

}
