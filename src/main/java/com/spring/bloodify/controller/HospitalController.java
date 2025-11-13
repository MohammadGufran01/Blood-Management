package com.spring.bloodify.controller;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import com.spring.bloodify.entities.DonationRequest;
import com.spring.bloodify.entities.Hospital;
import com.spring.bloodify.entities.Recipient;
import com.spring.bloodify.entities.User;
import com.spring.bloodify.service.AdminService;
import com.spring.bloodify.service.BloodBankService;
import com.spring.bloodify.service.DonotionRequest;
import com.spring.bloodify.service.HospitalService;
import com.spring.bloodify.service.UserService;

import jakarta.servlet.http.HttpSession;

@Controller
@RequestMapping("/hospital")
public class HospitalController {
	@Autowired
	private AdminService adminService;

	@Autowired
	private HospitalService hospitalService;

	@Autowired
	private BloodBankService bloodBankService; 
	
	@Autowired
	private DonotionRequest  donotionRequest;

	@Autowired
	private UserService userService;

	@GetMapping("/dashboardOrg")
	public String hostpital(Model model , HttpSession session) {

	    User user = (User) session.getAttribute("user");
	    if(user == null) {
	        return "redirect:/auth/login";
	    }
	    Long id = user.getId();
	    
	    Hospital hospital = hospitalService.findByUserId(id);
	    
	    session.setAttribute("hospital", hospital);
	    
	    
	    model.addAttribute("hospital", hospital);
	    model.addAttribute("hBloodBankCount", adminService.totalBloodBank());
	    model.addAttribute("hRecipientCount", adminService.totalRecipient());
	    model.addAttribute("hDonorCount", adminService.totalDonor());
	    model.addAttribute("hBloodBank", hospitalService.findAllHospital());
	    model.addAttribute("hDonationRequest", bloodBankService.getAllBloodBank());

	    return "hospital/dashboard";
	}


	@PostMapping("/saveDetails")
	public String hostpitalDetails(@ModelAttribute Hospital hospital, HttpSession session,
			RedirectAttributes redirectAttributes

	) {
		User user = (User) session.getAttribute("user");
		if (user == null) {
			return "redirect:/login";
		}
		hospital.setUser(user);
		Hospital hospitalDetails = userService.createHospital(hospital);
		if (hospitalDetails != null) {
			session.setAttribute("hospital", hospitalDetails);
			redirectAttributes.addFlashAttribute("message", "Request successfully submitted");
			redirectAttributes.addFlashAttribute("type", "success");
		}
		return "hospital/dashboard";
	}
	
	@GetMapping("/donationRequests")
	public String hostpitalDonationList( HttpSession session,
			RedirectAttributes redirectAttributes

	) {
		System.out.println("inside donation request inside hospital constroler");
		Hospital hospital = (Hospital) session.getAttribute("hospital");
		if(hospital == null) {
			return "redirect:/auth/login";
		}
		Long id = hospital.getId();
		
		 List<DonationRequest> donationReq =   donotionRequest.findByDonationCenterId(id);
		if (donationReq != null) {
			session.setAttribute("donationReqHospital", donationReq);
			redirectAttributes.addFlashAttribute("message", "Request successfully submitted");
			redirectAttributes.addFlashAttribute("type", "success");
		}
		return "hospital/donorRecipientList";
	}
	
	

	@GetMapping("/recipientForm")
	public String hospitalRequestForPatient() {

		return "hospital/recipientForm";
	}

	@GetMapping("/form")
	public String getHospitalForm() {
		return "hospital/hospitalForm";
	}

	@GetMapping("/recipeintAndDonor")
	public String recipeintAndDonor(Model model , HttpSession session) {
		Hospital  hospital = (Hospital) session.getAttribute("hospital");
		Long id = hospital.getId();
		
		// model.addAttribute("hBloodBank",adminService.getAllBloodBank());
		model.addAttribute("hDonationRequest", adminService.getAllDonationRequest());
		model.addAttribute("hRecipient", adminService.getAllRecipient());
		// model.addAttribute("hBloodBank",adminService.getAllBloodBank());

		return "/hospital/donorRecipientList";
	}
		
	@PostMapping("/acceptDonor")
	public String acceptDonor(@RequestParam("donorId") Long id ,@RequestParam("status") String status) {
		donotionRequest.updateStatus(id,status);
		return null;
	}
	
//	@PostMapping("/recipientRequest")
//	public String recipientRequest(@ModelAttribute Recipient request, HttpSession session,
//			RedirectAttributes redirectAttributes
//
//	) {
//
//		User user = (User) session.getAttribute("user");
//		if (user == null) {
//			return "redirect:/login";
//		}
//
//		request.setUser(user);
//		Recipient recipeintReq = (Recipient) userService.createRecipeintRequest(request);
//		session.setAttribute("recipient", recipeintReq);
//		redirectAttributes.addFlashAttribute("message", "Request successfully submitted");
//		redirectAttributes.addFlashAttribute("type", "success");
//		return "/common/profile";
//	}

}
