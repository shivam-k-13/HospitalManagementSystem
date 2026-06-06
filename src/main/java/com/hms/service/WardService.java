package com.hms.service;

import com.hms.entity.Ward;

import java.util.List;
import java.util.Optional;

public interface WardService {

    List<Ward> getAllWards();

    Ward saveWard(Ward ward);

    Optional<Ward> getWardById(Long wardId);

    Ward updateWard(Long wardId, Ward ward);

    void deleteWard(Long wardId);

    long countWards();
}