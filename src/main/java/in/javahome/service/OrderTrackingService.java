package in.javahome.service;

import java.util.Arrays;
import java.util.Collections;
import java.util.List;

/**
 * Simple order tracking service for the NexusShop demonstration application.
 * Replace the in-memory sample data with a repository or API in production.
 */
public class OrderTrackingService {

    public static class TrackingUpdate {
        private final String status;
        private final String description;
        private final String location;

        public TrackingUpdate(String status, String description, String location) {
            this.status = status;
            this.description = description;
            this.location = location;
        }

        public String getStatus() { return status; }
        public String getDescription() { return description; }
        public String getLocation() { return location; }
    }

    public static class OrderTracking {
        private final String orderId;
        private final String customerName;
        private final String estimatedDelivery;
        private final List<TrackingUpdate> updates;

        public OrderTracking(String orderId, String customerName,
                String estimatedDelivery, List<TrackingUpdate> updates) {
            this.orderId = orderId;
            this.customerName = customerName;
            this.estimatedDelivery = estimatedDelivery;
            this.updates = Collections.unmodifiableList(updates);
        }

        public String getOrderId() { return orderId; }
        public String getCustomerName() { return customerName; }
        public String getEstimatedDelivery() { return estimatedDelivery; }
        public List<TrackingUpdate> getUpdates() { return updates; }
        public String getCurrentStatus() {
            return updates.isEmpty() ? "Status unavailable"
                    : updates.get(updates.size() - 1).getStatus();
        }
    }

    /**
     * Looks up a sample order. Returns null when the ID is unknown.
     */
    public OrderTracking trackOrder(String orderId) {
        if (orderId == null || !"NX-2026-1001".equalsIgnoreCase(orderId.trim())) {
            return null;
        }

        List<TrackingUpdate> updates = Arrays.asList(
            new TrackingUpdate("Order placed", "Your order has been confirmed.", "Online"),
            new TrackingUpdate("Packed", "Your items have been packed.", "NexusShop warehouse"),
            new TrackingUpdate("Shipped", "Your parcel is on its way.", "Hyderabad distribution centre")
        );

        return new OrderTracking("NX-2026-1001", "Demo Customer",
                "31 December 2026", updates);
    }
}
