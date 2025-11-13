package com.spring.bloodify.helper;
import org.springframework.stereotype.Component;
import org.springframework.web.servlet.HandlerInterceptor;

import com.spring.bloodify.entities.User;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@Component
public class AccessControlInterceptor implements HandlerInterceptor {

	 @Override
	    public boolean preHandle(HttpServletRequest request, HttpServletResponse response, Object handler)
	            throws Exception {

	        HttpSession session = request.getSession(false);
	        String uri = request.getRequestURI();
	        String contextPath = request.getContextPath();

	        // Allow static resources
	        if (uri.startsWith(contextPath + "/css/") || uri.startsWith(contextPath + "/js/") ||
	            uri.startsWith(contextPath + "/images/") || uri.startsWith(contextPath + "/webjars/")) {
	            return true;
	        }

	        // Allow public pages
	        if (uri.equals(contextPath + "/") || uri.equals(contextPath + "/home") ||
	            uri.startsWith(contextPath + "/auth") || uri.startsWith(contextPath + "/public")) {
	            return true;
	        }

	        // Check if user is logged in
	        if (session == null || session.getAttribute("user") == null) {
	            response.sendRedirect(contextPath + "/auth/loginForm");
	            return false;
	        }

	        User user = (User) session.getAttribute("user");
	        String role = user.getRole().toUpperCase();  // normalize

	        // Role-based access
	        if (uri.startsWith(contextPath + "/admin") && !role.equalsIgnoreCase(Roles.ADMIN)) {
	            response.sendRedirect(contextPath + "/statusPages/403");
	            return false;
	        }
	        if (uri.startsWith(contextPath + "/hospital") && !role.equalsIgnoreCase(Roles.HOSPITAL)) {
	            response.sendRedirect(contextPath + "/statusPages/403");
	            return false;
	        }
	        if (uri.startsWith(contextPath + "/bloodBank") && !role.equalsIgnoreCase(Roles.BLOODBANK)) {
	            response.sendRedirect(contextPath + "/statusPages/403");
	            return false;
	        }
	        if (uri.startsWith(contextPath + "/donor") && !role.equalsIgnoreCase(Roles.DONOR)) {
	            response.sendRedirect(contextPath + "/statusPages/403");
	            return false;
	        }
	        if (uri.startsWith(contextPath + "/recipient") && !role.equalsIgnoreCase(Roles.RECIPIENT)) {
	            response.sendRedirect(contextPath + "/statusPages/403");
	            return false;
	        }

	        return true;
	    }}
