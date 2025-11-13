package com.spring.bloodify.dao;

import org.springframework.data.repository.CrudRepository;

import com.spring.bloodify.entities.User;

public interface MyRepository extends CrudRepository<User, Long>  {
	
	public User findByEmailAndPassword(String email, String password);

	
}

