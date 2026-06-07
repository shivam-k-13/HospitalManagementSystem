package com.hms.controller;

import com.hms.service.AppointmentService;
import com.hms.service.BillService;
import com.hms.service.TreatmentService;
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
    public String patientAppointments(Model model) {
        model.addAttribute("appointments", appointmentService.getAllAppointments());
        return "patient/appointments";
    }

    @GetMapping("/patient/treatments")
    public String patientTreatments(Model model) {
        model.addAttribute("treatments", treatmentService.getAllTreatments());
        return "patient/treatments";
    }

    @GetMapping("/patient/bills")
    public String patientBills(Model model) {
        model.addAttribute("bills", billService.getAllBills());
        return "patient/bills";
    }
}