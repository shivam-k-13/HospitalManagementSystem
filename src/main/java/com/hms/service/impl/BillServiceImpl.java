package com.hms.service.impl;

import com.hms.entity.Appointment;
import com.hms.entity.Bill;
import com.hms.entity.Patient;
import com.hms.entity.Treatment;
import com.hms.repository.AppointmentRepository;
import com.hms.repository.BillRepository;
import com.hms.repository.PatientRepository;
import com.hms.repository.TreatmentRepository;
import com.hms.service.BillService;
import org.springframework.stereotype.Service;

import java.math.BigDecimal;
import java.time.LocalDate;
import java.util.Comparator;
import java.util.List;
import java.util.Optional;

@Service
public class BillServiceImpl implements BillService {

    private final BillRepository billRepository;
    private final PatientRepository patientRepository;
    private final AppointmentRepository appointmentRepository;
    private final TreatmentRepository treatmentRepository;

    public BillServiceImpl(BillRepository billRepository,
                           PatientRepository patientRepository,
                           AppointmentRepository appointmentRepository,
                           TreatmentRepository treatmentRepository) {
        this.billRepository = billRepository;
        this.patientRepository = patientRepository;
        this.appointmentRepository = appointmentRepository;
        this.treatmentRepository = treatmentRepository;
    }

    @Override
    public List<Bill> getAllBills() {
        return billRepository.findAll()
                .stream()
                .sorted(Comparator.comparing(Bill::getBillId).reversed())
                .toList();
    }

    @Override
    public List<Bill> getBillsByPatientUsername(String username) {
        Optional<Patient> patientOptional = patientRepository.findByUserUsername(username);

        if (patientOptional.isEmpty()) {
            return List.of();
        }

        return billRepository.findByPatient(patientOptional.get())
                .stream()
                .sorted(Comparator.comparing(Bill::getBillId).reversed())
                .toList();
    }

    @Override
    public Bill saveBill(Bill bill, Long patientId, Long appointmentId, Long treatmentId) {

        Patient patient = patientRepository.findById(patientId)
                .orElseThrow(() -> new RuntimeException("Patient not found with ID: " + patientId));

        bill.setPatient(patient);

        setOptionalAppointment(bill, appointmentId);
        setOptionalTreatment(bill, treatmentId);
        applyDefaultsAndCalculateTotal(bill);

        return billRepository.save(bill);
    }

    @Override
    public Optional<Bill> getBillById(Long billId) {
        return billRepository.findById(billId);
    }

    @Override
    public Bill updateBill(Long billId, Bill updatedBill, Long patientId, Long appointmentId, Long treatmentId) {

        Bill existingBill = billRepository.findById(billId)
                .orElseThrow(() -> new RuntimeException("Bill not found with ID: " + billId));

        Patient patient = patientRepository.findById(patientId)
                .orElseThrow(() -> new RuntimeException("Patient not found with ID: " + patientId));

        existingBill.setPatient(patient);
        existingBill.setConsultationFee(updatedBill.getConsultationFee());
        existingBill.setMedicineCharges(updatedBill.getMedicineCharges());
        existingBill.setRoomCharges(updatedBill.getRoomCharges());
        existingBill.setOtherCharges(updatedBill.getOtherCharges());
        existingBill.setPaymentStatus(updatedBill.getPaymentStatus());
        existingBill.setBillDate(updatedBill.getBillDate());
        existingBill.setNotes(updatedBill.getNotes());

        setOptionalAppointment(existingBill, appointmentId);
        setOptionalTreatment(existingBill, treatmentId);
        applyDefaultsAndCalculateTotal(existingBill);

        return billRepository.save(existingBill);
    }

    @Override
    public void deleteBill(Long billId) {
        billRepository.deleteById(billId);
    }

    @Override
    public long countBills() {
        return billRepository.count();
    }

    private void setOptionalAppointment(Bill bill, Long appointmentId) {

        if (appointmentId == null || appointmentId <= 0) {
            bill.setAppointment(null);
            return;
        }

        Appointment appointment = appointmentRepository.findById(appointmentId)
                .orElseThrow(() -> new RuntimeException("Appointment not found with ID: " + appointmentId));

        bill.setAppointment(appointment);
    }

    private void setOptionalTreatment(Bill bill, Long treatmentId) {

        if (treatmentId == null || treatmentId <= 0) {
            bill.setTreatment(null);
            return;
        }

        Treatment treatment = treatmentRepository.findById(treatmentId)
                .orElseThrow(() -> new RuntimeException("Treatment not found with ID: " + treatmentId));

        bill.setTreatment(treatment);
    }

    private void applyDefaultsAndCalculateTotal(Bill bill) {

        if (bill.getBillDate() == null) {
            bill.setBillDate(LocalDate.now());
        }

        if (bill.getPaymentStatus() == null || bill.getPaymentStatus().isBlank()) {
            bill.setPaymentStatus("UNPAID");
        }

        BigDecimal consultationFee = valueOrZero(bill.getConsultationFee());
        BigDecimal medicineCharges = valueOrZero(bill.getMedicineCharges());
        BigDecimal roomCharges = valueOrZero(bill.getRoomCharges());
        BigDecimal otherCharges = valueOrZero(bill.getOtherCharges());

        bill.setConsultationFee(consultationFee);
        bill.setMedicineCharges(medicineCharges);
        bill.setRoomCharges(roomCharges);
        bill.setOtherCharges(otherCharges);

        BigDecimal totalAmount = consultationFee
                .add(medicineCharges)
                .add(roomCharges)
                .add(otherCharges);

        bill.setTotalAmount(totalAmount);
    }

    private BigDecimal valueOrZero(BigDecimal amount) {
        return amount == null ? BigDecimal.ZERO : amount;
    }
}