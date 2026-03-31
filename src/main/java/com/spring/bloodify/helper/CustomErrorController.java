package com.spring.bloodify.helper; // Or a more appropriate package like com.spring.bloodify.controller

import org.springframework.boot.web.servlet.error.ErrorController;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.RequestMapping;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@Controller
public class CustomErrorController implements ErrorController {

	  @RequestMapping("/error")
	    public String handleError(HttpServletRequest request) {
	        Object status = request.getAttribute(RequestDispatcher.ERROR_STATUS_CODE);

	        if (status != null) {
	            int statusCode = Integer.parseInt(status.toString());

	            if (statusCode == HttpServletResponse.SC_FORBIDDEN) {
	                return "statusPages/403";
	            } else if (statusCode == HttpServletResponse.SC_NOT_FOUND) {
	            	System.out.println("inside 404 method");
	                return "statusPages/working";
	            }
	        }
	        return "statusPages/error";
	    }

    
    public String getErrorPath() {
        return "/error";
    }
}