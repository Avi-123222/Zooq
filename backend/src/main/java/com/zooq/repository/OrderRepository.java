package com.zooq.repository;

import java.util.List;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;

import com.zooq.modal.Address;
import com.zooq.modal.Order;
import com.zooq.modal.User;
import com.zooq.user.domain.OrderStatus;

public interface OrderRepository extends JpaRepository<Order, Long> {

	@Query("SELECT o FROM Order o WHERE o.user.id = :userId AND (o.orderStatus = PLACED OR o.orderStatus = CONFIRMED OR o.orderStatus = SHIPPED OR o.orderStatus = DELIVERED)")
	public List<Order> getUsersOrders(@Param("userId") Long userId);
	
	List<Order> findAllByOrderByCreatedAtDesc();

//	mine
@Query("SELECT o FROM Order o WHERE o.user = :user AND o.shippingAddress = :shippingAddress AND o.orderStatus = :orderStatus")
public Order findByUserAndShippingAddressAndOrderStatus(
		@Param("user") User user,
		@Param("shippingAddress") Address shippingAddress,
		@Param("orderStatus") OrderStatus orderStatus);
}
