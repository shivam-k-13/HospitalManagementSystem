package com.hms.controller;

import com.hms.entity.Patient;
import com.hms.service.PatientService;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

@Controller
@RequestMapping("/admin/patients")
public class AdminPatientController {

    private final PatientService patientService;

    public AdminPatientController(PatientService patientService) {
        this.patientService = patientService;
    }

    @GetMapping
    public String listPatients(Model model) {
        model.addAttribute("patients", patientService.getAllPatients());
        return "admin/patients/list";
    }

    @GetMapping("/new")
    public String showAddPatientForm(Model model) {
        model.addAttribute("patient", new Patient());
        model.addAttribute("pageTitle", "Register Patient");
        model.addAttribute("formAction", "/admin/patients/save");
        return "admin/patients/form";
    }

    @PostMapping("/save")
    public String savePatient(@ModelAttribute Patient patient) {
        patientService.savePatient(patient);
        return "redirect:/admin/patients";
    }

    @GetMapping("/edit/{patientId}")
    public String showEditPatientForm(@PathVariable Long patientId, Model model) {

        Patient patient = patientService.getPatientById(patientId)
                .orElseThrow(() -> new RuntimeException("Patient not found with ID: " + patientId));

        model.addAttribute("patient", patient);
        model.addAttribute("pageTitle", "Edit Patient");
        model.addAttribute("formAction", "/admin/patients/update/" + patientId);

        return "admin/patients/form";
    }

    @PostMapping("/update/{patientId}")
    public String updatePatient(@PathVariable Long patientId,
                                @ModelAttribute Patient patient) {

        patientService.updatePatient(patientId, patient);
        return "redirect:/admin/patients";
    }

    @GetMapping("/delete/{patientId}")
    public String deletePatient(@PathVariable Long patientId) {
        patientService.deletePatient(patientId);
        return "redirect:/admin/patients";
    }
}