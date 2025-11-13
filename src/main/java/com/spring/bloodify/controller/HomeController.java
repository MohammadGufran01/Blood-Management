package com.spring.bloodify.controller;

import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;
//https://ezovion.com/
@Controller
public class HomeController {

    @GetMapping("/")
    public String home() {
        System.out.println("inside home method");
        return "home";
    }
    
    @GetMapping("/home")
    public String home2() {
        System.out.println("inside home method");
        return "home";
    }
    

    @GetMapping("/auth/loginForm")
    public String login() {
        System.out.println("inside login method");
        return "auth/login";
    }

    @GetMapping("/auth/register")
    public String register() {
        System.out.println("inside register method");
        return "auth/register";
    }

//    @GetMapping("/donarList")
//    public String donarList() {
//        System.out.println("inside donar list method");
//        return "donar/donarList";
//    }
    
	  @GetMapping("/donar/donarForm")
	  public String donarForm() {
	      System.out.println("inside donar list method");
	      return "donar/donarForm";
	  }

    @GetMapping("/common/recipientForm")
    public String recipientForm() {
        System.out.println("inside recipient form method");
        return "common/recipientForm";
    }

    @GetMapping("/recipeint/recipientList")
    public String recipientList() {
        System.out.println("inside recipient list method");
        return "recipient/recipientList";
    }

    @GetMapping("/hosptial/hospitalForm")
    public String hospitalForm() {
        System.out.println("inside hospital form method");
        return "/hospital/hospitalForm";
    }

    @GetMapping("/hospital/hospitalList")
    public String hospitalList() {
        System.out.println("inside hospital list method");
        return "hospital/hospitalList";
    }

    @GetMapping("/bloodbanks")
    public String bloodBankForm() {
        System.out.println("inside blood bank form method");
        return "/bloodBank/bloodBankForm";
    }
    
    @GetMapping("/bloodBankList")
    public String bloodBankList() {
        System.out.println("inside blood bank list method");
        return "/bloodBank/bloodBankList";
    }
    
//    @GetMapping("/profile")
//    public String profilePage() {
//        System.out.println("inside blood bank list method");
//        return "common/profile";
//    }
    @GetMapping("/statusPage")
    public String checkStatus() {
        System.out.println("inside blood status page list method");
        return "/common/statusPage";
    }
    
//    @GetMapping("/admin/dashboard")
//    public String adminDashboard() {
//    	return "/admin/dashboard";
//    }
    
    @GetMapping("/hospital/dashboard")
    public String hospitalDashboard() {
    	System.out.println("inside hospital dash");
    	return "/hospital/dashboard";
    }
    
    @GetMapping("/hospital/donorRecipientList")
    public String donorRecipientList() {
    	System.out.println("inside donor and recipint list");
    	return "/hospital/donorRecipientList";
    }
    
    @GetMapping("/bloodBank/dashboard")
    public String bloodBankDashboard() {
    	System.out.println("inside blood bank dash");
    	return "/bloodBank/dashboard";
    }
    
  
}
