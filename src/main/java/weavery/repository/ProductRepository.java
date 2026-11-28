package weavery.repository;

import org.springframework.data.domain.Page;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;
import weavery.model.Product;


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
    
}
