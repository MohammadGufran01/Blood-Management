package com.spring.bloodify.controller;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;


import com.spring.bloodify.service.AdminService;
import org.springframework.ui.Model;

// intercepter 
@Controller
@RequestMapping("/admin")
public class AdminConroller {

	@Autowired
	private AdminService adminService;

	@GetMapping("/dashboard")
	public String dashboard(Model model) {

		long donorCount = adminService.totalDonor();
		long recipientCount = adminService.totalRecipient();
		long hospitalCount = adminService.totalHospital();
		long bloodBankCount = adminService.totalBloodBank();

		model.addAttribute("donors", adminService.getAllDonationRequest());
		model.addAttribute("donorCount", donorCount);

		model.addAttribute("recipient", adminService.getAllRecipient());
		model.addAttribute("recipientCount", recipientCount);

		model.addAttribute("bloodBank", adminService.getAllBloodBank());
		model.addAttribute("bloodBankCount", bloodBankCount);

		model.addAttribute("hospital", adminService.getAllHospital());
		model.addAttribute("hospitalCount", hospitalCount);
		return "/admin/dashboard";
	}
	
}
