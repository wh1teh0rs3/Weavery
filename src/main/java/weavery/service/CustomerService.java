package weavery.service;

import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import weavery.dto.RegistrationForm;
import weavery.model.Customer;
import weavery.repository.CustomerRepository;

import java.util.Optional;

@Service
public class CustomerService {
    private final CustomerRepository customerRepository;
    private final PasswordEncoder passwordEncoder;

    public CustomerService(CustomerRepository customerRepository,
                           PasswordEncoder passwordEncoder){
        this.customerRepository = customerRepository;
        this.passwordEncoder = passwordEncoder;
    }

    @Transactional
    public Customer registerCustomer(RegistrationForm registrationForm){

        Optional<Customer> existingCustomer = customerRepository.findByEmail(registrationForm.getEmail());
        if (existingCustomer.isPresent()) {
            throw new IllegalArgumentException("Your email is already registered to an account");
        }

        String password = registrationForm.getPassword();
        String confirmPassword = registrationForm.getConfirmPassword();
        if (password == null || !password.equals(confirmPassword)) {
            throw new IllegalArgumentException("Your passwords don't match");
        }

        Customer customer = new Customer();
        customer.setFirstName(registrationForm.getFirstName());
        customer.setLastName(registrationForm.getLastName());
        customer.setEmail(registrationForm.getEmail());
        customer.setPasswordHash(passwordEncoder.encode(password));
        customer.setRole("CUSTOMER");

        customer = customerRepository.save(customer);

        return customer;

    }

}
