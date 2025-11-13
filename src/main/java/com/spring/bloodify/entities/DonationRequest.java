package com.spring.bloodify.entities;

import jakarta.persistence.*;
import java.io.Serializable;
import java.time.LocalDate;
import java.util.List;

@Entity
@Table(name = "donation_requests")
public class DonationRequest implements Serializable {

	@Id
	@GeneratedValue(strategy = GenerationType.IDENTITY)
	private Long id;

	private Integer units;
	private LocalDate lastDonationDate;
	private LocalDate preferredDate;
	private String bloodGroup;

	private String donationCenter;
	private Long donationCenterId;

	@ElementCollection
	@CollectionTable(name = "donation_health_issues", joinColumns = @JoinColumn(name = "donation_request_id"))
	@Column(name = "health_issue")
	private List<String> healthIssues;

	private boolean consent;

	private String status = "PENDING";

	@ManyToOne(fetch = FetchType.EAGER)
	@JoinColumn(name = "user_id", nullable = false)
	private User user;


	public Long getId() {
		return id;
	}

	public void setId(Long id) {
		this.id = id;
	}

	public Integer getUnits() {
		return units;
	}

	public void setUnits(Integer units) {
		this.units = units;
	}

	public LocalDate getLastDonationDate() {
		return lastDonationDate;
	}

	public void setLastDonationDate(LocalDate lastDonationDate) {
		this.lastDonationDate = lastDonationDate;
	}

	public LocalDate getPreferredDate() {
		return preferredDate;
	}

	public void setPreferredDate(LocalDate preferredDate) {
		this.preferredDate = preferredDate;
	}

	public String getBloodGroup() {
		return bloodGroup;
	}

	public void setBloodGroup(String bloodGroup) {
		this.bloodGroup = bloodGroup;
	}

	public String getDonationCenter() {
		return donationCenter;
	}

	public void setDonationCenter(String donationCenter) {
		this.donationCenter = donationCenter;
	}

	public Long getDonationCenterId() {
		return donationCenterId;
	}

	public void setDonationCenterId(Long donationCenterId) {
		this.donationCenterId = donationCenterId;
	}

	public List<String> getHealthIssues() {
		return healthIssues;
	}

	public void setHealthIssues(List<String> healthIssues) {
		this.healthIssues = healthIssues;
	}

	public String getStatus() {
		return status;
	}

	public void setStatus(String status) {
		this.status = status;
	}

	public boolean isConsent() {
		return consent;
	}

	public void setConsent(boolean consent) {
		this.consent = consent;
	}

	public User getUser() {
		return user;
	}

	public void setUser(User user) {
		this.user = user;
	}
}
