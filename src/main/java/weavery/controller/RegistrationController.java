package weavery.controller;

import jakarta.validation.Valid;
import org.springframework.ui.Model;
import org.springframework.stereotype.Controller;
import org.springframework.validation.BindingResult;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PostMapping;
import weavery.dto.RegistrationForm;
import weavery.model.Customer;
import weavery.service.CustomerService;

@Controller
public class RegistrationController {
    private final CustomerService customerService;

    public RegistrationController(CustomerService customerService){
        this.customerService = customerService;
    }

    @GetMapping("/register")
    public String register(Model model){

        model.addAttribute("registrationForm", new RegistrationForm());

        return "register";
    }

    @PostMapping("/register")
    public String registerSubmittion(@Valid @ModelAttribute("registrationForm") RegistrationForm registrationForm,
                                     BindingResult bindingResult,
                                     Model model){
        if(bindingResult.hasErrors()){
            return "register";
        }

        try{
            customerService.registerCustomer(registrationForm);
            return "redirect:/login";
        }catch(IllegalArgumentException e){
            model.addAttribute("errorMessage", e.getMessage());
            return "register";
        }
    }
}
