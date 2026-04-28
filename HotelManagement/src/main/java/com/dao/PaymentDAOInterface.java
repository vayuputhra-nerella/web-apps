package com.dao;

import com.model.Payment;

public interface PaymentDAOInterface {

	boolean savePayment(Payment payment);

	Payment getPaymentByBookingId(int bookingId);

}