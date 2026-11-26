package weavery.controller;

import jakarta.validation.Valid;
import org.springframework.http.HttpStatus;
import org.springframework.ui.Model;
import org.springframework.stereotype.Controller;
import org.springframework.validation.BindingResult;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.server.ResponseStatusException;
import weavery.dto.AdminProductForm;
import weavery.dto.AdminVariantForm;
import weavery.model.Order;
import weavery.model.Product;
import weavery.model.ProductVariant;
import weavery.model.WarehouseInventory;
import weavery.service.AdminService;

import java.math.BigDecimal;
import java.util.List;

@Controller
public class AdminController {

    private final AdminService adminService;

    public AdminController(AdminService adminService) {
        this.adminService = adminService;
    }

    @GetMapping("/admin")
    public String showDashboard(@RequestParam(defaultValue = "all") String period,
                                Model model){

        List<Order> paidOrders;
        try {
            paidOrders = adminService.getPaidOrders(period);
        } catch (IllegalArgumentException e) {
            throw new ResponseStatusException(
                    HttpStatus.BAD_REQUEST, "Invalid period");
        }

        BigDecimal revenue = BigDecimal.ZERO;

        for (Order order : paidOrders) {
            revenue = revenue.add(order.getTotalAmount());
        }

        List<WarehouseInventory> lowStockItems = adminService.getLowStockItems();

        model.addAttribute("period", period);
        model.addAttribute("totalRevenue", revenue);
        model.addAttribute("totalOrders", paidOrders.size());
        model.addAttribute("lowStockCount", lowStockItems.size());
        model.addAttribute("lowStockItems", lowStockItems);

        return "admin-dashboard";
    }

    @GetMapping("/admin/products")
    public String showProducts(Model model){
        List<Product> products= adminService.getProducts();

        model.addAttribute("products", products);

        return "admin-products";
    }

    @GetMapping("/admin/products/new")
    public String newProduct(Model model){

        model.addAttribute("productForm", new AdminProductForm());
        model.addAttribute("categories", adminService.getCategories());

        return "admin-product-form";
    }

    @PostMapping("/admin/products/new")
    public String postNewProduct(@Valid @ModelAttribute("productForm") AdminProductForm form,
                                 BindingResult bindingResult,
                                 Model model){
        if(bindingResult.hasErrors()){
            model.addAttribute("categories", adminService.getCategories());
            return "admin-product-form";
        }

        try{
            adminService.createProduct(form);
            return "redirect:/admin/products";
        }catch (IllegalArgumentException e){
            model.addAttribute("errorMessage", e.getMessage());
            model.addAttribute("categories", adminService.getCategories());
            return "admin-product-form";
        }


    }

    @GetMapping("/admin/products/{id}/edit")
    public String editProduct(@PathVariable("id") Integer id,
                              Model model){
        Product product = adminService.getProduct(id);

        AdminProductForm form = new AdminProductForm();

        form.setCategoryId(product.getCategories().getCategoryId());
        form.setName(product.getName());
        form.setDescription(product.getDescription());
        form.setPrice(product.getPrice());
        form.setImage(product.getImage());
        form.setActive(product.getActive());

        model.addAttribute("productForm", form);
        model.addAttribute("categories", adminService.getCategories());
        model.addAttribute("productId", id);

        return "admin-product-form";
    }

    @PostMapping("/admin/products/{id}/edit")
    public String postEditProduct(@PathVariable("id") Integer id,
                                  @Valid @ModelAttribute("productForm") AdminProductForm form,
                                  BindingResult bindingResult,
                                  Model model){
        if (bindingResult.hasErrors()) {
            model.addAttribute("categories", adminService.getCategories());
            model.addAttribute("productId", id);
            return "admin-product-form";
        }

        try {
            adminService.updateProduct(id, form);
        } catch (IllegalArgumentException e) {
            model.addAttribute("errorMessage", e.getMessage());
            model.addAttribute("categories", adminService.getCategories());
            model.addAttribute("productId", id);
            return "admin-product-form";
        }

        return "redirect:/admin/products";


    }

    @PostMapping("/admin/products/{id}/delete")
    public String deleteProduct(@PathVariable("id") Integer id){
        adminService.deactivateProduct(id);

        return "redirect:/admin/products";
    }

    @GetMapping("/admin/products/{productId}/variants")
    public String listVariants(@PathVariable("productId") Integer productId, Model model) {
        model.addAttribute("product", adminService.getProduct(productId));
        model.addAttribute("inventoryItems", adminService.getProductInventory(productId));
        return "admin-variants";
    }

    @GetMapping("/admin/products/{productId}/variants/new")
    public String showCreateVariantForm(@PathVariable("productId") Integer productId, Model model) {
        model.addAttribute("product", adminService.getProduct(productId));
        model.addAttribute("variantForm", new AdminVariantForm());
        return "admin-variant-form";
    }

    @PostMapping("/admin/products/{productId}/variants/new")
    public String createVariant(@PathVariable("productId") Integer productId,
                                @Valid @ModelAttribute("variantForm") AdminVariantForm form,
                                BindingResult bindingResult,
                                Model model) {
        if (bindingResult.hasErrors()) {
            model.addAttribute("product", adminService.getProduct(productId));
            return "admin-variant-form";
        }

        try {
            adminService.createVariant(productId, form);
        } catch (IllegalArgumentException e) {
            model.addAttribute("errorMessage", e.getMessage());
            model.addAttribute("product", adminService.getProduct(productId));
            return "admin-variant-form";
        }

        return "redirect:/admin/products/" + productId + "/variants";
    }

    @GetMapping("/admin/products/{productId}/variants/{variantId}/edit")
    public String showEditVariantForm(@PathVariable("productId") Integer productId,
                                      @PathVariable("variantId") Integer variantId,
                                      Model model) {
        ProductVariant variant = adminService.getVariant(productId, variantId);
        WarehouseInventory inventory = adminService.getVariantInventory(variant);

        AdminVariantForm form = new AdminVariantForm();
        form.setSize(variant.getSize());
        form.setColor(variant.getColor());
        form.setSku(variant.getSku());
        form.setQuantityAvailable(inventory.getQuantityAvailable());
        form.setMinimumStock(inventory.getMinimumStock());

        model.addAttribute("product", adminService.getProduct(productId));
        model.addAttribute("variantForm", form);
        model.addAttribute("variantId", variantId);

        return "admin-variant-form";
    }

    @PostMapping("/admin/products/{productId}/variants/{variantId}/edit")
    public String updateVariant(@PathVariable("productId") Integer productId,
                                @PathVariable("variantId") Integer variantId,
                                @Valid @ModelAttribute("variantForm") AdminVariantForm form,
                                BindingResult bindingResult,
                                Model model) {
        if (bindingResult.hasErrors()) {
            model.addAttribute("product", adminService.getProduct(productId));
            model.addAttribute("variantId", variantId);
            return "admin-variant-form";
        }

        try {
            adminService.updateVariant(productId, variantId, form);
        } catch (IllegalArgumentException e) {
            model.addAttribute("errorMessage", e.getMessage());
            model.addAttribute("product", adminService.getProduct(productId));
            model.addAttribute("variantId", variantId);
            return "admin-variant-form";
        }

        return "redirect:/admin/products/" + productId + "/variants";
    }

}
