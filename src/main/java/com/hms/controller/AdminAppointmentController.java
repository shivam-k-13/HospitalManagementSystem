package com.hms.controller;

import com.hms.entity.Appointment;
import com.hms.service.AppointmentService;
import com.hms.service.DoctorService;
import com.hms.service.PatientService;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

@Controller
@RequestMapping("/admin/appointments")
public class AdminAppointmentController {

    private final AppointmentService appointmentService;
    private final PatientService patientService;
    private final DoctorService doctorService;

    public AdminAppointmentController(AppointmentService appointmentService,
                                      PatientService patientService,
                                      DoctorService doctorService) {
        this.appointmentService = appointmentService;
        this.patientService = patientService;
        this.doctorService = doctorService;
    }

    @GetMapping
    public String listAppointments(Model model) {
        model.addAttribute("appointments", appointmentService.getAllAppointments());
        return "admin/appointments/list";
    }

    @GetMapping("/new")
    public String showAddAppointmentForm(Model model) {
        model.addAttribute("appointment", new Appointment());
        model.addAttribute("patients", patientService.getAllPatients());
        model.addAttribute("doctors", doctorService.getAllDoctors());
        model.addAttribute("pageTitle", "Create Appointment");
        model.addAttribute("formAction", "/admin/appointments/save");
        model.addAttribute("selectedPatientId", 0L);
        model.addAttribute("selectedDoctorId", 0L);
        return "admin/appointments/form";
    }

    @PostMapping("/save")
    public String saveAppointment(@ModelAttribute Appointment appointment,
                                  @RequestParam Long patientId,
                                  @RequestParam Long doctorId) {
        appointmentService.saveAppointment(appointment, patientId, doctorId);
        return "redirect:/admin/appointments";
    }

    @GetMapping("/edit/{appointmentId}")
    public String showEditAppointmentForm(@PathVariable Long appointmentId, Model model) {

        Appointment appointment = appointmentService.getAppointmentById(appointmentId)
                .orElseThrow(() -> new RuntimeException("Appointment not found with ID: " + appointmentId));

        model.addAttribute("appointment", appointment);
        model.addAttribute("patients", patientService.getAllPatients());
        model.addAttribute("doctors", doctorService.getAllDoctors());
        model.addAttribute("pageTitle", "Edit Appointment");
        model.addAttribute("formAction", "/admin/appointments/update/" + appointmentId);
        model.addAttribute("selectedPatientId", appointment.getPatient().getPatientId());
        model.addAttribute("selectedDoctorId", appointment.getDoctor().getDoctorId());

        return "admin/appointments/form";
    }

    @PostMapping("/update/{appointmentId}")
    public String updateAppointment(@PathVariable Long appointmentId,
                                    @ModelAttribute Appointment appointment,
                                    @RequestParam Long patientId,
                                    @RequestParam Long doctorId) {

        appointmentService.updateAppointment(appointmentId, appointment, patientId, doctorId);
        return "redirect:/admin/appointments";
    }

    @GetMapping("/delete/{appointmentId}")
    public String deleteAppointment(@PathVariable Long appointmentId) {
        appointmentService.deleteAppointment(appointmentId);
        return "redirect:/admin/appointments";
    }
}