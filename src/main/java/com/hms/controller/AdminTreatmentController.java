package com.hms.controller;

import com.hms.entity.Treatment;
import com.hms.service.AppointmentService;
import com.hms.service.DoctorService;
import com.hms.service.PatientService;
import com.hms.service.TreatmentService;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

@Controller
@RequestMapping("/admin/treatments")
public class AdminTreatmentController {

    private final TreatmentService treatmentService;
    private final PatientService patientService;
    private final DoctorService doctorService;
    private final AppointmentService appointmentService;

    public AdminTreatmentController(TreatmentService treatmentService,
                                    PatientService patientService,
                                    DoctorService doctorService,
                                    AppointmentService appointmentService) {
        this.treatmentService = treatmentService;
        this.patientService = patientService;
        this.doctorService = doctorService;
        this.appointmentService = appointmentService;
    }

    @GetMapping
    public String listTreatments(Model model) {
        model.addAttribute("treatments", treatmentService.getAllTreatments());
        return "admin/treatments/list";
    }

    @GetMapping("/new")
    public String showAddTreatmentForm(Model model) {
        model.addAttribute("treatment", new Treatment());
        model.addAttribute("patients", patientService.getAllPatients());
        model.addAttribute("doctors", doctorService.getAllDoctors());
        model.addAttribute("appointments", appointmentService.getAllAppointments());
        model.addAttribute("pageTitle", "Add Treatment");
        model.addAttribute("formAction", "/admin/treatments/save");
        model.addAttribute("selectedPatientId", 0L);
        model.addAttribute("selectedDoctorId", 0L);
        model.addAttribute("selectedAppointmentId", 0L);
        return "admin/treatments/form";
    }

    @PostMapping("/save")
    public String saveTreatment(@ModelAttribute Treatment treatment,
                                @RequestParam Long patientId,
                                @RequestParam Long doctorId,
                                @RequestParam(required = false) Long appointmentId) {
        treatmentService.saveTreatment(treatment, patientId, doctorId, appointmentId);
        return "redirect:/admin/treatments";
    }

    @GetMapping("/edit/{treatmentId}")
    public String showEditTreatmentForm(@PathVariable Long treatmentId, Model model) {

        Treatment treatment = treatmentService.getTreatmentById(treatmentId)
                .orElseThrow(() -> new RuntimeException("Treatment not found with ID: " + treatmentId));

        model.addAttribute("treatment", treatment);
        model.addAttribute("patients", patientService.getAllPatients());
        model.addAttribute("doctors", doctorService.getAllDoctors());
        model.addAttribute("appointments", appointmentService.getAllAppointments());
        model.addAttribute("pageTitle", "Edit Treatment");
        model.addAttribute("formAction", "/admin/treatments/update/" + treatmentId);
        model.addAttribute("selectedPatientId", treatment.getPatient().getPatientId());
        model.addAttribute("selectedDoctorId", treatment.getDoctor().getDoctorId());
        model.addAttribute("selectedAppointmentId",
                treatment.getAppointment() == null ? 0L : treatment.getAppointment().getAppointmentId());

        return "admin/treatments/form";
    }

    @PostMapping("/update/{treatmentId}")
    public String updateTreatment(@PathVariable Long treatmentId,
                                  @ModelAttribute Treatment treatment,
                                  @RequestParam Long patientId,
                                  @RequestParam Long doctorId,
                                  @RequestParam(required = false) Long appointmentId) {

        treatmentService.updateTreatment(treatmentId, treatment, patientId, doctorId, appointmentId);
        return "redirect:/admin/treatments";
    }

    @GetMapping("/delete/{treatmentId}")
    public String deleteTreatment(@PathVariable Long treatmentId) {
        treatmentService.deleteTreatment(treatmentId);
        return "redirect:/admin/treatments";
    }
}