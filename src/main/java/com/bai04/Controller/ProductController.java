package com.bai04.Controller;

import com.bai04.Model.Entiy.Product;
import com.bai04.Model.Service.ProductService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;

import java.util.List;

@Controller
@RequestMapping("/productlist")
public class ProductController {
    @Autowired
    private ProductService productService;

    @GetMapping
    public String getProducts(Model model, @RequestParam(name = "searchProductName", required = false) String searchProductName){
        List<Product> products = productService.searchProductName(searchProductName);
        model.addAttribute("products", products);
        model.addAttribute("searchProductName", searchProductName);
        return "productlist";
    }
}
