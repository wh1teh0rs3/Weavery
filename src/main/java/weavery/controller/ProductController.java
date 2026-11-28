package weavery.controller;

import org.springframework.data.domain.Page;
import org.springframework.data.domain.Sort;
import org.springframework.http.HttpStatus;
import org.springframework.security.core.Authentication;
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

import java.math.BigDecimal;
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

    @GetMapping("/")
    public String home() {
        return "redirect:/products";
    }

    @GetMapping("/products")
    public String showProducts(Model model, Authentication authentication,
                               @RequestParam(defaultValue = "") String q,
                               @RequestParam(required = false) Integer categoryId,
                               @RequestParam(defaultValue = "") String department,
                               @RequestParam(defaultValue = "0") int page,
                               @RequestParam(defaultValue = "") String size,
                               @RequestParam(defaultValue = "") String color,
                               @RequestParam(required = false) BigDecimal minPrice,
                               @RequestParam(required = false) BigDecimal maxPrice,
                               @RequestParam(defaultValue = "false") boolean inStock,
                               @RequestParam(defaultValue = "default") String sort){
        Sort ordering = switch (sort) {
            case "default" -> Sort.by("productId").ascending();
            case "priceAsc" -> Sort.by("price").ascending()
                    .and(Sort.by("productId").ascending());
            case "priceDesc" -> Sort.by("price").descending()
                    .and(Sort.by("productId").ascending());
            default -> throw new ResponseStatusException(
                    HttpStatus.BAD_REQUEST, "Invalid sort");
        };

        Pageable pageable = PageRequest.of(Math.max(page, 0), 20, ordering);
        q = q.trim();
        size = size.trim();
        color = color.trim();

        if ((minPrice != null && minPrice.signum() < 0)
                || (maxPrice != null && maxPrice.signum() < 0)
                || (minPrice != null && maxPrice != null
                && minPrice.compareTo(maxPrice) > 0)) {
            throw new ResponseStatusException(
                    HttpStatus.BAD_REQUEST, "Invalid price range");
        }

        if (!department.isEmpty()
                && !department.equals("Men")
                && !department.equals("Women")) {
            throw new ResponseStatusException(
                    HttpStatus.BAD_REQUEST, "Invalid department");
        }

        Page<Product> products = productService.filterProducts(
                q, department, categoryId, size, color,
                minPrice, maxPrice, inStock, pageable);

        model.addAttribute("products", products);
        model.addAttribute("q", q);
        model.addAttribute("categories", productService.getCategories());
        model.addAttribute("department", department);
        model.addAttribute("categoryId", categoryId);
        model.addAttribute("sizes", productService.getAvailableSizes());
        model.addAttribute("colors", productService.getAvailableColors());
        model.addAttribute("size", size);
        model.addAttribute("color", color);
        model.addAttribute("minPrice", minPrice);
        model.addAttribute("maxPrice", maxPrice);
        model.addAttribute("inStock", inStock);
        model.addAttribute("sort", sort);

        return "products";
    }

    @GetMapping("/products/{id}")
    public String showProductDetail(@PathVariable Integer id, Model model, Authentication authentication) {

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
