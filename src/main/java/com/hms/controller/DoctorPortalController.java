package com.hms.controller;

import com.hms.service.AppointmentService;
import com.hms.service.PatientService;
import com.hms.service.TreatmentService;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;

@Controller
public class DoctorPortalController {

    private final AppointmentService appointmentService;
    private final PatientService patientService;
    private final TreatmentService treatmentService;

    public DoctorPortalController(AppointmentService appointmentService,
                                  PatientService patientService,
                                  TreatmentService treatmentService) {
        this.appointmentService = appointmentService;
        this.patientService = patientService;
        this.treatmentService = treatmentService;
    }

    @GetMapping("/doctor/appointments")
    public String doctorAppointments(Model model) {
        model.addAttribute("appointments", appointmentService.getAllAppointments());
        return "doctor/appointments";
    }

    @GetMapping("/doctor/patients")
    public String doctorPatients(Model model) {
        model.addAttribute("patients", patientService.getAllPatients());
        return "doctor/patients";
    }

    @GetMapping("/doctor/treatments")
    public String doctorTreatments(Model model) {
        model.addAttribute("treatments", treatmentService.getAllTreatments());
        return "doctor/treatments";
    }
}