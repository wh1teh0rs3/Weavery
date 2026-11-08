package weavery.model;


import jakarta.annotation.Nullable;
import jakarta.persistence.*;
import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.NotNull;

@Entity
@Table(name = "Addresses")
public class Addresses {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "address_id")
    private Integer addressId;

    @ManyToOne
    @JoinColumn(name = "customer_id")
    @NotNull
    private Customer customerId;

    @Column(name = "address_line_1",  length = 255)
    @NotBlank
    private String addressLine1;

    @Column(name = "address_line_2", length = 255)
    @Nullable
    private String addressLine2;

    @Column(name = "city", length = 100)
    @NotBlank
    private String city;

    @Column(name = "state", length = 100)
    @NotBlank
    private String state;

    @Column(name = "postal_code", length = 20)
    @NotBlank
    private String postalCode;

    @Column(name = "country", length = 100)
    @NotBlank
    private String country;

    public Integer getAddressId() {
        return addressId;
    }

    public Customer getCustomerId() {
        return customerId;
    }

    public void setCustomerId(Customer customer) {
        this.customerId = customer;
    }

    public String getAddressLine1() {
        return addressLine1;
    }

    public void setAddressLine1(String addressLine1) {
        this.addressLine1 = addressLine1;
    }

    @Nullable
    public String getAddressLine2() {
        return addressLine2;
    }

    public void setAddressLine2(@Nullable String addressLine2) {
        this.addressLine2 = addressLine2;
    }

    public String getCity() {
        return city;
    }

    public void setCity(String city) {
        this.city = city;
    }

    public String getState() {
        return state;
    }

    public void setState(String state) {
        this.state = state;
    }

    public String getPostalCode() {
        return postalCode;
    }

    public void setPostalCode(String postalCode) {
        this.postalCode = postalCode;
    }

    public String getCountry() {
        return country;
    }

    public void setCountry(String country) {
        this.country = country;
    }
}
