package com.example;

import org.junit.jupiter.api.Test;
import org.springframework.boot.test.context.SpringBootTest;


import org.assertj.core.api.AbstractStringAssert;

import com.example.controller.GreetingController;

@SpringBootTest
public class GreetingControllerTest {


  @Test
  void contextLoads() {
    GreetingController ctl = new GreetingController();
    assertThat(ctl.health().get("status")).isEqualTo("UP");
  }

  private AbstractStringAssert<?> assertThat(String string) {
    throw new UnsupportedOperationException("Unimplemented method 'assertThat'");
  }
}
