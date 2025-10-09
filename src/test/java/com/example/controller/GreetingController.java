package com.example.controller;

import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RestController;
import java.time.Instant;
import java.util.Map;

@RestController
public class GreetingController {

  @GetMapping("/health")
  public Map<String, String> health() {
    return Map.of(
      "status", "UP",
      "timestamp", Instant.now().toString()
    );
  }

  @GetMapping("/greeting")
  public Map<String, String> greeting() {
    return Map.of(
      "message", "Hello from Spring Boot microservice",
      "version", "0.0.1"
    );
  }
}
