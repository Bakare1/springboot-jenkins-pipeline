package com.example.cicd;

import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RestController;

@SpringBootApplication
@RestController // Tells Spring this class handles web requests
public class CicdApplication {

    public static void main(String[] args) {
        SpringApplication.run(CicdApplication.class, args);
    }

    @GetMapping("/") // Maps the root URL (http://localhost:8080/) to this method
    public String home() {
        return "Hello Novice! Your Spring Boot pipeline is officially working!";
    }

}
