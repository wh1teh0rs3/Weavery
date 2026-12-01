package weavery.service;

import org.springframework.http.HttpStatus;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.web.server.ResponseStatusException;
import weavery.dto.AdminProductForm;
import weavery.dto.AdminVariantForm;
import weavery.model.*;
import weavery.repository.*;

import java.time.DayOfWeek;
import java.time.LocalDate;
import java.time.LocalDateTime;
import java.time.temporal.TemporalAdjusters;
import java.util.List;

@Service
public class AdminService {

    private final OrderRepository orderRepository;
    private final WarehouseInventoryRepository warehouseInventoryRepository;
    private final ProductRepository productRepository;
    private final CategoriesRepository categoriesRepository;
    private final ProductVariantRepository productVariantRepository;

    public AdminService(OrderRepository orderRepository,
                        WarehouseInventoryRepository warehouseInventoryRepository,
                        ProductRepository productRepository,
                        CategoriesRepository categoriesRepository,
                        ProductVariantRepository productVariantRepository){
        this.orderRepository = orderRepository;
        this.warehouseInventoryRepository = warehouseInventoryRepository;
        this.productRepository = productRepository;
        this.categoriesRepository = categoriesRepository;
        this.productVariantRepository = productVariantRepository;
    }

    public List<WarehouseInventory> getLowStockItems(){

        return warehouseInventoryRepository.findLowStockItems();
    }

    public List<Order> getPaidOrders(String period){
        if ("all".equals(period)) {
            return orderRepository.findByOrderStatus("PAID");
        }

        LocalDateTime end = LocalDateTime.now();
        LocalDate today = end.toLocalDate();

        LocalDateTime start = switch (period) {
            case "year" -> today.withDayOfYear(1).atStartOfDay();
            case "sixMonths" -> end.minusMonths(6);
            case "threeMonths" -> end.minusMonths(3);
            case "month" -> today.withDayOfMonth(1).atStartOfDay();
            case "week" -> today.with(TemporalAdjusters.previousOrSame(DayOfWeek.MONDAY)).atStartOfDay();
            case null, default -> throw new IllegalArgumentException("Invalid period");
        };

        return orderRepository.findByOrderStatusAndOrderDateGreaterThanEqualAndOrderDateLessThan("PAID", start, end);
    }

    public List<Product> getProducts(){
        return productRepository.findAll();
    }

    public List<Categories> getCategories(){
        return categoriesRepository.findAll();
    }

    public Product getProduct(Integer id){
        return productRepository.findById(id)
                .orElseThrow(() -> new ResponseStatusException
                (HttpStatus.NOT_FOUND, "Product not found"));
    }

    @Transactional
    public Product createProduct(AdminProductForm form){
        Product product = new Product();
        Categories category = categoriesRepository.findById(form.getCategoryId())
                .orElseThrow(() -> new IllegalArgumentException("Category not found"));

        product.setCategories(category);
        product.setName(form.getName());
        product.setImage(form.getImage());
        product.setDescription(form.getDescription());
        product.setPrice(form.getPrice());
        product.setActive(form.getActive());

        return productRepository.save(product);
    }

    @Transactional
    public Product updateProduct(Integer id, AdminProductForm form){
        Product product = getProduct(id);

        Categories category = categoriesRepository.findById(form.getCategoryId())
                .orElseThrow(() -> new IllegalArgumentException("Category not found"));

        product.setCategories(category);
        product.setName(form.getName());
        product.setImage(form.getImage());
        product.setDescription(form.getDescription());
        product.setPrice(form.getPrice());
        product.setActive(form.getActive());


        return productRepository.save(product);
    }

    @Transactional
    public void deactivateProduct(Integer id){
        Product product = getProduct(id);

        product.setActive(false);
        productRepository.save(product);
    }

    public List<WarehouseInventory> getProductInventory(Integer productId){
        Product product = getProduct(productId);

        return warehouseInventoryRepository
                .findByProductVariant_Product_ProductId(productId);
    }

    public ProductVariant getVariant(Integer productId, Integer variantId) {
        ProductVariant variant = productVariantRepository.findById(variantId)
                .orElseThrow(() -> new ResponseStatusException(
                        HttpStatus.NOT_FOUND, "Variant not found"));

        if (!variant.getProduct().getProductId().equals(productId)) {
            throw new ResponseStatusException(
                    HttpStatus.NOT_FOUND, "Variant not found");
        }

        return variant;
    }

    public WarehouseInventory getVariantInventory(ProductVariant variant) {
        return warehouseInventoryRepository
                .findByProductVariant_ProductVariantId(variant.getProductVariantId())
                .orElseThrow(() -> new ResponseStatusException(
                        HttpStatus.NOT_FOUND, "Inventory not found"));
    }

    @Transactional
    public void createVariant(Integer productId, AdminVariantForm form){
        Product product = getProduct(productId);

        if (productVariantRepository.existsBySku(form.getSku())){
            throw new IllegalArgumentException("SKU already exists");
        }
        ProductVariant productVariant = new ProductVariant();

        productVariant.setProduct(product);
        productVariant.setSize(form.getSize());
        productVariant.setColor(form.getColor());
        productVariant.setSku(form.getSku());
        productVariant = productVariantRepository.save(productVariant);

        WarehouseInventory inventory = new WarehouseInventory();
        inventory.setProductVariant(productVariant);
        inventory.setQuantityAvailable(form.getQuantityAvailable());
        inventory.setMinimumStock(form.getMinimumStock());
        warehouseInventoryRepository.save(inventory);
    }

    @Transactional
    public void updateVariant(Integer productId, Integer variantId,
                              AdminVariantForm form){
        ProductVariant variant = getVariant(productId, variantId);

        if(productVariantRepository.existsBySkuAndProductVariantIdNot(form.getSku(), variantId)){
            throw new IllegalArgumentException("duplicate SKU");
        }

        WarehouseInventory inventory = getVariantInventory(variant);

        variant.setSize(form.getSize());
        variant.setColor(form.getColor());
        variant.setSku(form.getSku());

        inventory.setQuantityAvailable(form.getQuantityAvailable());
        inventory.setMinimumStock(form.getMinimumStock());

        productVariantRepository.save(variant);
        warehouseInventoryRepository.save(inventory);
    }
    //report
    public List<WarehouseInventory> getInventoryReport() {
        return warehouseInventoryRepository.findLowStockItems();
    }
    
}

