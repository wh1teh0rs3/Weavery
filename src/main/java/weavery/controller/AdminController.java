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

//report
import org.openpdf.text.Document;
import org.openpdf.text.Paragraph;
import org.openpdf.text.pdf.PdfPTable;
import org.openpdf.text.pdf.PdfWriter;
import org.springframework.http.HttpHeaders;
import org.springframework.http.MediaType;
import org.springframework.http.ResponseEntity;

import java.io.ByteArrayOutputStream;
import java.time.ZonedDateTime;
import java.time.format.DateTimeFormatter;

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
    //report
    @GetMapping("/admin/reports/inventory")
    public String showInventoryReport(Model model) {
        model.addAttribute("inventoryItems", adminService.getInventoryReport());
        model.addAttribute("generatedAt", java.time.LocalDateTime.now());
        return "admin-inventory-report";
    }

    @GetMapping(
            value = "/admin/reports/inventory/pdf",
            produces = MediaType.APPLICATION_PDF_VALUE
    )
    public ResponseEntity<byte[]> downloadLowStockReport() {
        List<WarehouseInventory> inventoryItems =
                adminService.getInventoryReport();

        ByteArrayOutputStream output = new ByteArrayOutputStream();
        Document document = new Document();

        PdfWriter.getInstance(document, output);
        document.open();

        document.add(new Paragraph("Weavery Low Stock Report"));

        String generatedAt = ZonedDateTime.now().format(
                DateTimeFormatter.ofPattern("yyyy-MM-dd HH:mm:ss z"));

        document.add(new Paragraph("Generated on: " + generatedAt));
        document.add(new Paragraph(
                "Active product variants at or below their minimum stock."));
        document.add(new Paragraph(
                "Total low-stock variants: " + inventoryItems.size()));

        PdfPTable table = new PdfPTable(5);
        table.setWidthPercentage(100);
        table.setWidths(new float[]{3, 1, 2, 1, 1});
        table.setSpacingBefore(16);

        table.addCell("Product");
        table.addCell("Size");
        table.addCell("Color");
        table.addCell("Available");
        table.addCell("Minimum");
        table.setHeaderRows(1);

        for (WarehouseInventory inventory : inventoryItems) {
            ProductVariant variant = inventory.getProductVariant();

            table.addCell(variant.getProduct().getName());
            table.addCell(variant.getSize());
            table.addCell(variant.getColor());
            table.addCell(String.valueOf(inventory.getQuantityAvailable()));
            table.addCell(String.valueOf(inventory.getMinimumStock()));
        }

        if (inventoryItems.isEmpty()) {
            org.openpdf.text.pdf.PdfPCell emptyCell =
                    new org.openpdf.text.pdf.PdfPCell(
                            new org.openpdf.text.Phrase("No low-stock items found."));
            emptyCell.setColspan(5);
            table.addCell(emptyCell);
        }

        document.add(table);
        document.close();

        return ResponseEntity.ok()
                .header(
                        HttpHeaders.CONTENT_DISPOSITION,
                        "attachment; filename=\"weavery-low-stock-report.pdf\"")
                .contentType(MediaType.APPLICATION_PDF)
                .body(output.toByteArray());
    }

}
