package weavery.controller;

import org.springframework.ui.Model;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import weavery.model.Customer;
import weavery.model.Order;
import weavery.repository.CustomerRepository;
import weavery.service.OrderService;

import java.security.Principal;
import java.util.List;

@Controller
public class OrderController {

    private final OrderService orderService;
    private final CustomerRepository customerRepository;

    public OrderController(OrderService orderService,
                           CustomerRepository customerRepository){
        this.orderService = orderService;
        this.customerRepository = customerRepository;
    }

    @GetMapping("/orders")
    public String showOrder(Principal principal, Model model){

        String email = principal.getName();
        Customer customer = customerRepository.findByEmail(email)
                .orElseThrow(() -> new RuntimeException("Customer not found"));

        List<Order> orders = orderService.getOrdersForCustomer(customer);

        model.addAttribute("orders", orders);

        return "orders";
    }

    @GetMapping("/orders/{orderId}")
    public String showOrderDetails(@PathVariable("orderId") Integer orderId,
                                   Principal principal,
                                   Model model){

        String email = principal.getName();
        Customer customer = customerRepository.findByEmail(email)
                .orElseThrow(() -> new RuntimeException("Customer not found"));

        Order order = orderService.getOrderForCustomer(orderId, customer);

        model.addAttribute("order", order);
        model.addAttribute("orderItems", orderService.getOrderItems(order));

        return "order-details";
    }

}