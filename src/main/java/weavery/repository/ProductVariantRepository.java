package weavery.repository;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;
import weavery.model.ProductVariant;
import org.springframework.data.jpa.repository.Query;

import java.util.List;

@Repository
public interface ProductVariantRepository
            extends JpaRepository<ProductVariant, Integer> {

    List<ProductVariant> findByProduct_ProductId(Integer productId);

    boolean existsBySku(String sku);

    boolean existsBySkuAndProductVariantIdNot(String sku, Integer variantId);

    @Query("""
    SELECT DISTINCT v.size FROM ProductVariant v
    WHERE v.product.active = true
    ORDER BY v.size
    """)
    List<String> findAvailableSizes();

    @Query("""
    SELECT DISTINCT v.color FROM ProductVariant v
    WHERE v.product.active = true
    ORDER BY v.color
    """)
    List<String> findAvailableColors();

}
