package weavery.repository;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Lock;
import jakarta.persistence.LockModeType;
import org.springframework.stereotype.Repository;
import weavery.model.Customer;
import weavery.model.Order;

import java.time.LocalDateTime;
import java.util.List;
import java.util.Optional;

@Repository
public interface OrderRepository extends JpaRepository<Order, Integer> {

    @Lock(LockModeType.PESSIMISTIC_WRITE)
    Optional<Order> findByStripeSessionId(String stripeSessionId);

    List<Order> findByCustomerIdOrderByOrderDateDesc(Customer customer);

    Optional<Order> findByOrderIdAndCustomerId(Integer orderId, Customer customer);

    //Admin
    List<Order> findByOrderStatus(String status);

    List<Order> findByOrderStatusAndOrderDateGreaterThanEqualAndOrderDateLessThan
            (String status, LocalDateTime start, LocalDateTime end);
}
