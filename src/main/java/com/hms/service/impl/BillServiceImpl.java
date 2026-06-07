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
    public Bill saveBill(Bill bill, Long patientId, Long appointmentId, Long treatmentId) {

        Patient patient = patientRepository.findById(patientId)
                .orElseThrow(() -> new RuntimeException("Patient not found with ID: " + patientId));

        bill.setPatient(patient);

        attachOptionalReferences(bill, appointmentId, treatmentId);
        prepareBillDefaultsAndTotal(bill);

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

        attachOptionalReferences(existingBill, appointmentId, treatmentId);
        prepareBillDefaultsAndTotal(existingBill);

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

    private void attachOptionalReferences(Bill bill, Long appointmentId, Long treatmentId) {

        if (appointmentId != null && appointmentId > 0) {
            Appointment appointment = appointmentRepository.findById(appointmentId)
                    .orElseThrow(() -> new RuntimeException("Appointment not found with ID: " + appointmentId));
            bill.setAppointment(appointment);
        } else {
            bill.setAppointment(null);
        }

        if (treatmentId != null && treatmentId > 0) {
            Treatment treatment = treatmentRepository.findById(treatmentId)
                    .orElseThrow(() -> new RuntimeException("Treatment not found with ID: " + treatmentId));
            bill.setTreatment(treatment);
        } else {
            bill.setTreatment(null);
        }
    }

    private void prepareBillDefaultsAndTotal(Bill bill) {

        if (bill.getBillDate() == null) {
            bill.setBillDate(LocalDate.now());
        }

        if (bill.getPaymentStatus() == null || bill.getPaymentStatus().isBlank()) {
            bill.setPaymentStatus("UNPAID");
        }

        BigDecimal consultationFee = safeAmount(bill.getConsultationFee());
        BigDecimal medicineCharges = safeAmount(bill.getMedicineCharges());
        BigDecimal roomCharges = safeAmount(bill.getRoomCharges());
        BigDecimal otherCharges = safeAmount(bill.getOtherCharges());

        bill.setConsultationFee(consultationFee);
        bill.setMedicineCharges(medicineCharges);
        bill.setRoomCharges(roomCharges);
        bill.setOtherCharges(otherCharges);

        bill.setTotalAmount(
                consultationFee
                        .add(medicineCharges)
                        .add(roomCharges)
                        .add(otherCharges)
        );
    }

    private BigDecimal safeAmount(BigDecimal amount) {
        return amount == null ? BigDecimal.ZERO : amount;
    }
}