package com.hms.service.impl;

import com.hms.entity.Ward;
import com.hms.repository.WardRepository;
import com.hms.service.WardService;
import org.springframework.stereotype.Service;

import java.util.Comparator;
import java.util.List;
import java.util.Optional;

@Service
public class WardServiceImpl implements WardService {

    private final WardRepository wardRepository;

    public WardServiceImpl(WardRepository wardRepository) {
        this.wardRepository = wardRepository;
    }

    @Override
    public List<Ward> getAllWards() {
        return wardRepository.findAll()
                .stream()
                .sorted(Comparator.comparing(Ward::getWardId).reversed())
                .toList();
    }

    @Override
    public Ward saveWard(Ward ward) {

        if (ward.getStatus() == null || ward.getStatus().isBlank()) {
            ward.setStatus("ACTIVE");
        }

        return wardRepository.save(ward);
    }

    @Override
    public Optional<Ward> getWardById(Long wardId) {
        return wardRepository.findById(wardId);
    }

    @Override
    public Ward updateWard(Long wardId, Ward updatedWard) {

        Ward existingWard = wardRepository.findById(wardId)
                .orElseThrow(() -> new RuntimeException("Ward not found with ID: " + wardId));

        existingWard.setWardName(updatedWard.getWardName());
        existingWard.setWardType(updatedWard.getWardType());
        existingWard.setCapacity(updatedWard.getCapacity());
        existingWard.setStatus(updatedWard.getStatus());
        existingWard.setDescription(updatedWard.getDescription());

        return wardRepository.save(existingWard);
    }

    @Override
    public void deleteWard(Long wardId) {
        wardRepository.deleteById(wardId);
    }

    @Override
    public long countWards() {
        return wardRepository.count();
    }
}