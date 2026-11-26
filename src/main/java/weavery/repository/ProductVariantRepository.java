package weavery.repository;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;
import weavery.model.Product;
import weavery.model.ProductVariant;

import java.util.List;

@Repository
public interface ProductVariantRepository
            extends JpaRepository<ProductVariant, Integer> {

    List<ProductVariant> findByProduct_ProductId(Integer productId);

    boolean existsBySku(String sku);

    boolean existsBySkuAndProductVariantIdNot(String sku, Integer variantId);

}
