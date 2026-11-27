package weavery.controller;

import org.springframework.data.domain.Page;
import org.springframework.data.domain.Sort;
import org.springframework.http.HttpStatus;
import org.springframework.ui.Model;
import org.springframework.data.domain.PageRequest;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.server.ResponseStatusException;
import weavery.model.Product;
import weavery.model.ProductVariant;
import weavery.service.InventoryService;
import weavery.service.ProductService;

import org.springframework.data.domain.Pageable;

import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.Optional;


@Controller
public class ProductController {

    private final ProductService productService;
    private final InventoryService inventoryService;

    public ProductController(ProductService productService, InventoryService inventoryService) {
        this.productService  = productService ;
        this.inventoryService = inventoryService;
    }

    @GetMapping("/products")
    public String showProducts(Model model,
                               @RequestParam(defaultValue = "") String q,
                               @RequestParam(required = false) Integer categoryId,
                               @RequestParam(defaultValue = "0") int page){
        Pageable pageable = PageRequest.of(
                Math.max(page, 0), 20, Sort.by("productId").ascending());
        q = q.trim();
        Page<Product> products;

        if (categoryId == null) {
            if (q.isBlank()) {
                products = productService.getActiveProducts(pageable);
            } else {
                products = productService.searchProducts(q, pageable);
            }
        } else {
            if (q.isBlank()) {
                products = productService.getProductsByCategory(categoryId, pageable);
            } else {
                products = productService.searchProductsByCategory(categoryId, q, pageable);
            }
        }

        model.addAttribute("products", products);
        model.addAttribute("q", q);
        model.addAttribute("categories", productService.getCategories());
        model.addAttribute("categoryId", categoryId);

        return "products";
    }

    @GetMapping("/products/{id}")
    public String showProductDetail(@PathVariable Integer id, Model model) {

        Optional<Product> product = productService.getProductById(id);

        if (product.isEmpty() || !Boolean.TRUE.equals(product.get().getActive())) {
            throw new ResponseStatusException(HttpStatus.NOT_FOUND);
        }

        List<ProductVariant> variants = productService.getProductVariants(id);

        Map<Integer, Boolean> stockStatus = new HashMap<>();

        for (ProductVariant variant : variants) {
            Integer variantId = variant.getProductVariantId();

            boolean inStock = inventoryService.isInStock(variantId);

            stockStatus.put(variantId, inStock);
        }

        model.addAttribute("product", product.get());
        model.addAttribute("variants", variants);
        model.addAttribute("stockStatus", stockStatus);

        return "product-details";
    }

}
