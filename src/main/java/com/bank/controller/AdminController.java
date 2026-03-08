package com.bank.controller;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import com.bank.entity.Account;
import com.bank.entity.Customer;
import com.bank.entity.Transaction;
import com.bank.service.AdminService;

import jakarta.servlet.http.HttpSession;

@Controller
@RequestMapping("/admin")
public class AdminController {

	@Autowired
	private AdminService adminService;

	private Customer getUser(HttpSession session) {
		return (Customer) session.getAttribute("user");
	}

	// ================= ADMIN DASHBOARD =================
	@GetMapping("/dashboard")
	public String dashboard(HttpSession session) {

		Customer user = getUser(session);

		if (user == null || !"ADMIN".equals(user.getRole())) {
			return "redirect:/";
		}

		return "admin-dashboard";
	}

	// ================= VIEW CUSTOMERS =================
	@GetMapping("/customers")
	public String customers(Model model, HttpSession session) {

		Customer user = getUser(session);

		if (user == null || !"ADMIN".equals(user.getRole())) {
			return "redirect:/";
		}

		List<Customer> list = adminService.getCustomers();

		model.addAttribute("list", list);

		return "admin-customers";
	}

	// ================= VIEW ACCOUNTS =================
	@GetMapping("/accounts")
	public String accounts(Model model, HttpSession session) {

		Customer user = getUser(session);

		if (user == null || !"ADMIN".equals(user.getRole())) {
			return "redirect:/";
		}

		List<Account> list = adminService.getAccounts();

		model.addAttribute("list", list);

		return "admin-accounts";
	}

	// ================= VIEW TRANSACTIONS =================
	@GetMapping("/transactions")
	public String transactions(Model model, HttpSession session) {

		Customer user = getUser(session);

		if (user == null || !"ADMIN".equals(user.getRole())) {
			return "redirect:/";
		}

		List<Transaction> list = adminService.getTransactions();

		model.addAttribute("list", list);

		return "admin-transactions";
	}

	// ================= DELETE CUSTOMER =================
	@GetMapping("/delete/{id}")
	public String deleteCustomer(@PathVariable Long id, HttpSession session) {

		Customer user = getUser(session);

		if (user == null || !"ADMIN".equals(user.getRole())) {
			return "redirect:/";
		}

		adminService.deleteCustomer(id);

		return "redirect:/admin/customers";
	}

}

