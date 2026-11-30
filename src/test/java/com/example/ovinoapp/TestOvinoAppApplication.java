package com.example.ovinoapp;

import org.springframework.boot.SpringApplication;

public class TestOvinoAppApplication {

    public static void main(String[] args) {
        SpringApplication.from(OvinoAppApplication::main).with(TestcontainersConfiguration.class).run(args);
    }

}
