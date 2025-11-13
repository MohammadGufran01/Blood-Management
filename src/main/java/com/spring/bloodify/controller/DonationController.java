package com.spring.bloodify.controller;

import java.util.ArrayList;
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

import com.spring.bloodify.dao.BloodBankRepo;
import com.spring.bloodify.dao.DonationRequestRepository;
import com.spring.bloodify.dao.HospitalRepo;
import com.spring.bloodify.entities.BloodBank;
import com.spring.bloodify.entities.DonationRequest;
import com.spring.bloodify.entities.Hospital;
import com.spring.bloodify.entities.User;

import jakarta.servlet.http.HttpSession;

@Controller
@RequestMapping("/donor")
public class DonationController {

    @Autowired
    private DonationRequestRepository donationRequestRepository;

    
    @Autowired
    private HospitalRepo hospitalRepository;

    @Autowired
    private BloodBankRepo bloodBankRepository;

    @GetMapping("/bloodBankAndHospitalList")
    public String showBloodBanksAndHospitals(HttpSession session, Model model) {
        User user = (User) session.getAttribute("user");
        if(user == null) {
            return "redirect:/auth/login";
        }
        System.out.println("inside bloodBankAndHospitalList method....");
       
        List<Hospital> hospitals = hospitalRepository.findAll();
        List<BloodBank> bloodBanks = bloodBankRepository.findAll();
        
        model.addAttribute("hospitals", hospitals);
        model.addAttribute("bloodBanks", bloodBanks);
        
        return "/donar/hosptialAndBloodBank";
    }


    @GetMapping("/donationForm")
    public String showDonationForm(@RequestParam(required = false) Long hospitalId,
                                   @RequestParam(required = false) Long bloodBankId,
                                   Model model) {
    	System.out.println("inside donar form controller...");
        DonationRequest donationRequest = new DonationRequest();
        if (hospitalId != null) {
            donationRequest.setDonationCenter("Hospital");
            donationRequest.setDonationCenterId(hospitalId);
        } else if (bloodBankId != null) {
            donationRequest.setDonationCenter("BloodBank");
            donationRequest.setDonationCenterId(bloodBankId);
        }
        model.addAttribute("donationRequest", donationRequest);
      
        return "donar/donarForm";
    }


    @PostMapping("/donationRequest")
    public String saveDonation(@ModelAttribute DonationRequest donationRequest,
                               HttpSession session,
                               RedirectAttributes redirectAttributes) {
        User donor = (User) session.getAttribute("user");
        if (donor == null) {
            redirectAttributes.addFlashAttribute("error", "Please login first!");
            return "redirect:/auth/login";
        }
        donationRequest.setUser(donor);
        donationRequestRepository.save(donationRequest);

        redirectAttributes.addFlashAttribute("success", "Donation request submitted!");
        return "redirect:/donor/bloodBankAndHospitalList";
    }
    
    
    
    
    @GetMapping("/requests")
    public String viewRequests(HttpSession session, Model model) {
        User user = (User) session.getAttribute("user");
        if (user == null) {
            return "redirect:/auth/login";
        }

        String centerType = "";
        Long centerId = null;

        Hospital hospital = hospitalRepository.findByUserId(user.getId());
        BloodBank bloodBank = bloodBankRepository.findByUserId(user.getId());

        if (hospital != null) {
            centerType = "Hospital";
            centerId = hospital.getId();
        } else if (bloodBank != null) {
            centerType = "BloodBank";
            centerId = bloodBank.getId();
        } else {
            return "statusPages/access-denied";
        }

        List<DonationRequest> requests =
                donationRequestRepository.findByDonationCenterAndDonationCenterId(centerType, centerId);

        model.addAttribute("requests", requests);
        return "center/requests";
    }
}
