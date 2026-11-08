package weavery.repository;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;
import weavery.model.WarehouseInventory;

import java.util.Optional;

@Repository
public interface WarehouseInventoryRepository extends JpaRepository<WarehouseInventory, Integer> {
    Optional<WarehouseInventory> findByProductVariant_ProductVariantId(Integer variantId);
}
