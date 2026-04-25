package com.k99sharma.microservices101_product_service;

import lombok.extern.slf4j.Slf4j;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

@Slf4j
@RestController
@RequestMapping("/product")
public class ProductController {
    @GetMapping("/get-product")
    public String getProduct() {
        return "Product: Red Shirt (M-Size)";
    }
}
