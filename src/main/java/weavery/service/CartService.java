package weavery.service;

import org.springframework.stereotype.Service;
import weavery.model.Cart;
import weavery.model.Customer;
import weavery.repository.CartRepository;
import java.time.LocalDateTime;
import weavery.repository.CartItemsRepository;
import weavery.model.CartItems;
import weavery.model.ProductVariant;
import org.springframework.transaction.annotation.Transactional;

import java.util.Collections;
import java.util.List;
import java.util.Optional;

@Service
public class CartService {

    private final CartRepository cartRepository;

    private final CartItemsRepository cartItemsRepository;

    private final InventoryService inventoryService;

    public CartService(CartRepository cartRepository,
                       CartItemsRepository cartItemsRepository,
                       InventoryService inventoryService) {
        this.cartRepository = cartRepository;
        this.cartItemsRepository = cartItemsRepository;
        this.inventoryService = inventoryService;
    }

    public Optional<Cart> findCartByCustomer(Customer customer){
        return cartRepository.findByCustomer(customer);
    }

    //creates cart
    private Cart createCart(Customer customer) {
        Cart cart = new Cart();
        LocalDateTime now = LocalDateTime.now();

        cart.setCustomer(customer);
        cart.setCreatedAt(now);
        cart.setUpdatedAt(now);

        return cartRepository.save(cart);
    }

    // returns the existing cart when the Optional contains one.
    // If it’s empty, it calls createCart(customer).
    public Cart getOrCreateCart(Customer customer) {
        return findCartByCustomer(customer)
                .orElseGet(() -> createCart(customer));
    }

    //This builds the item in memory. The add-to-cart method will decide whether to
    // build a new item or update an existing one, then save the result.
    private CartItems createCartItem(Cart cart, ProductVariant productVariant, int quantity) {
        CartItems item = new CartItems();
        item.setCart(cart);
        item.setProductVariant(productVariant);
        item.setQuantity(quantity);
        return item;
    }

    // rejects zero or negative quantities
    @Transactional
    public void addToCart(Customer customer, ProductVariant productVariant, int quantity) {
        if (quantity <= 0) {
            throw new IllegalArgumentException("Quantity must be greater than zero.");
        }

        int availableQuantity = inventoryService.getAvailableQuantity(
                productVariant.getProductVariantId());

        if (quantity > availableQuantity) {
            throw new IllegalArgumentException("Requested quantity exceeds available stock.");
        }

        Cart cart = getOrCreateCart(customer);

        Optional<CartItems> existingItem =
                cartItemsRepository.findByCartAndProductVariant(cart, productVariant);

        int currentQuantity = existingItem
                .map(item -> item.getQuantity())
                .orElse(0);

        if (quantity > availableQuantity - currentQuantity) {
            throw new IllegalArgumentException(
                    "Total cart quantity exceeds available stock.");
        }

        int newQuantity = currentQuantity + quantity;

        CartItems item = existingItem.orElseGet(
                () -> createCartItem(cart, productVariant, quantity));

        item.setQuantity(newQuantity);
        cartItemsRepository.save(item);
        cart.setUpdatedAt(LocalDateTime.now());
    }

    public List<CartItems> getCartItemsForCustomer(Customer customer) {
        return findCartByCustomer(customer)
                .map(cart -> cartItemsRepository.findByCart(cart))
                .orElseGet(Collections::emptyList);
    }

    @Transactional
    public void updateCartItemQuantity(Customer customer, Integer cartItemId, int quantity){
        if (quantity < 1){
            throw new IllegalArgumentException("Quantity must be at least 1.");
        }

        Cart cart = findCartByCustomer(customer)
                .orElseThrow(() -> new IllegalArgumentException("Cart not found for customer."));

        CartItems cartItem = cartItemsRepository.findByCartAndCartItemId(cart, cartItemId)
                .orElseThrow(() -> new IllegalArgumentException("Cart item not found."));

        int availableStock = inventoryService.getAvailableQuantity(
                cartItem.getProductVariant().getProductVariantId());

        if (quantity > availableStock){
            throw new IllegalArgumentException("Requested quantity exceeds available stock (" + availableStock + ").");
        }

        cartItem.setQuantity(quantity);
        cart.setUpdatedAt(LocalDateTime.now());

        cartItemsRepository.save(cartItem);
        cartRepository.save(cart);
    }

    @Transactional
    public void removeCartItem(Customer customer, Integer cartItemId){
        Cart cart = findCartByCustomer(customer)
                .orElseThrow(() -> new IllegalArgumentException("Cart not found for customer."));

        CartItems cartItem = cartItemsRepository.findByCartAndCartItemId(cart, cartItemId)
                .orElseThrow(() -> new IllegalArgumentException("Cart item not found."));


        cartItemsRepository.delete(cartItem);
        cart.setUpdatedAt(LocalDateTime.now());

        cartRepository.save(cart);
    }
}
