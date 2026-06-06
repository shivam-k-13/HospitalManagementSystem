package com.hms.controller;

import com.hms.entity.Doctor;
import com.hms.service.DoctorService;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

@Controller
@RequestMapping("/admin/doctors")
public class AdminDoctorController {

    private final DoctorService doctorService;

    public AdminDoctorController(DoctorService doctorService) {
        this.doctorService = doctorService;
    }

    @GetMapping
    public String listDoctors(Model model) {
        model.addAttribute("doctors", doctorService.getAllDoctors());
        return "admin/doctors/list";
    }

    @GetMapping("/new")
    public String showAddDoctorForm(Model model) {
        model.addAttribute("doctor", new Doctor());
        model.addAttribute("pageTitle", "Add Doctor");
        model.addAttribute("formAction", "/admin/doctors/save");
        return "admin/doctors/form";
    }

    @PostMapping("/save")
    public String saveDoctor(@ModelAttribute Doctor doctor) {
        doctorService.saveDoctor(doctor);
        return "redirect:/admin/doctors";
    }

    @GetMapping("/edit/{doctorId}")
    public String showEditDoctorForm(@PathVariable Long doctorId, Model model) {

        Doctor doctor = doctorService.getDoctorById(doctorId)
                .orElseThrow(() -> new RuntimeException("Doctor not found with ID: " + doctorId));

        model.addAttribute("doctor", doctor);
        model.addAttribute("pageTitle", "Edit Doctor");
        model.addAttribute("formAction", "/admin/doctors/update/" + doctorId);

        return "admin/doctors/form";
    }

    @PostMapping("/update/{doctorId}")
    public String updateDoctor(@PathVariable Long doctorId,
                               @ModelAttribute Doctor doctor) {

        doctorService.updateDoctor(doctorId, doctor);
        return "redirect:/admin/doctors";
    }

    @GetMapping("/delete/{doctorId}")
    public String deleteDoctor(@PathVariable Long doctorId) {
        doctorService.deleteDoctor(doctorId);
        return "redirect:/admin/doctors";
    }
}
