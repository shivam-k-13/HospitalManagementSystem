package com.hms.controller;

import com.hms.service.AppointmentService;
import com.hms.service.DoctorService;
import com.hms.service.PatientService;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;

@Controller
public class ReceptionistPortalController {

    private final DoctorService doctorService;
    private final PatientService patientService;
    private final AppointmentService appointmentService;

    public ReceptionistPortalController(DoctorService doctorService,
                                        PatientService patientService,
                                        AppointmentService appointmentService) {
        this.doctorService = doctorService;
        this.patientService = patientService;
        this.appointmentService = appointmentService;
    }

    @GetMapping("/receptionist/doctors")
    public String receptionistDoctors(Model model) {
        model.addAttribute("doctors", doctorService.getAllDoctors());
        return "receptionist/doctors";
    }

    @GetMapping("/receptionist/patients")
    public String receptionistPatients(Model model) {
        model.addAttribute("patients", patientService.getAllPatients());
        return "receptionist/patients";
    }

    @GetMapping("/receptionist/appointments")
    public String receptionistAppointments(Model model) {
        model.addAttribute("appointments", appointmentService.getAllAppointments());
        return "receptionist/appointments";
    }
}