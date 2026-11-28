package weavery.controller;

import org.springframework.security.authentication.AnonymousAuthenticationToken;
import org.springframework.security.core.Authentication;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.ControllerAdvice;
import org.springframework.web.bind.annotation.ModelAttribute;
import weavery.repository.CartItemsRepository;

@ControllerAdvice
public class HeaderModelAdvice {

    private final CartItemsRepository cartItemsRepository;

    public HeaderModelAdvice(CartItemsRepository cartItemsRepository) {
        this.cartItemsRepository = cartItemsRepository;
    }

    @ModelAttribute
    public void addHeaderData(Authentication authentication, Model model) {
        boolean signedIn = authentication != null
                && authentication.isAuthenticated()
                && !(authentication instanceof AnonymousAuthenticationToken);


        model.addAttribute("signedIn", signedIn);

        model.addAttribute("isAdmin",
                signedIn && authentication.getAuthorities().stream()
                        .anyMatch(authority -> authority.getAuthority().equals("ROLE_ADMIN")));

        model.addAttribute("cartCount",
                signedIn
                        ? cartItemsRepository.countByCart_Customer_Email(authentication.getName())
                        : 0L);
    }
}
