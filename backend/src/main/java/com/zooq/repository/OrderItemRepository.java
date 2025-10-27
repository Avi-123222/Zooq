package com.zooq.repository;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;

import com.zooq.modal.OrderItem;
import com.zooq.modal.Product;

public interface OrderItemRepository extends JpaRepository<OrderItem, Long> {
    @Query("SELECT o FROM OrderItem o WHERE o.product = :product AND o.userId = :userId")
    OrderItem findByProductAndUser(Product product, Long userId);
}
