package weavery.repository;

import org.springframework.data.domain.Page;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;
import weavery.model.Product;


import org.springframework.data.domain.Pageable;

/* extends JpaRepository is  findAll(), findById(id),
save(product), deleteById(id), count() together */

@Repository
public interface ProductRepository
            extends JpaRepository<Product, Integer> {

    Page<Product> findByActiveTrue(Pageable pageable);

    Page<Product> findByNameContainingIgnoreCaseAndActiveTrue(
            String productName, Pageable pageable);

    Page<Product> findByCategories_CategoryIdAndActiveTrue(
            Integer categoryId, Pageable pageable);

    Page<Product> findByCategories_CategoryIdAndNameContainingIgnoreCaseAndActiveTrue(
            Integer categoryId, String name, Pageable pageable);
    
}
