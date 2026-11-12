package weavery.controller;

import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;
import weavery.model.Customer;
import weavery.model.ProductVariant;
import weavery.repository.CustomerRepository;
import weavery.service.CartService;
import weavery.service.ProductService;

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
}
