package com.bank.controller;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import com.bank.entity.Account;
import com.bank.entity.Customer;
import com.bank.service.AccountService;
import com.bank.service.TransactionService;

import jakarta.servlet.http.HttpSession;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

@Controller
public class BankController {

	@Autowired
	private AccountService accountService;

	@Autowired
	private TransactionService txnService;

	private Customer getUser(HttpSession session) {
		return (Customer) session.getAttribute("user");
	}

	@GetMapping("/dashboard")
	public String dashboard(HttpSession session, Model model) {
		Customer user = getUser(session);
		Account acc = accountService.getAccount(user.getId());
		model.addAttribute("account", acc);
		return "dashboard";
	}

	@PostMapping("/deposit")
	public String deposit(@RequestParam double amount, HttpSession session, RedirectAttributes ra) {
		Customer user = (Customer) session.getAttribute("user");
		Account acc = accountService.getAccount(user.getId());
		boolean status = txnService.deposit(acc.getAccountNumber(), amount);
		if (status)
			ra.addFlashAttribute("success", "₹ " + amount + " deposited successfully!");
		else
			ra.addFlashAttribute("error", "Deposit failed! Enter valid amount.");
		return "redirect:/dashboard";
	}

	@PostMapping("/withdraw")
	public String withdraw(@RequestParam double amount, HttpSession session, RedirectAttributes ra) {
		Customer user = (Customer) session.getAttribute("user");
		Account acc = accountService.getAccount(user.getId());
		boolean status = txnService.withdraw(acc.getAccountNumber(), amount);
		if (status)
			ra.addFlashAttribute("success", "Withdrawal successful!");
		else
			ra.addFlashAttribute("error", "Insufficient balance or invalid amount!");
		return "redirect:/dashboard";
	}

	@PostMapping("/transfer")
	public String transfer(@RequestParam String receiver, @RequestParam double amount, HttpSession session,
			RedirectAttributes ra) {
		Customer user = (Customer) session.getAttribute("user");
		Account acc = accountService.getAccount(user.getId());
		boolean status = txnService.transfer(acc.getAccountNumber(), receiver, amount);
		if (status)
			ra.addFlashAttribute("success", "₹ " + amount + " transferred successfully!");
		else
			ra.addFlashAttribute("error", "Transfer failed! Check balance or account number.");
		return "redirect:/dashboard";
	}

	@GetMapping("/transactions")
	public String transactions(HttpSession session, Model model) {
		Customer user = (Customer) session.getAttribute("user");
		Account acc = accountService.getAccount(user.getId());
		model.addAttribute("list", txnService.history(acc.getAccountNumber()));
		return "transactions";
	}

}
