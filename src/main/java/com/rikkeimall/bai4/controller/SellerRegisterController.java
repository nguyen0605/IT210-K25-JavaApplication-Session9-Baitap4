package com.rikkeimall.bai4.controller;

import com.rikkeimall.bai4.dto.SellerRegisterForm;
import com.rikkeimall.bai4.service.SellerService;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.SessionAttributes;
import org.springframework.web.bind.support.SessionStatus;

@Controller
@RequestMapping("/seller/register")
@SessionAttributes("sellerRegisterForm")
public class SellerRegisterController {

    private final SellerService sellerService;

    public SellerRegisterController(SellerService sellerService) {
        this.sellerService = sellerService;
    }

    @ModelAttribute("sellerRegisterForm")
    public SellerRegisterForm sellerRegisterForm() {
        return new SellerRegisterForm();
    }

    @GetMapping("/step-1")
    public String showStep1() {
        return "seller/register-step-1";
    }

    @PostMapping("/step-1")
    public String submitStep1(@ModelAttribute("sellerRegisterForm") SellerRegisterForm form) {
        return "redirect:/seller/register/step-2";
    }

    @GetMapping("/step-2")
    public String showStep2() {
        return "seller/register-step-2";
    }

    @PostMapping("/step-2")
    public String submitStep2(@ModelAttribute("sellerRegisterForm") SellerRegisterForm form) {
        return "redirect:/seller/register/step-3";
    }

    @GetMapping("/step-3")
    public String showStep3(@ModelAttribute("sellerRegisterForm") SellerRegisterForm form,
                            Model model) {
        model.addAttribute("seller", form);
        return "seller/register-step-3";
    }

    @PostMapping("/complete")
    public String complete(@ModelAttribute("sellerRegisterForm") SellerRegisterForm form,
                           SessionStatus status) {
        sellerService.saveSeller(form);
        status.setComplete();
        return "redirect:/seller/register/success";
    }

    @GetMapping("/success")
    public String success(Model model) {
        model.addAttribute("sellers", sellerService.findAll());
        return "seller/register-success";
    }
}
