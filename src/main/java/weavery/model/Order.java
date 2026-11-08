package weavery.model;

import jakarta.annotation.Nullable;
import jakarta.persistence.*;
import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.NotNull;

import java.math.BigDecimal;
import java.time.LocalDateTime;

@Entity
@Table(name = "Order")
public class Order {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "order_id")
    private Integer orderId;

    @ManyToOne
    @JoinColumn(name = "customer_id")
    @NotNull
    private Customer customerId;

    @ManyToOne
    @JoinColumn(name = "address_id")
    @NotNull
    private Addresses addressId;

    @Column(name = "order_date")
    @NotNull
    private LocalDateTime orderDate;

    @Column(name = "total_amount", precision = 10, scale = 2)
    @NotNull
    private BigDecimal totalAmount;

    @Column(name = "order_status", length = 30)
    @NotBlank
    private String orderStatus;

    @Column(name = "tracking_number", length = 100)
    @Nullable
    private String trackingNumber;

    @Column(name = "stripe_session_id", length = 255)
    @Nullable
    private String stripeSessionId;

    public Integer getOrderId() {
        return orderId;
    }

    public Customer getCustomerId() {
        return customerId;
    }

    public void setCustomerId(Customer customerId) {
        this.customerId = customerId;
    }

    public Addresses getAddressId() {
        return addressId;
    }

    public void setAddressId(Addresses addressId) {
        this.addressId = addressId;
    }

    public LocalDateTime getOrderDate() {
        return orderDate;
    }

    public void setOrderDate(LocalDateTime orderDate) {
        this.orderDate = orderDate;
    }

    public BigDecimal getTotalAmount() {
        return totalAmount;
    }

    public void setTotalAmount(BigDecimal totalAmount) {
        this.totalAmount = totalAmount;
    }

    public String getOrderStatus() {
        return orderStatus;
    }

    public void setOrderStatus(String orderStatus) {
        this.orderStatus = orderStatus;
    }

    @Nullable
    public String getTrackingNumber() {
        return trackingNumber;
    }

    public void setTrackingNumber(@Nullable String trackingNumber) {
        this.trackingNumber = trackingNumber;
    }

    @Nullable
    public String getStripeSessionId() {
        return stripeSessionId;
    }

    public void setStripeSessionId(@Nullable String stripeSessionId) {
        this.stripeSessionId = stripeSessionId;
    }
}
