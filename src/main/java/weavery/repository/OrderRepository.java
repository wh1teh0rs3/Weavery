package weavery.repository;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;
import weavery.model.Order;

@Repository
public interface OrderRepository extends JpaRepository<Order, Integer> {
}
