package weavery.service;

import org.springframework.data.domain.Page;
import org.springframework.stereotype.Service;
import weavery.model.Categories;
import weavery.model.Product;

import org.springframework.data.domain.Pageable;
import weavery.model.ProductVariant;
import weavery.repository.CategoriesRepository;
import weavery.repository.ProductRepository;
import weavery.repository.ProductVariantRepository;

import java.math.BigDecimal;
import java.util.List;
import java.util.Optional;

@Service
public class ProductService {

    public Page<Product> getDepartmentProducts(String department, Integer categoryId,
                                               String name, Pageable pageable) {
        return productRepository.findDepartmentProducts(department, categoryId, name, pageable);
    }

    private final ProductRepository productRepository;
    private final ProductVariantRepository productVariantRepository;
    private final CategoriesRepository categoriesRepository;


    public ProductService(ProductRepository productRepository, ProductVariantRepository productVariantRepository,
                          CategoriesRepository categoriesRepository) {
        this.productRepository = productRepository;
        this.productVariantRepository = productVariantRepository;
        this.categoriesRepository = categoriesRepository;
    }

    public Page<Product> getActiveProducts(Pageable pageable) {
        return productRepository.findByActiveTrue(pageable);
    }

    public Page<Product> searchProducts(String productName, Pageable pageable){
        return productRepository.findByNameContainingIgnoreCaseAndActiveTrue(productName, pageable);
    }

    public Page<Product> getProductsByCategory(Integer categoryId, Pageable pageable){
        return productRepository.findByCategories_CategoryIdAndActiveTrue(categoryId, pageable);
    }

    public Optional<Product> getProductById(Integer productId) {
        return productRepository.findById(productId);
    }

    public List<ProductVariant> findByProductAndProductId(Integer productId) {
        return productVariantRepository.findByProduct_ProductId(productId);
    }

    public List<ProductVariant> getProductVariants(Integer productId) {
        return productVariantRepository.findByProduct_ProductId(productId);
    }

    public Optional<ProductVariant> getVariantById(Integer variantId){
        return productVariantRepository.findById(variantId);
    }

    public List<Categories> getCategories(){
        return categoriesRepository.findAll();
    }

    public Page<Product> searchProductsByCategory(
            Integer categoryId, String name, Pageable pageable) {
        return productRepository
                .findByCategories_CategoryIdAndNameContainingIgnoreCaseAndActiveTrue(
                        categoryId, name, pageable);
    }

    public Page<Product> filterProducts(String q, String department,Integer categoryId,
                                        String size, String color,
                                        BigDecimal minPrice, BigDecimal maxPrice,
                                        boolean inStock, Pageable pageable){
        return productRepository.filterProducts(q, department, categoryId, size,
                color, minPrice, maxPrice, inStock, pageable);
    }

    public List<String> getAvailableSizes(){
        return productVariantRepository.findAvailableSizes();
    }

    public List<String> getAvailableColors(){
        return productVariantRepository.findAvailableColors();
    }
}
