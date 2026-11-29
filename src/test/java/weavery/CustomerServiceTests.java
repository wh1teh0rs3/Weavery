package weavery;

import org.junit.jupiter.api.Test;
import org.springframework.security.crypto.password.PasswordEncoder;
import weavery.dto.RegistrationForm;
import weavery.model.Customer;
import weavery.repository.CustomerRepository;
import weavery.service.CustomerService;
import static org.assertj.core.api.Assertions.assertThat;

import java.util.Optional;

import static org.assertj.core.api.AssertionsForClassTypes.assertThatThrownBy;
import static org.mockito.Mockito.*;

public class CustomerServiceTests {

    private final CustomerRepository customers = mock(CustomerRepository.class);
    private final PasswordEncoder encoder = mock(PasswordEncoder.class);

    private final CustomerService service =
            new CustomerService(customers, encoder);

    @Test
    void duplicateEmailDoesNotCreateCustomer(){
        RegistrationForm form = new RegistrationForm();
        form.setEmail("test@example.com");

        when(customers.findByEmail(form.getEmail()))
                .thenReturn(Optional.of(new Customer()));

        assertThatThrownBy(() -> service.registerCustomer(form))
                .isInstanceOf(IllegalArgumentException.class)
                .hasMessage("Your email is already registered to an account");

        verify(customers, never()).save(any(Customer.class));
        verifyNoInteractions(encoder);
    }

    @Test
    void mismatchedPasswordsDoNotCreateCustomer(){
        RegistrationForm form = new RegistrationForm();
        form.setEmail("test@example.com");
        form.setPassword("123456789");
        form.setConfirmPassword("123456abc");

        when(customers.findByEmail(form.getEmail()))
                .thenReturn(Optional.empty());

        assertThatThrownBy(() -> service.registerCustomer(form))
                .isInstanceOf(IllegalArgumentException.class)
                .hasMessage("Your passwords don't match");

        verify(customers, never()).save(any(Customer.class));
        verifyNoInteractions(encoder);
    }

    @Test
    void validRegistrationSavesEncodedPasswordAndCustomerRole(){
        RegistrationForm form = new RegistrationForm();
        form.setFirstName("Jane");
        form.setLastName("Doe");
        form.setEmail("test@example.com");
        form.setPassword("Password123!");
        form.setConfirmPassword("Password123!");

        when(encoder.encode(form.getPassword()))
                .thenReturn("encoded-test-password");

        when(customers.save(any(Customer.class)))
                .thenAnswer(invocation -> invocation.getArgument(0));

        Customer result = service.registerCustomer(form);

        assertThat(result.getFirstName()).isEqualTo("Jane");
        assertThat(result.getLastName()).isEqualTo("Doe");
        assertThat(result.getEmail()).isEqualTo("test@example.com");
        assertThat(result.getPasswordHash()).isEqualTo("encoded-test-password");
        assertThat(result.getRole()).isEqualTo("CUSTOMER");

        verify(encoder).encode("Password123!");
        verify(customers).save(result);
    }

}
