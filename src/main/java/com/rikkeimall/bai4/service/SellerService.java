package com.rikkeimall.bai4.service;

import com.rikkeimall.bai4.dto.SellerRegisterForm;
import org.springframework.stereotype.Service;

import java.util.ArrayList;
import java.util.Collections;
import java.util.List;

@Service
public class SellerService {

    private final List<SellerRegisterForm> sellers = new ArrayList<>();

    public void saveSeller(SellerRegisterForm form) {
        sellers.add(form);
    }

    public List<SellerRegisterForm> findAll() {
        return Collections.unmodifiableList(sellers);
    }
}
