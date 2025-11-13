package com.spring.bloodify.controller;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import com.spring.bloodify.entities.BloodBank;
import com.spring.bloodify.entities.Hospital;
import com.spring.bloodify.entities.Recipient;
import com.spring.bloodify.entities.User;
import com.spring.bloodify.service.AdminService;
import com.spring.bloodify.service.UserService;

import jakarta.servlet.http.HttpSession;

@Controller
@RequestMapping("/bloodBank")
public class BloodBankController {
	
	@Autowired
	private AdminService adminService;

	
	@Autowired 
	private UserService userService;
	@GetMapping("/dashboardOrg")
	public String hostpital(Model model) {
		long donorCount = adminService.totalDonor();
		long recipientCount = adminService.totalRecipient();
		long totalBloodBank = adminService.totalBloodBank();
		long hospitalCount = adminService.totalHospital();
		
		model.addAttribute("bHospitalCount", hospitalCount);
		//model.addAttribute("bhRecipientCount", recipientCount);
		model.addAttribute("btotalBloodBank", totalBloodBank);
		model.addAttribute("bDonorCount", donorCount);
		
		model.addAttribute("hHospital",adminService.getAllHospital());
		model.addAttribute("hDonationRequest",adminService.getAllDonationRequest());
		model.addAttribute("hRecipient",adminService.getAllRecipient());
		//model.addAttribute("hBloodBank",adminService.getAllBloodBank());
		return "bloodBank/dashboard";
	}
	
	@PostMapping("/saveDetails")
	public String hostpitalDetails(@ModelAttribute BloodBank bloodBank, HttpSession session,
			RedirectAttributes redirectAttributes

	) {
		System.out.println("inside blood bank save details");
		User user = (User) session.getAttribute("user");
		if (user == null) {
			return "redirect:/login";
		}
		bloodBank.setUser(user);
		BloodBank bloodBankDetails = userService.createBloodBank(bloodBank);
		if (bloodBankDetails != null) {
			session.setAttribute("bloodBank", bloodBankDetails);
			redirectAttributes.addFlashAttribute("message", "Request successfully submitted");
			redirectAttributes.addFlashAttribute("type", "success");
		}
		return "bloodBank/dashboard";
	}
	
	@GetMapping("/recipeintAndDonor")
	public String donorAndRecipeint() {
		
		return "/hospital/recipientForm";
	}
	
	@GetMapping("/form")
	public String bloodBankFrom() {
		
		return "/bloodBank/bloodBankForm";
	}
	
	@PostMapping("/recipientRequest")
	public String recipientRequest(@ModelAttribute Recipient request, HttpSession session,
			RedirectAttributes redirectAttributes

	) {

		User user = (User) session.getAttribute("user");
		if (user == null) {
			return "redirect:/login";
		}

		request.setUser(user);
		Recipient recipeintReq = (Recipient) userService.createRecipeintRequest(request);
		session.setAttribute("recipient", recipeintReq);
		redirectAttributes.addFlashAttribute("message", "Request successfully submitted");
		redirectAttributes.addFlashAttribute("type", "success");
		return "/common/profile";
	}

	
	
}
