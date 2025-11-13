//package com.spring.bloodify.entities;
//
//import jakarta.persistence.*;
//import jakarta.validation.constraints.Min;
//import jakarta.validation.constraints.NotNull;
//import java.time.LocalDateTime;
//
////
////@Entity
////@Table(name = "blood_requests")
//public class BloodRequest {
//
//	@Id
//	@GeneratedValue(strategy = GenerationType.IDENTITY)
//	private Long id;
//
//	/**
//	 * requester could be a User (recipient) or hospital staff user
//	 */
//	@ManyToOne
//	@JoinColumn(name = "requester_user_id")
//	private User requester;
//
//	@NotNull
//	private String bloodGroup;
//
//	@Min(1)
//	private Integer unitsRequired;
//
//	private String city;
//
//	private String patientName;
//
//	private String patientContact;
//
//	private String note;
//
//	private LocalDateTime requestedAt = LocalDateTime.now();
//
//	@Enumerated(EnumType.STRING)
//	private RequestStatus status = RequestStatus.PENDING;
//
//	@ManyToOne
//	@JoinColumn(name = "fulfilled_by_blood_bank_id")
//	private BloodBank fulfilledBy;
//
//	private LocalDateTime fulfilledAt;
//
//	public BloodRequest() {
//	}
//
//	// getters & setters
//	public Long getId() {
//		return id;
//	}
//
//	public void setId(Long id) {
//		this.id = id;
//	}
//
//	public User getRequester() {
//		return requester;
//	}
//
//	public void setRequester(User requester) {
//		this.requester = requester;
//	}
//
//	public String getBloodGroup() {
//		return bloodGroup;
//	}
//
//	public void setBloodGroup(String bloodGroup) {
//		this.bloodGroup = bloodGroup;
//	}
//
//	public Integer getUnitsRequired() {
//		return unitsRequired;
//	}
//
//	public void setUnitsRequired(Integer unitsRequired) {
//		this.unitsRequired = unitsRequired;
//	}
//
//	public String getCity() {
//		return city;
//	}
//
//	public void setCity(String city) {
//		this.city = city;
//	}
//
//	public String getPatientName() {
//		return patientName;
//	}
//
//	public void setPatientName(String patientName) {
//		this.patientName = patientName;
//	}
//
//	public String getPatientContact() {
//		return patientContact;
//	}
//
//	public void setPatientContact(String patientContact) {
//		this.patientContact = patientContact;
//	}
//
//	public String getNote() {
//		return note;
//	}
//
//	public void setNote(String note) {
//		this.note = note;
//	}
//
//	public LocalDateTime getRequestedAt() {
//		return requestedAt;
//	}
//
//	public void setRequestedAt(LocalDateTime requestedAt) {
//		this.requestedAt = requestedAt;
//	}
//
//	public RequestStatus getStatus() {
//		return status;
//	}
//
//	public void setStatus(RequestStatus status) {
//		this.status = status;
//	}
//
//	public BloodBank getFulfilledBy() {
//		return fulfilledBy;
//	}
//
//	public void setFulfilledBy(BloodBank fulfilledBy) {
//		this.fulfilledBy = fulfilledBy;
//	}
//
//	public LocalDateTime getFulfilledAt() {
//		return fulfilledAt;
//	}
//
//	public void setFulfilledAt(LocalDateTime fulfilledAt) {
//		this.fulfilledAt = fulfilledAt;
//	}
//}
