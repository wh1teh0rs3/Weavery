package weavery.repository;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;
import weavery.model.CartItems;

import weavery.model.Cart;
import weavery.model.ProductVariant;

import java.util.List;
import java.util.Optional;

@Repository
public interface CartItemsRepository extends JpaRepository<CartItems, Integer> {
    Optional<CartItems> findByCartAndProductVariant(
            Cart cart, ProductVariant productVariant);

    List<CartItems> findByCart(Cart cart);

    Optional<CartItems>findByCartAndCartItemId(Cart cart, Integer cartItemId);

    long countByCart_Customer_Email(String email);

}
