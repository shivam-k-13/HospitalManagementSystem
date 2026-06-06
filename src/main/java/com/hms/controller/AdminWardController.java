package com.hms.controller;

import com.hms.entity.Ward;
import com.hms.service.WardService;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

@Controller
@RequestMapping("/admin/wards")
public class AdminWardController {

    private final WardService wardService;

    public AdminWardController(WardService wardService) {
        this.wardService = wardService;
    }

    @GetMapping
    public String listWards(Model model) {
        model.addAttribute("wards", wardService.getAllWards());
        return "admin/wards/list";
    }

    @GetMapping("/new")
    public String showAddWardForm(Model model) {
        model.addAttribute("ward", new Ward());
        model.addAttribute("pageTitle", "Add Ward");
        model.addAttribute("formAction", "/admin/wards/save");
        return "admin/wards/form";
    }

    @PostMapping("/save")
    public String saveWard(@ModelAttribute Ward ward) {
        wardService.saveWard(ward);
        return "redirect:/admin/wards";
    }

    @GetMapping("/edit/{wardId}")
    public String showEditWardForm(@PathVariable Long wardId, Model model) {

        Ward ward = wardService.getWardById(wardId)
                .orElseThrow(() -> new RuntimeException("Ward not found with ID: " + wardId));

        model.addAttribute("ward", ward);
        model.addAttribute("pageTitle", "Edit Ward");
        model.addAttribute("formAction", "/admin/wards/update/" + wardId);

        return "admin/wards/form";
    }

    @PostMapping("/update/{wardId}")
    public String updateWard(@PathVariable Long wardId,
                             @ModelAttribute Ward ward) {

        wardService.updateWard(wardId, ward);
        return "redirect:/admin/wards";
    }

    @GetMapping("/delete/{wardId}")
    public String deleteWard(@PathVariable Long wardId) {
        wardService.deleteWard(wardId);
        return "redirect:/admin/wards";
    }
}