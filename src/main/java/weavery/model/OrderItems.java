package weavery.model;

import jakarta.persistence.*;
import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.NotNull;

import java.math.BigDecimal;

@Entity
@Table(name = "OrderItems")
public class OrderItems {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name ="order_item_id")
    private Integer orderItemId;

    @ManyToOne
    @JoinColumn(name ="order_id")
    @NotNull
    private Order orderId;

    @ManyToOne
    @JoinColumn(name ="variant_id")
    @NotNull
    private ProductVariant productVariant;

    @Column(name ="quantity")
    @NotNull
    private Integer quantity;

    @Column(name ="price_at_purchase", precision = 10, scale = 2)
    @NotNull
    private BigDecimal priceAtPurchase;

    public Integer getOrderItemId() {
        return orderItemId;
    }

    public Order getOrderId() {
        return orderId;
    }

    public void setOrderId(Order orderId) {
        this.orderId = orderId;
    }

    public ProductVariant getProductVariant() {
        return productVariant;
    }

    public void setProductVariant(ProductVariant productVariant) {
        this.productVariant = productVariant;
    }

    public Integer getQuantity() {
        return quantity;
    }

    public void setQuantity(Integer quantity) {
        this.quantity = quantity;
    }

    public BigDecimal getPriceAtPurchase() {
        return priceAtPurchase;
    }

    public void setPriceAtPurchase(BigDecimal priceAtPurchase) {
        this.priceAtPurchase = priceAtPurchase;
    }
}
