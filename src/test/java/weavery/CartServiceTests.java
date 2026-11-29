package weavery;

import org.junit.jupiter.api.Test;
import weavery.model.Cart;
import weavery.model.CartItems;
import weavery.model.Customer;
import weavery.model.ProductVariant;
import weavery.repository.CartItemsRepository;
import weavery.repository.CartRepository;
import weavery.service.CartService;
import weavery.service.InventoryService;

import java.util.Optional;

import static org.assertj.core.api.AssertionsForClassTypes.assertThat;
import static org.assertj.core.api.AssertionsForClassTypes.assertThatThrownBy;
import static org.mockito.Mockito.*;

public class CartServiceTests {

    private final CartRepository carts = mock(CartRepository.class);
    private final CartItemsRepository items = mock(CartItemsRepository.class);
    private final InventoryService inventory = mock(InventoryService.class);

    private final CartService service =
            new CartService(carts, items, inventory);

    @Test
    void zeroQuantityCannotBeAddedToCart() {
        Customer customer = new Customer();
        ProductVariant variant = new ProductVariant();

        assertThatThrownBy(() -> service.addToCart(customer, variant, 0))
                .isInstanceOf(IllegalArgumentException.class)
                .hasMessage("Quantity must be greater than zero.");

        verifyNoInteractions(carts, items, inventory);
    }

    @Test
    void quantityExceedingStockCannotBeAddedToCart() {
        Customer customer = new Customer();
        ProductVariant variant = new ProductVariant();

        when(inventory.getAvailableQuantity(variant.getProductVariantId()))
                .thenReturn(3);

        assertThatThrownBy(() -> service.addToCart(customer, variant, 4))
                .isInstanceOf(IllegalArgumentException.class)
                .hasMessage("Requested quantity exceeds available stock.");

        verifyNoInteractions(carts, items);
    }

    @Test
    void combinedCartQuantityCannotExceedStock() {
        Customer customer = new Customer();
        Cart cart = new Cart();
        ProductVariant variant = new ProductVariant();
        CartItems existingItem  = new CartItems();
        existingItem.setQuantity(3);


        when(inventory.getAvailableQuantity(variant.getProductVariantId()))
                .thenReturn(5);

        when(carts.findByCustomer(customer))
                .thenReturn(Optional.of(cart));

        when(items.findByCartAndProductVariant(cart, variant))
                .thenReturn(Optional.of(existingItem));

        assertThatThrownBy(() -> service.addToCart(customer, variant, 3))
                .isInstanceOf(IllegalArgumentException.class)
                .hasMessage("Total cart quantity exceeds available stock.");

        verify(items, never()).save(any(CartItems.class));
    }

    @Test
    void newItemIsAddedToCart() {
        Customer customer = new Customer();
        Cart cart = new Cart();
        ProductVariant variant = new ProductVariant();

        when(inventory.getAvailableQuantity(variant.getProductVariantId()))
                .thenReturn(5);
        when(carts.findByCustomer(customer))
                .thenReturn(Optional.of(cart));
        when(items.findByCartAndProductVariant(cart, variant))
                .thenReturn(Optional.empty());

        service.addToCart(customer, variant, 2);

        var captor = org.mockito.ArgumentCaptor.forClass(CartItems.class);
        verify(items).save(captor.capture());

        CartItems savedItem = captor.getValue();
        assertThat(savedItem.getCart()).isSameAs(cart);
        assertThat(savedItem.getProductVariant()).isSameAs(variant);
        assertThat(savedItem.getQuantity()).isEqualTo(2);
    }

    @Test
    void addingExistingItemIncreasesItsQuantity() {
        Customer customer = new Customer();
        Cart cart = new Cart();
        ProductVariant variant = new ProductVariant();
        CartItems existingItem = new CartItems();
        existingItem.setCart(cart);
        existingItem.setProductVariant(variant);
        existingItem.setQuantity(3);

        when(inventory.getAvailableQuantity(variant.getProductVariantId()))
                .thenReturn(5);
        when(carts.findByCustomer(customer))
                .thenReturn(Optional.of(cart));
        when(items.findByCartAndProductVariant(cart, variant))
                .thenReturn(Optional.of(existingItem));

        service.addToCart(customer, variant, 2);

        assertThat(existingItem.getQuantity()).isEqualTo(5);
        verify(items).save(existingItem);
    }

    @Test
    void itemOutsideCustomersCartCannotBeUpdated() {
        Customer customer = new Customer();
        Cart cart = new Cart();

        when(carts.findByCustomer(customer))
                .thenReturn(Optional.of(cart));
        when(items.findByCartAndCartItemId(cart, 99))
                .thenReturn(Optional.empty());

        assertThatThrownBy(() ->
                service.updateCartItemQuantity(customer, 99, 2))
                .isInstanceOf(IllegalArgumentException.class)
                .hasMessage("Cart item not found.");

        verify(items, never()).save(any(CartItems.class));
        verify(carts, never()).save(any(Cart.class));
        verifyNoInteractions(inventory);
    }

    @Test
    void itemInCustomersCartCanBeRemoved() {
        Customer customer = new Customer();
        Cart cart = new Cart();
        CartItems existingItem = new CartItems();
        existingItem.setCart(cart);
        existingItem.setQuantity(2);

        when(carts.findByCustomer(customer))
                .thenReturn(Optional.of(cart));
        when(items.findByCartAndCartItemId(cart, 10))
                .thenReturn(Optional.of(existingItem));

        service.removeCartItem(customer, 10);

        verify(items).delete(existingItem);
        verify(carts).save(cart);
    }
}
