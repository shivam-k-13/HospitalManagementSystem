package com.hms.controller;

import com.hms.service.AppointmentService;
import com.hms.service.BillService;
import com.hms.service.TreatmentService;
import org.springframework.security.core.Authentication;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;

@Controller
public class PatientPortalController {

    private final AppointmentService appointmentService;
    private final TreatmentService treatmentService;
    private final BillService billService;

    public PatientPortalController(AppointmentService appointmentService,
                                   TreatmentService treatmentService,
                                   BillService billService) {
        this.appointmentService = appointmentService;
        this.treatmentService = treatmentService;
        this.billService = billService;
    }

    @GetMapping("/patient/appointments")
    public String patientAppointments(Authentication authentication, Model model) {
        String username = authentication.getName();

        model.addAttribute("appointments",
                appointmentService.getAppointmentsByPatientUsername(username));

        return "patient/appointments";
    }

    @GetMapping("/patient/treatments")
    public String patientTreatments(Authentication authentication, Model model) {
        String username = authentication.getName();

        model.addAttribute("treatments",
                treatmentService.getTreatmentsByPatientUsername(username));

        return "patient/treatments";
    }

    @GetMapping("/patient/bills")
    public String patientBills(Authentication authentication, Model model) {
        String username = authentication.getName();

        model.addAttribute("bills",
                billService.getBillsByPatientUsername(username));

        return "patient/bills";
    }
}