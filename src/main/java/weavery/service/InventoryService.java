package weavery.service;

import org.springframework.stereotype.Service;
import weavery.model.WarehouseInventory;
import weavery.repository.WarehouseInventoryRepository;

import java.util.Optional;

@Service
public class InventoryService {
    private final WarehouseInventoryRepository inventoryRepository;

    public InventoryService(WarehouseInventoryRepository inventoryRepository) {
        this.inventoryRepository = inventoryRepository;
    }

    public boolean isInStock(Integer variantId) {
        Optional<WarehouseInventory> inventory =
                inventoryRepository.findByProductVariant_ProductVariantId(variantId);

        if (inventory.isEmpty()) {
            return false;
        }

        return inventory.get().getQuantityAvailable() > 0;
    }

    public int getAvailableQuantity(Integer variantId) {
        Optional<WarehouseInventory> inventory =
                inventoryRepository.findByProductVariant_ProductVariantId(variantId);

        if (inventory.isEmpty()) {
            return 0;
        }

        return inventory.get().getQuantityAvailable();
    }

}
