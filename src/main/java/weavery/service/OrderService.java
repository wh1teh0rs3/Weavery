package weavery.service;


import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import weavery.dto.CheckoutForm;
import weavery.model.*;
import weavery.repository.AddressesRepository;
import weavery.repository.CustomerRepository;
import weavery.repository.OrderRepository;
import weavery.repository.OrderItemsRepository;

import java.math.BigDecimal;
import java.time.LocalDateTime;
import java.util.List;

@Service
public class OrderService {
    private final OrderRepository orderRepository;

    private final OrderItemsRepository orderItemsRepository;

    private final AddressesRepository addressesRepository;

    private final CartService cartService;

    private final InventoryService inventoryService;

    public OrderService(OrderRepository orderRepository,
                        OrderItemsRepository orderItemsRepository,
                        AddressesRepository addressesRepository,
                        CartService cartService,
                        InventoryService inventoryService){
        this.orderRepository = orderRepository;
        this.orderItemsRepository = orderItemsRepository;
        this.addressesRepository = addressesRepository;
        this.cartService = cartService;
        this.inventoryService = inventoryService;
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




}

