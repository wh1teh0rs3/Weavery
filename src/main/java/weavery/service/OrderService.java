package weavery.service;


import org.springframework.http.HttpStatus;
import org.springframework.stereotype.Service;
import com.stripe.model.checkout.Session;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.web.server.ResponseStatusException;
import weavery.dto.CheckoutForm;
import weavery.model.*;
import weavery.repository.AddressesRepository;
import weavery.repository.CartItemsRepository;
import weavery.repository.WarehouseInventoryRepository;
import weavery.repository.OrderRepository;
import weavery.repository.OrderItemsRepository;

import java.math.BigDecimal;
import java.time.LocalDateTime;
import java.util.*;

@Service
public class OrderService {
    private final OrderRepository orderRepository;

    private final OrderItemsRepository orderItemsRepository;

    private final AddressesRepository addressesRepository;

    private final CartService cartService;

    private final InventoryService inventoryService;
    private final WarehouseInventoryRepository warehouseInventoryRepository;
    private final CartItemsRepository cartItemsRepository;

    public OrderService(OrderRepository orderRepository,
                        OrderItemsRepository orderItemsRepository,
                        AddressesRepository addressesRepository,
                        CartService cartService,
                        InventoryService inventoryService,
                        WarehouseInventoryRepository warehouseInventoryRepository,
                        CartItemsRepository cartItemsRepository){
        this.orderRepository = orderRepository;
        this.orderItemsRepository = orderItemsRepository;
        this.addressesRepository = addressesRepository;
        this.cartService = cartService;
        this.inventoryService = inventoryService;
        this.warehouseInventoryRepository = warehouseInventoryRepository;
        this.cartItemsRepository = cartItemsRepository;
    }

    // creates Pending Order
    // create and save shipping address after the loop.
    @Transactional
    public Order createPendingOrder(Customer customer,
                                    CheckoutForm checkoutForm){
        List<CartItems> cartItems = cartService.getCartItemsForCustomer(customer);
        if (cartItems.isEmpty()) {
            throw new IllegalArgumentException("Your cart is empty.");
        }

        BigDecimal total = BigDecimal.ZERO;

        for (CartItems item : cartItems) {
            Integer variantId = item.getProductVariant().getProductVariantId();
            int quantity = item.getQuantity();

            int availableStock = inventoryService.getAvailableQuantity(variantId);

            if (quantity < 1 || quantity > availableStock) {
                throw new IllegalArgumentException(
                        "Insufficient stock for " + item.getProductVariant().getProduct().getName() + "."
                );
            }

            BigDecimal currentPrice = item.getProductVariant().getProduct().getPrice();
            BigDecimal lineTotal = currentPrice.multiply(BigDecimal.valueOf(quantity));
            total = total.add(lineTotal);

        }
        Addresses address = new Addresses();
        address.setCustomerId(customer);
        address.setAddressLine1(checkoutForm.getAddressLine1());
        address.setAddressLine2(checkoutForm.getAddressLine2());
        address.setCity(checkoutForm.getCity());
        address.setState(checkoutForm.getState());
        address.setPostalCode(checkoutForm.getPostalCode());
        address.setCountry(checkoutForm.getCountry());

        address = addressesRepository.save(address);

        Order order = new Order();
        order.setCustomerId(customer);
        order.setAddressId(address);
        order.setOrderDate(LocalDateTime.now());
        order.setTotalAmount(total);
        order.setOrderStatus("PENDING_PAYMENT");

        order = orderRepository.save(order);

        for (CartItems item : cartItems) {
            OrderItems orderItem = new OrderItems();
            orderItem.setOrderId(order);
            orderItem.setProductVariant(item.getProductVariant());
            orderItem.setQuantity(item.getQuantity());
            orderItem.setPriceAtPurchase(
                    item.getProductVariant().getProduct().getPrice());

            orderItemsRepository.save(orderItem);
        }

        return order;
    }

    @Transactional
    public Order completePayment(Session session, String customerEmail) {
        Order order = orderRepository.findByStripeSessionId(session.getId())
                .orElseThrow(() -> new IllegalArgumentException("Order not found for this payment."));
        if (!order.getCustomerId().getEmail().equals(customerEmail)) {
            throw new IllegalArgumentException("This order belongs to a different account.");
        }
        if (!"payment".equals(session.getMode()) || !"complete".equals(session.getStatus())
                || !"paid".equals(session.getPaymentStatus()) || !"usd".equals(session.getCurrency())
                || !order.getOrderId().toString().equals(session.getClientReferenceId())
                || !Objects.equals(session.getAmountTotal(), order.getTotalAmount().movePointRight(2).longValueExact())) {
            throw new IllegalArgumentException("Payment has not been verified for this order.");
        }
        // The order lock and status check make refreshing the return page safe.
        if ("PAID".equals(order.getOrderStatus()) || "PAID_STOCK_ISSUE".equals(order.getOrderStatus())) {
            return order;
        }
        if (!"PENDING_PAYMENT".equals(order.getOrderStatus())) {
            throw new IllegalArgumentException("This order cannot be completed.");
        }
        List<OrderItems> items = orderItemsRepository.findByOrderId(order);
        if (items.isEmpty()) {
            throw new IllegalArgumentException("This order has no items. Contact the shop about your payment.");
        }
        items.sort(Comparator.comparing(item -> item.getProductVariant().getProductVariantId()));
        List<WarehouseInventory> inventories = new ArrayList<>();
        // Check every item before changing any stock, locking variants in a consistent order.
        for (OrderItems item : items) {
            WarehouseInventory inventory = warehouseInventoryRepository.findByProductVariant(item.getProductVariant())
                    .orElse(null);
            if (inventory == null || item.getQuantity() < 1 || inventory.getQuantityAvailable() < item.getQuantity()) {
                order.setOrderStatus("PAID_STOCK_ISSUE");
                return order;
            }
            inventories.add(inventory);
        }
        List<CartItems> cartItems = cartService.getCartItemsForCustomer(order.getCustomerId());
        for (int index = 0; index < items.size(); index++) {
            OrderItems purchased = items.get(index);
            WarehouseInventory inventory = inventories.get(index);
            inventory.setQuantityAvailable(inventory.getQuantityAvailable() - purchased.getQuantity());
            for (CartItems cartItem : cartItems) {
                if (cartItem.getProductVariant().getProductVariantId().equals(purchased.getProductVariant().getProductVariantId())) {
                    int remaining = cartItem.getQuantity() - purchased.getQuantity();
                    if (remaining <= 0) {
                        cartItemsRepository.delete(cartItem);
                    } else {
                        cartItem.setQuantity(remaining);
                    }
                    cartItem.getCart().setUpdatedAt(LocalDateTime.now());
                }
            }
        }
        order.setOrderStatus("PAID");
        return order;
    }


    public List<Order> getOrdersForCustomer(Customer customer){
        //sort by newest
        return orderRepository.findByCustomerIdOrderByOrderDateDesc(customer);
    }

    public Order getOrderForCustomer(Integer orderId, Customer customer){
        return orderRepository.findByOrderIdAndCustomerId(orderId, customer)
                .orElseThrow(() -> new ResponseStatusException
                        (HttpStatus.NOT_FOUND, "Order not found"));
    }

    public List<OrderItems> getOrderItems(Order order){
        return orderItemsRepository.findByOrderId(order);
    }

}

