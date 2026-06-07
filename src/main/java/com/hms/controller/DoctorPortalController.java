package com.hms.controller;

import com.hms.entity.Appointment;
import com.hms.entity.Patient;
import com.hms.service.AppointmentService;
import com.hms.service.TreatmentService;
import org.springframework.security.core.Authentication;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;

import java.util.Comparator;
import java.util.List;

@Controller
public class DoctorPortalController {

    private final AppointmentService appointmentService;
    private final TreatmentService treatmentService;

    public DoctorPortalController(AppointmentService appointmentService,
                                  TreatmentService treatmentService) {
        this.appointmentService = appointmentService;
        this.treatmentService = treatmentService;
    }

    @GetMapping("/doctor/appointments")
    public String doctorAppointments(Authentication authentication, Model model) {
        String username = authentication.getName();

        model.addAttribute("appointments",
                appointmentService.getAppointmentsByDoctorUsername(username));

        return "doctor/appointments";
    }

    @GetMapping("/doctor/patients")
    public String doctorPatients(Authentication authentication, Model model) {
        String username = authentication.getName();

        List<Patient> patients = appointmentService.getAppointmentsByDoctorUsername(username)
                .stream()
                .map(Appointment::getPatient)
                .filter(patient -> patient != null && patient.getPatientId() != null)
                .distinct()
                .sorted(Comparator.comparing(Patient::getPatientId).reversed())
                .toList();

        model.addAttribute("patients", patients);

        return "doctor/patients";
    }

    @GetMapping("/doctor/treatments")
    public String doctorTreatments(Authentication authentication, Model model) {
        String username = authentication.getName();

        model.addAttribute("treatments",
                treatmentService.getTreatmentsByDoctorUsername(username));

        return "doctor/treatments";
    }
}