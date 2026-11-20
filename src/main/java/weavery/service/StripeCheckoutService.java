package weavery.service;

import com.stripe.StripeClient;
import com.stripe.exception.StripeException;
import com.stripe.model.checkout.Session;
import com.stripe.net.RequestOptions;
import com.stripe.param.checkout.SessionCreateParams;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.stereotype.Service;
import weavery.model.Order;
import weavery.model.OrderItems;
import weavery.repository.OrderItemsRepository;
import weavery.repository.OrderRepository;

import java.util.List;

@Service
public class StripeCheckoutService {

    private final StripeClient stripeClient;
    private final OrderItemsRepository orderItemsRepository;
    private final String baseUrl;
    private final OrderRepository orderRepository;


    public StripeCheckoutService(StripeClient stripeClient,
                                 OrderItemsRepository orderItemsRepository,
                                 @Value("${app.base-url}") String baseUrl,
                                 OrderRepository orderRepository) {
        this.stripeClient = stripeClient;
        this.orderItemsRepository = orderItemsRepository;
        this.baseUrl = baseUrl;
        this.orderRepository = orderRepository;
    }

    private SessionCreateParams.LineItem buildLineItem(OrderItems item) {

        SessionCreateParams.LineItem.PriceData.ProductData productData =
                SessionCreateParams.LineItem.PriceData.ProductData.builder()
                        .setName(item.getProductVariant().getProduct().getName())
                        .build();

        SessionCreateParams.LineItem.PriceData priceData =
                SessionCreateParams.LineItem.PriceData.builder()
                        .setCurrency("usd")
                        .setUnitAmount(item.getPriceAtPurchase().movePointRight(2).longValueExact())
                        .setProductData(productData)
                        .build();

        return SessionCreateParams.LineItem.builder()
                .setQuantity(item.getQuantity().longValue())
                .setPriceData(priceData)
                .build();
    }

    public Session createCheckoutSession(Order order) throws StripeException {

        List<OrderItems> orderItems = orderItemsRepository.findByOrderId(order);

        if (orderItems.isEmpty()) {
            throw new IllegalArgumentException("Your Order is empty.");
        }

        SessionCreateParams.Builder builder = SessionCreateParams.builder();
        builder.setMode(SessionCreateParams.Mode.PAYMENT);

        builder.setCancelUrl(baseUrl + "/checkout");
        builder.setSuccessUrl(
                baseUrl + "/checkout/success?session_id={CHECKOUT_SESSION_ID}");
        builder.setClientReferenceId(order.getOrderId().toString());

        for (OrderItems item : orderItems) {
            builder.addLineItem(buildLineItem(item));
        }

        RequestOptions options = RequestOptions.builder()
                .setIdempotencyKey("checkout-order-" + order.getOrderId())
                .build();

        Session session = stripeClient.v1().checkout().sessions()
                .create(builder.build(), options);

        order.setStripeSessionId(session.getId());
        orderRepository.save(order);

        return session;
    }

    public Session retrieveCheckoutSession(String sessionId) throws StripeException {
        return stripeClient.v1().checkout().sessions().retrieve(sessionId);
    }

}
