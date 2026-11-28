package weavery.repository;

import org.springframework.data.domain.Page;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;
import weavery.model.Product;
import java.math.BigDecimal;


import org.springframework.data.domain.Pageable;

/* extends JpaRepository is  findAll(), findById(id),
save(product), deleteById(id), count() together */

@Repository
public interface ProductRepository
            extends JpaRepository<Product, Integer> {

    @Query("""
        SELECT p FROM Product p WHERE p.active = true
        AND p.categories.categoryName LIKE CONCAT(:department, ' - %')
        AND (:categoryId IS NULL OR p.categories.categoryId = :categoryId)
        AND LOWER(p.name) LIKE LOWER(CONCAT('%', :name, '%'))
        """)
    Page<Product> findDepartmentProducts(@Param("department") String department,
            @Param("categoryId") Integer categoryId, @Param("name") String name, Pageable pageable);

    Page<Product> findByActiveTrue(Pageable pageable);

    Page<Product> findByNameContainingIgnoreCaseAndActiveTrue(
            String productName, Pageable pageable);

    Page<Product> findByCategories_CategoryIdAndActiveTrue(
            Integer categoryId, Pageable pageable);

    Page<Product> findByCategories_CategoryIdAndNameContainingIgnoreCaseAndActiveTrue(
            Integer categoryId, String name, Pageable pageable);

    @Query("""
    SELECT p FROM Product p
    WHERE p.active = true
      AND LOWER(p.name) LIKE LOWER(CONCAT('%', :q, '%'))
      AND (:department = ''
           OR p.categories.categoryName LIKE CONCAT(:department, ' - %'))
      AND (:categoryId IS NULL OR p.categories.categoryId = :categoryId)
      AND (:minPrice IS NULL OR p.price >= :minPrice)
      AND (:maxPrice IS NULL OR p.price <= :maxPrice)
      AND (
          (:size = '' AND :color = '' AND :inStock = false)
          OR EXISTS (
              SELECT v.productVariantId FROM ProductVariant v
              WHERE v.product = p
                AND (:size = '' OR LOWER(v.size) = LOWER(:size))
                AND (:color = '' OR LOWER(v.color) = LOWER(:color))
                AND (
                    :inStock = false
                    OR EXISTS (
                        SELECT i.warehouseInventoryId
                        FROM WarehouseInventory i
                        WHERE i.productVariant = v
                          AND i.quantityAvailable > 0
                    )
                )
          )
      )
    """)
    Page<Product> filterProducts(
            @Param("q") String q,
            @Param("department") String department,
            @Param("categoryId") Integer categoryId,
            @Param("size") String size,
            @Param("color") String color,
            @Param("minPrice") BigDecimal minPrice,
            @Param("maxPrice") BigDecimal maxPrice,
            @Param("inStock") boolean inStock,
            Pageable pageable);
    
}
