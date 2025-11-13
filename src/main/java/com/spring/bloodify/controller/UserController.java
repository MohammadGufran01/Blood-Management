package com.spring.bloodify.controller;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import com.spring.bloodify.dao.DonationRequestRepository;
import com.spring.bloodify.entities.BloodBank;
import com.spring.bloodify.entities.DonationRequest;
import com.spring.bloodify.entities.Hospital;
import com.spring.bloodify.entities.Recipient;
import com.spring.bloodify.entities.User;
import com.spring.bloodify.service.DonotionRequest;
import com.spring.bloodify.service.UserService;

import jakarta.servlet.http.HttpSession;

@Controller
public class UserController {

	@Autowired
	private UserService userService;
	@Autowired
	private DonotionRequest donationReq;
	
	@Autowired 
	DonationRequestRepository	donationRequestRepository;
	
	@Autowired
	private DonotionRequest  donotionRequest;
		
	@Autowired
	public void setUserService(UserService userService) {
		this.userService = userService;
	}

	// user registration
	@PostMapping("/auth/registration")
	public String registerUser(@ModelAttribute User user, RedirectAttributes redirectAttributes) {
		System.out.println("Inside registration controller");

		User savedUser = userService.createUser(user);
		if(savedUser == null) {
			return "redirect:/auth/register";
		}

		redirectAttributes.addFlashAttribute("message", "User registered successfully!");
		redirectAttributes.addFlashAttribute("type", "success");
		System.out.println("User created successfully");
		return "redirect:/login";
	}

	@PostMapping("/auth/login")
	public String loginAuth(@RequestParam("email") String email, @RequestParam("password") String password,
			HttpSession session, RedirectAttributes redirectAttributes) {
		System.out.println("Inside login controller...");

		User user = userService.userLoginAuth(email, password);
		if (user == null) {
			session.setAttribute("login-msg", "User not found");
			return "/auth/login";
		}

		session.setAttribute("user", user);
		String role = user.getRole().toUpperCase();
		if ("ADMIN".equalsIgnoreCase(role)) {
			return "redirect:/admin/dashboard";
		}
		if ("ROLE_HOSPITAL".equalsIgnoreCase(role)) {
			return "redirect:/hospital/dashboardOrg";
		}
		if ("ROLE_BLOODBANK".equalsIgnoreCase(role)) {
			return "redirect:/bloodBank/dashboardOrg";
		}
		if ("ROLE_DONOR".equalsIgnoreCase(role)) {
			System.out.println("inside the donor controller");
			return "redirect:/donor/bloodBankAndHospitalList";
		}
		

		// fallback
		redirectAttributes.addFlashAttribute("message", "User login successfully");
		redirectAttributes.addFlashAttribute("type", "success");
		return "/common/profile";
	}

	
	@PostMapping("/common/recipientRequest")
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
	
	@PostMapping("/acceptDonor")
	public String acceptDonor(@RequestParam("donorId") Long id ,@RequestParam("status") String status) {
		donotionRequest.updateStatus(id,status);
		return null;
	}
	

	
//	@PostMapping("/donationRequest")
//	public String donationRequest(@ModelAttribute DonationRequest donationRequest, HttpSession session,
//			RedirectAttributes redirectAttributes,@PathVariable("hospitalId") Long requestId) {
//
//		User loggedUser = (User) session.getAttribute("user");
////		DonationRequest donaReq = 
//		if (loggedUser == null) {
//			return "/auth/login";
//		}
////		if(loggedUser.c() == "ROLE_HOSPITAL") {
////			redirectAttributes.addAttribute("you can't donate the blood");
////			return "/auth/hospital/dashboard";
////		}
//
//		donationRequest.setUser(loggedUser);
//
//		userService.createDonorRequest(donationRequest);
//		redirectAttributes.addFlashAttribute("message", "Request submitted successfully!");
//		redirectAttributes.addFlashAttribute("type", "success");
//		return "common/profile";
//	}

	// recipient controller
	
	// hospital controller for extra details
	
//	@PostMapping("/bloodBank/saveDetails")
//	public String bloodBankDetails(@ModelAttribute BloodBank bloodbank, HttpSession session) {
//		User user = (User) session.getAttribute("user");
//		if (user == null) {
//			return "redirect:/login";
//		}
//		bloodbank.setUser(user);
//		BloodBank blooodBankDetails = userService.createBloodBank(bloodbank);
//		if (blooodBankDetails != null) {
//			session.setAttribute("bloodBank", blooodBankDetails);
//			session.setAttribute("message", "detailed submited successfully");
//		}
//		return "home";
//	}
//	
	@GetMapping("/profile")
	public String profilePage(HttpSession session, Model model) {
	    User user = (User) session.getAttribute("user");

	    if (user == null) {
	        return "redirect:/auth/login";
	    }

	    model.addAttribute("user", user);

	    // Donor-specific requests
	    if ("ROLE_DONOR".equals(user.getRole())) {
	        List<DonationRequest> donorRequests = donationReq.findByUserId(user);
	        model.addAttribute("donorRequests", donorRequests);
	    }
	    return "common/profile"; 
	}
	
	


	@GetMapping("/logout")
	public String logout(HttpSession session) {
		User user = (User) session.getAttribute("user");
		if (user != null) {
			session.invalidate();
		}

		return "home";
	}
	
	

}
