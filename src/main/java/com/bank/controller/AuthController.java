package com.bank.controller;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import com.bank.entity.Customer;
import com.bank.service.AccountService;
import com.bank.service.CustomerService;

import jakarta.servlet.http.HttpSession;

@Controller
public class AuthController {

	@Autowired
	private CustomerService customerService;

	@Autowired
	private AccountService accountService;

	@GetMapping("/")
	public String home() {
		return "login";
	}

	@GetMapping("/register")
	public String registerPage(Model model) {
		model.addAttribute("customer", new Customer());
		return "register";
	}

	@PostMapping("/register")
	public String register(@ModelAttribute Customer customer, RedirectAttributes ra) {
		Customer saved = customerService.register(customer);
		accountService.createAccount(saved);
		ra.addFlashAttribute("success", "✅ Registration Successful! Please login.");
		return "redirect:/";
	}

	@PostMapping("/login")
	public String login(@RequestParam String email, @RequestParam String password, HttpSession session, Model model) {
		Customer user = customerService.login(email, password);
		if (user == null) {
			model.addAttribute("error", "Invalid Login");
			return "login";
		}
		session.setAttribute("user", user);
		if(user.getRole().equals("ADMIN")) {
			return "redirect:/admin/dashboard";
		}
		return "redirect:/dashboard";
	}

	@GetMapping("/logout")
	public String logout(HttpSession session) {
		session.invalidate();
		return "redirect:/";
	}
}
