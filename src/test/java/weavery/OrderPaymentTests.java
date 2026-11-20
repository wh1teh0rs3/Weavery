package weavery;

import com.stripe.model.checkout.Session;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;
import org.springframework.test.util.ReflectionTestUtils;
import weavery.model.*;
import weavery.repository.*;
import weavery.service.*;

import java.math.BigDecimal;
import java.time.LocalDateTime;
import java.util.ArrayList;
import java.util.List;
import java.util.Optional;

import static org.assertj.core.api.Assertions.*;
import static org.mockito.Mockito.*;

class OrderPaymentTests {
    private final OrderRepository orders = mock(OrderRepository.class);
    private final OrderItemsRepository items = mock(OrderItemsRepository.class);
    private final WarehouseInventoryRepository inventoryRepository = mock(WarehouseInventoryRepository.class);
    private final CartItemsRepository cartItemsRepository = mock(CartItemsRepository.class);
    private final CartService cartService = mock(CartService.class);
    private final OrderService service = new OrderService(orders, items, mock(AddressesRepository.class),
            cartService, mock(InventoryService.class), inventoryRepository, cartItemsRepository);
    private Order order;
    private Session session;
    private WarehouseInventory inventory;
    private CartItems cartItem;

    @BeforeEach
    void preparePayment() {
        Customer customer = new Customer(); customer.setEmail("buyer@example.com");
        order = new Order(); ReflectionTestUtils.setField(order, "orderId", 1);
        order.setCustomerId(customer); order.setStripeSessionId("cs_test_order");
        order.setTotalAmount(new BigDecimal("39.98")); order.setOrderStatus("PENDING_PAYMENT");
        ProductVariant variant = new ProductVariant(); ReflectionTestUtils.setField(variant, "productVariantId", 4);
        OrderItems item = new OrderItems(); item.setProductVariant(variant); item.setQuantity(2);
        item.setPriceAtPurchase(new BigDecimal("19.99"));
        inventory = new WarehouseInventory(); inventory.setQuantityAvailable(10);
        Cart cart = new Cart(); cart.setCustomer(customer); cart.setUpdatedAt(LocalDateTime.now());
        cartItem = new CartItems(); cartItem.setCart(cart); cartItem.setProductVariant(variant); cartItem.setQuantity(2);
        session = new Session(); session.setId("cs_test_order"); session.setClientReferenceId("1");
        session.setMode("payment"); session.setStatus("complete"); session.setPaymentStatus("paid");
        session.setCurrency("usd"); session.setAmountTotal(3998L);
        when(orders.findByStripeSessionId(session.getId())).thenReturn(Optional.of(order));
        when(items.findByOrderId(order)).thenReturn(new ArrayList<>(List.of(item)));
        when(inventoryRepository.findByProductVariant(variant)).thenReturn(Optional.of(inventory));
        when(cartService.getCartItemsForCustomer(customer)).thenReturn(List.of(cartItem));
    }

    @Test
    void confirmedPaymentUpdatesStockAndRemovesPurchasedItemsOnce() {
        service.completePayment(session, "buyer@example.com");
        service.completePayment(session, "buyer@example.com");
        assertThat(order.getOrderStatus()).isEqualTo("PAID");
        assertThat(inventory.getQuantityAvailable()).isEqualTo(8);
        verify(cartItemsRepository, times(1)).delete(cartItem);
    }

    @Test
    void quantitiesAddedDuringCheckoutStayInTheCart() {
        cartItem.setQuantity(5);
        service.completePayment(session, "buyer@example.com");
        assertThat(cartItem.getQuantity()).isEqualTo(3);
        verify(cartItemsRepository, never()).delete(any());
    }

    @Test
    void anotherAccountCannotCompleteTheOrder() {
        assertThatThrownBy(() -> service.completePayment(session, "other@example.com"))
                .isInstanceOf(IllegalArgumentException.class);
        assertThat(order.getOrderStatus()).isEqualTo("PENDING_PAYMENT");
        verifyNoInteractions(inventoryRepository, cartItemsRepository);
    }

    @Test
    void unpaidSessionCannotCompleteTheOrder() {
        session.setPaymentStatus("unpaid");
        assertThatThrownBy(() -> service.completePayment(session, "buyer@example.com"))
                .isInstanceOf(IllegalArgumentException.class);
        verifyNoInteractions(inventoryRepository, cartItemsRepository);
    }

    @Test
    void alteredAmountCannotCompleteTheOrder() {
        session.setAmountTotal(1L);
        assertThatThrownBy(() -> service.completePayment(session, "buyer@example.com"))
                .isInstanceOf(IllegalArgumentException.class);
        verifyNoInteractions(inventoryRepository, cartItemsRepository);
    }

    @Test
    void insufficientStockRecordsThePaidProblemWithoutNegativeInventory() {
        inventory.setQuantityAvailable(1);
        service.completePayment(session, "buyer@example.com");
        assertThat(order.getOrderStatus()).isEqualTo("PAID_STOCK_ISSUE");
        assertThat(inventory.getQuantityAvailable()).isEqualTo(1);
        verifyNoInteractions(cartItemsRepository);
    }
}
