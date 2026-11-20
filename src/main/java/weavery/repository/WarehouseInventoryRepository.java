package weavery.repository;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Lock;
import jakarta.persistence.LockModeType;
import weavery.model.ProductVariant;
import org.springframework.stereotype.Repository;
import weavery.model.WarehouseInventory;

import java.util.Optional;

@Repository
public interface WarehouseInventoryRepository extends JpaRepository<WarehouseInventory, Integer> {
    Optional<WarehouseInventory> findByProductVariant_ProductVariantId(Integer variantId);

    @Lock(LockModeType.PESSIMISTIC_WRITE)
    Optional<WarehouseInventory> findByProductVariant(ProductVariant productVariant);
}
