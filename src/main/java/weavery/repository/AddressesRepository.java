package weavery.repository;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;
import weavery.model.Addresses;

@Repository
public interface AddressesRepository extends JpaRepository<Addresses, Integer> {
}
