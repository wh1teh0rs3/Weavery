package weavery.controller;

import jakarta.validation.Valid;
import org.springframework.ui.Model;
import org.springframework.stereotype.Controller;
import org.springframework.validation.BindingResult;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;
import weavery.dto.CheckoutForm;
import weavery.model.CartItems;
import weavery.model.Customer;
import weavery.model.Order;
import weavery.repository.CustomerRepository;
import weavery.service.CartService;
import weavery.service.OrderService;

import java.math.BigDecimal;
import java.security.Principal;
import java.util.List;

@Controller
public class CheckoutController {

    private final CustomerRepository customerRepository;
    private final CartService cartService;
    private final OrderService orderService;

    public CheckoutController(CustomerRepository customerRepository,
                          CartService cartService,
                              OrderService orderService){
        this.customerRepository = customerRepository;
        this.cartService = cartService;
        this.orderService = orderService;
    }

    @GetMapping("/checkout")
    public String checkout(Principal principal, Model model){
        String email = principal.getName();
        Customer customer = customerRepository.findByEmail(email)
                .orElseThrow(() -> new RuntimeException("Customer not found"));

        List<CartItems> cartItems =
                cartService.getCartItemsForCustomer(customer);
        BigDecimal subtotal = BigDecimal.ZERO;

        for (CartItems item : cartItems) {
            BigDecimal price = item.getProductVariant().getProduct().getPrice();
            BigDecimal quantity = BigDecimal.valueOf(item.getQuantity());
            BigDecimal lineTotal = price.multiply(quantity);
            subtotal = subtotal.add(lineTotal);
        }

        if (cartItems.isEmpty()){
            return "redirect:/cart";
        }

        model.addAttribute("cartItems", cartItems);
        model.addAttribute("checkoutForm", new CheckoutForm());
        model.addAttribute("subtotal", subtotal);

        return"checkout";
    }

    @PostMapping("/checkout")
    public String submitCheckout(
            @Valid @ModelAttribute("checkoutForm") CheckoutForm checkoutForm,
            BindingResult bindingResult,
            Principal principal,
            Model model,
            RedirectAttributes redirectAttributes) {
        String email = principal.getName();
        Customer customer = customerRepository.findByEmail(email)
                .orElseThrow(() -> new RuntimeException("Customer not found"));

        List<CartItems> cartItems =
                cartService.getCartItemsForCustomer(customer);
        BigDecimal subtotal = BigDecimal.ZERO;

        for (CartItems item : cartItems) {
            BigDecimal price = item.getProductVariant().getProduct().getPrice();
            BigDecimal quantity = BigDecimal.valueOf(item.getQuantity());
            BigDecimal lineTotal = price.multiply(quantity);
            subtotal = subtotal.add(lineTotal);
        }

        if (cartItems.isEmpty()){
            return "redirect:/cart";
        }
        model.addAttribute("cartItems", cartItems);
        model.addAttribute("subtotal", subtotal);

        if (bindingResult.hasErrors()) {
            return "checkout";
        }

        try {
            Order order = orderService.createPendingOrder(customer, checkoutForm);
            redirectAttributes.addFlashAttribute(
                    "successMessage",
                    "Pending order " + order.getOrderId() + " created.");
            return "redirect:/cart";
        } catch (IllegalArgumentException e) {
            model.addAttribute("errorMessage", e.getMessage());
            return "checkout";
        }
    }
}
