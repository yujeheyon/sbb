package com.mystie.sbb;

import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;
import org.springframework.web.bind.annotation.RestController;

@SpringBootApplication
@RestController
public class SbbApplication {
	// @GetMapping("/sbb")
	public String welcome()
	{
		return "안녕하세요. sbb에 오신 것을 환영합니다.";
	}

	public static void main(String[] args) {
		SpringApplication.run(SbbApplication.class, args);
	}

}
