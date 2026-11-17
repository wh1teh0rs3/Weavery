package weavery.controller;

import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;
import weavery.model.CartItems;
import weavery.model.Customer;
import weavery.model.ProductVariant;
import weavery.repository.CustomerRepository;
import weavery.service.CartService;
import weavery.service.ProductService;
import org.springframework.ui.Model;
import java.util.List;

import java.math.BigDecimal;
import java.security.Principal;

@Controller
public class CartController {

    private final CartService cartService;
    private final ProductService productService;
    private final CustomerRepository customerRepository;

    public CartController(ProductService productService,
                          CustomerRepository customerRepository,
                          CartService cartService){
        this.productService = productService;
        this.customerRepository = customerRepository;
        this.cartService = cartService;
    }

    @PostMapping("/cart/items")
    public String addToCart(@RequestParam Integer variantId,
                                @RequestParam Integer quantity,
                                Principal principal,
                                RedirectAttributes redirectAttributes){

        String email = principal.getName();
        Customer customer = customerRepository.findByEmail(email)
                .orElseThrow(() -> new RuntimeException("Customer not found"));

        ProductVariant variant = productService.getVariantById(variantId)
            .orElseThrow(() -> new RuntimeException("Product variant not found"));

        Integer productId = variant.getProduct().getProductId();

        try {
            cartService.addToCart(customer, variant, quantity);
            redirectAttributes.addFlashAttribute("successMessage", "Item added to your cart!");
        } catch (IllegalArgumentException e) {
            redirectAttributes.addFlashAttribute("errorMessage", e.getMessage());
        }

        return "redirect:/products/" + productId;
    }

    @GetMapping("/cart")
    public String showCart(Principal principal, Model model){
        String email = principal.getName();
        Customer customer = customerRepository.findByEmail(email)
                .orElseThrow(() -> new RuntimeException("Customer not found"));

        List<CartItems> cartItems = cartService.getCartItemsForCustomer(customer);
        BigDecimal subtotal = BigDecimal.ZERO;

        for (CartItems item : cartItems) {
            BigDecimal price = item.getProductVariant().getProduct().getPrice();
            BigDecimal quantity = BigDecimal.valueOf(item.getQuantity());
            BigDecimal lineTotal = price.multiply(quantity);
            subtotal = subtotal.add(lineTotal);
        }

        model.addAttribute("cartItems", cartItems);
        model.addAttribute("subtotal", subtotal);

        return "cart";
    }

    @PostMapping("/cart/items/{cartItemId}/quantity")
    public String updateCartQuantity(Principal principal,
                                     @RequestParam Integer quantity,
                                     @PathVariable Integer cartItemId,
                                     RedirectAttributes redirectAttributes){
        String email = principal.getName();
        Customer customer = customerRepository.findByEmail(email)
                .orElseThrow(() -> new RuntimeException("Customer not found"));

        try {
            cartService.updateCartItemQuantity(customer, cartItemId, quantity);
            redirectAttributes.addFlashAttribute("successMessage", "Updated cart item quantity.");
        } catch(IllegalArgumentException e) {
            redirectAttributes.addFlashAttribute("errorMessage", e.getMessage());
        }

        return "redirect:/cart";
    }

    @PostMapping("/cart/items/{cartItemId}/remove")
    public String deleteCartItem(Principal principal,
                                     @PathVariable Integer cartItemId,
                                     RedirectAttributes redirectAttributes) {
        String email = principal.getName();
        Customer customer = customerRepository.findByEmail(email)
                .orElseThrow(() -> new RuntimeException("Customer not found"));

        try {
            cartService.removeCartItem(customer, cartItemId);
            redirectAttributes.addFlashAttribute("successMessage", "Deleted cart item.");
        } catch(IllegalArgumentException e) {
            redirectAttributes.addFlashAttribute("errorMessage", e.getMessage());
        }

        return "redirect:/cart";
    }
}
