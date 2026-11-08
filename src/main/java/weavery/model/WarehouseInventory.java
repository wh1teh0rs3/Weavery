package weavery.model;


import jakarta.annotation.Nullable;
import jakarta.persistence.*;
import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.NotNull;

@Entity
@Table(name = "WarehouseInventory")
public class WarehouseInventory {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "inventory_id")
    private Integer warehouseInventoryId;

    @OneToOne
    @JoinColumn(name = "variant_id")
    @NotNull
    private ProductVariant productVariant;

    @Column(name = "quantity_available")
    @NotNull
    private Integer quantityAvailable;

    @Column(name = "minimum_stock")
    @NotNull
    private Integer minimumStock;

    public Integer getWarehouseInventoryId() {
        return warehouseInventoryId;
    }

    public ProductVariant getProductVariant() {
        return productVariant;
    }

    public void setProductVariant(ProductVariant productVariant) {
        this.productVariant = productVariant;
    }

    public Integer getQuantityAvailable() {
        return quantityAvailable;
    }

    public void setQuantityAvailable(Integer quantityAvailable) {
        this.quantityAvailable = quantityAvailable;
    }

    public Integer getMinimumStock() {
        return minimumStock;
    }

    public void setMinimumStock(Integer minimumStock) {
        this.minimumStock = minimumStock;
    }
}
