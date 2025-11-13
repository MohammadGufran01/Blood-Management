package com.spring.bloodify.controller;

import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
@Controller
@RequestMapping("/statusPages")
public class StatusController {
	@GetMapping("/403")
	public String accessDenied() {
	    return "statusPages/403";
	}
	
	@GetMapping("/404")
	public String notFound() {
	    return "statusPages/404";
	}

}
