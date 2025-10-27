package com.zooq.service;

import java.time.LocalDate;
import java.time.LocalDateTime;
import java.util.ArrayList;
import java.util.List;
import java.util.Optional;

import org.springframework.stereotype.Service;

import com.zooq.exception.OrderException;
import com.zooq.modal.Address;
import com.zooq.modal.Cart;
import com.zooq.modal.CartItem;
import com.zooq.modal.Order;
import com.zooq.modal.OrderItem;
import com.zooq.modal.User;
import com.zooq.repository.AddressRepository;
import com.zooq.repository.OrderItemRepository;
import com.zooq.repository.OrderRepository;
import com.zooq.repository.UserRepository;
import com.zooq.user.domain.OrderStatus;
import com.zooq.user.domain.PaymentStatus;

@Service
public class OrderServiceImplementation implements OrderService {

	private OrderRepository orderRepository;
	private CartService cartService;
	private AddressRepository addressRepository;
	private UserRepository userRepository;
	private OrderItemRepository orderItemRepository;

	public OrderServiceImplementation(OrderRepository orderRepository, CartService cartService,
									  AddressRepository addressRepository, UserRepository userRepository,
									  OrderItemService orderItemService, OrderItemRepository orderItemRepository) {
		this.orderRepository = orderRepository;
		this.cartService = cartService;
		this.addressRepository = addressRepository;
		this.userRepository = userRepository;
		this.orderItemRepository = orderItemRepository;
	}

	@Override
	public Order createOrder(User user, Address shippAddress) {

		shippAddress.setUser(user);
		Address address= addressRepository.save(shippAddress);
		user.getAddresses().add(address);
		userRepository.save(user);

		Cart cart=cartService.findUserCart(user.getId());
		List<OrderItem> orderItems=new ArrayList<>();

		for(CartItem item: cart.getCartItems()) {
			OrderItem orderItem=new OrderItem();

			orderItem.setPrice(item.getPrice());
			orderItem.setProduct(item.getProduct());
			orderItem.setQuantity(item.getQuantity());
			orderItem.setSize(item.getSize());
			orderItem.setUserId(item.getUserId());
			orderItem.setDiscountedPrice(item.getDiscountedPrice());


			OrderItem createdOrderItem=orderItemRepository.save(orderItem);

			orderItems.add(createdOrderItem);
		}


		Order createdOrder=new Order();
		createdOrder.setUser(user);
		createdOrder.setOrderItems(orderItems);
		createdOrder.setTotalPrice(cart.getTotalPrice());
		createdOrder.setTotalDiscountedPrice(cart.getTotalDiscountedPrice());
		createdOrder.setDiscount(cart.getDiscounte());
		createdOrder.setTotalItem(cart.getTotalItem());

		createdOrder.setDeliveryDate(LocalDate.now().plusDays(4));

		createdOrder.setShippingAddress(address);
		createdOrder.setOrderDate(LocalDate.now());
		createdOrder.setOrderStatus(OrderStatus.PENDING);
		createdOrder.getPaymentDetails().setStatus(PaymentStatus.PENDING);
		createdOrder.setCreatedAt(LocalDateTime.now());

		Order savedOrder=orderRepository.save(createdOrder);

		for(OrderItem item:orderItems) {
			item.setOrder(savedOrder);
			orderItemRepository.save(item);
		}

		return savedOrder;
}

//		public Order createOrder(User user, Address shippAddress) {
//		// Step 1: Check if the address already exists for the user
//		Address existingAddress = addressRepository.findByUserAndAddressDetails(
//				user,
//				shippAddress.getStreetAddress(),
//				shippAddress.getCity(),
//				shippAddress.getZipCode()
//		);
//
//		// If address exists, use it; otherwise, save the new address
//		Address address = (existingAddress != null) ? existingAddress
//				: addressRepository.save(shippAddress);
//
//		// Link the address to the user and save the user
//		shippAddress.setUser(user);
//		user.getAddresses().add(address);
//		userRepository.save(user);
//
//		// Step 2: Check if an order already exists for this user and shipping address
//		Order existingOrder = orderRepository.findByUserAndShippingAddressAndOrderStatus(user, address, OrderStatus.PENDING);
//		if (existingOrder != null) {
//			// Return the existing order if an order already exists for the same user and address
//			return existingOrder;
//		}
//
//		// Step 3: Retrieve the user's cart and initialize the order items list
//		Cart cart = cartService.findUserCart(user.getId());
//		List<OrderItem> orderItems = new ArrayList<>();
//
//		for (CartItem item : cart.getCartItems()) {
//			// Step 4: Check for existing OrderItem with the same product and userId
//			OrderItem existingOrderItem = orderItemRepository.findByProductAndUser(
//					item.getProduct(),
//					item.getUserId()
//			);
//
//			if (existingOrderItem != null) {
//				// If the order item already exists, update the quantity or perform other necessary changes
//				existingOrderItem.setQuantity(existingOrderItem.getQuantity() + item.getQuantity());
//				orderItemRepository.save(existingOrderItem);
//			} else {
//				// Otherwise, create a new OrderItem
//				OrderItem orderItem = new OrderItem();
//				orderItem.setPrice(item.getPrice());
//				orderItem.setProduct(item.getProduct());
//				orderItem.setQuantity(item.getQuantity());
//				orderItem.setSize(item.getSize());
//				orderItem.setUserId(item.getUserId());
//				orderItem.setDiscountedPrice(item.getDiscountedPrice());
//
//				// Save the new order item
//				OrderItem createdOrderItem = orderItemRepository.save(orderItem);
//				orderItems.add(createdOrderItem);
//			}
//		}
//
//		// Step 5: Create the new Order
//		Order createdOrder = new Order();
//		createdOrder.setUser(user);
//		createdOrder.setOrderItems(orderItems);
//		createdOrder.setTotalPrice(cart.getTotalPrice());
//		createdOrder.setTotalDiscountedPrice(cart.getTotalDiscountedPrice());
//		createdOrder.setDiscount(cart.getDiscounte());
//		createdOrder.setTotalItem(cart.getTotalItem());
//		createdOrder.setShippingAddress(address);
//		createdOrder.setOrderDate(LocalDate.now());
//		createdOrder.setOrderStatus(OrderStatus.PENDING);
//		createdOrder.getPaymentDetails().setStatus(PaymentStatus.PENDING);
//		createdOrder.setCreatedAt(LocalDateTime.now());
//
//		// Step 6: Save the order and order items
//		Order savedOrder = orderRepository.save(createdOrder);
//
//		// Save all order items and associate them with the created order
//		for (OrderItem item : orderItems) {
//			item.setOrder(savedOrder);
//			orderItemRepository.save(item);
//		}
//
//		return savedOrder;
//	}


		@Override
	public Order placedOrder(Long orderId) throws OrderException {
		Order order=findOrderById(orderId);
		order.setOrderStatus(OrderStatus.PLACED);
		order.getPaymentDetails().setStatus(PaymentStatus.COMPLETED);
		return order;
	}

	@Override
	public Order confirmedOrder(Long orderId) throws OrderException {
		Order order=findOrderById(orderId);
		order.setOrderStatus(OrderStatus.CONFIRMED);
		
		
		return orderRepository.save(order);
	}

	@Override
	public Order shippedOrder(Long orderId) throws OrderException {
		Order order=findOrderById(orderId);
		order.setOrderStatus(OrderStatus.SHIPPED);
		return orderRepository.save(order);
	}

	@Override
	public Order deliveredOrder(Long orderId) throws OrderException {
		Order order=findOrderById(orderId);
		order.setOrderStatus(OrderStatus.DELIVERED);
		return orderRepository.save(order);
	}

	@Override
	public Order cancledOrder(Long orderId) throws OrderException {
		Order order=findOrderById(orderId);
		order.setOrderStatus(OrderStatus.CANCELLED);
		return orderRepository.save(order);
	}

	@Override
	public Order findOrderById(Long orderId) throws OrderException {
		Optional<Order> opt=orderRepository.findById(orderId);
		
		if(opt.isPresent()) {
			return opt.get();
		}
		throw new OrderException("order not exist with id "+orderId);
	}

	@Override
	public List<Order> usersOrderHistory(Long userId) {
		List<Order> orders=orderRepository.getUsersOrders(userId);
		return orders;
	}

	@Override
	public List<Order> getAllOrders() {
		
		return orderRepository.findAllByOrderByCreatedAtDesc();
	}

	@Override
	public void deleteOrder(Long orderId) throws OrderException {
		findOrderById(orderId);
		orderRepository.deleteById(orderId);
	}

}
