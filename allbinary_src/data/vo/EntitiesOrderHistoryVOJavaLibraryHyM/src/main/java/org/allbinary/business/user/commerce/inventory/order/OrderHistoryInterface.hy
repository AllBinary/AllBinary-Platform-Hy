;
; AllBinary Open License Version 1
; Copyright (c) 2011 AllBinary
; 
; By agreeing to this license you and any business entity you represent are
; legally bound to the AllBinary Open License Version 1 legal agreement.
; 
; You may obtain the AllBinary Open License Version 1 legal agreement from
; AllBinary or the root directory of AllBinary's AllBinary Platform repository.
; 
; Created By: Travis Berthelot
;  
; Generated Code Do Not Modify
; package org.allbinary.business.user.commerce.inventory.order
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
; Java interface
(defclass OrderHistoryInterface []
  (defn setUserName [self #^ str value]
    (raise (NotImplementedError)))
  (defn setDefaultShippingAddress [self #^ StreetAddress shippingAddress]
    (import org.allbinary.business.user.address.StreetAddress [StreetAddress])
    (raise (NotImplementedError)))
  (defn setBillingAddress [self #^ StreetAddress billingAddress]
    (import org.allbinary.business.user.address.StreetAddress [StreetAddress])
    (raise (NotImplementedError)))
  (defn setPaymentInfo [self #^ Payment payment]
    (import org.allbinary.business.user.commerce.money.payment.Payment [Payment])
    (raise (NotImplementedError)))
  (defn setShipDate [self #^ str value]
    (raise (NotImplementedError)))
  (defn setOrderDate [self #^ str value]
    (raise (NotImplementedError)))
  (defn setTransDate [self #^ str value]
    (raise (NotImplementedError)))
  (defn setCancelDate [self #^ str value]
    (raise (NotImplementedError)))
  (defn setStatus [self #^ str value]
    (raise (NotImplementedError)))
  (defn setSubTotal [self #^ Money value]
    (import org.allbinary.business.user.commerce.money.Money [Money])
    (raise (NotImplementedError)))
  (defn setShippingCost [self #^ Money value]
    (import org.allbinary.business.user.commerce.money.Money [Money])
    (raise (NotImplementedError)))
  (defn setTaxes [self #^ Money value]
    (import org.allbinary.business.user.commerce.money.Money [Money])
    (raise (NotImplementedError)))
  (defn setTotal [self #^ Money value]
    (import org.allbinary.business.user.commerce.money.Money [Money])
    (raise (NotImplementedError)))
  (defn getUserName [self]
    (raise (NotImplementedError)))
  (defn getShippingAddress [self]
    (import org.allbinary.business.user.address.StreetAddress [StreetAddress])
    (raise (NotImplementedError)))
  (defn getBillingAddress [self]
    (import org.allbinary.business.user.address.StreetAddress [StreetAddress])
    (raise (NotImplementedError)))
  (defn getPaymentInfo [self]
    (import org.allbinary.business.user.commerce.money.payment.Payment [Payment])
    (raise (NotImplementedError)))
  (defn getShipDate [self]
    (raise (NotImplementedError)))
  (defn getOrderDate [self]
    (raise (NotImplementedError)))
  (defn getTransDate [self]
    (raise (NotImplementedError)))
  (defn getCancelDate [self]
    (raise (NotImplementedError)))
  (defn getStatus [self]
    (raise (NotImplementedError)))
  (defn getSubTotal [self]
    (import org.allbinary.business.user.commerce.money.Money [Money])
    (raise (NotImplementedError)))
  (defn getShippingCost [self]
    (import org.allbinary.business.user.commerce.money.Money [Money])
    (raise (NotImplementedError)))
  (defn getTaxes [self]
    (import org.allbinary.business.user.commerce.money.Money [Money])
    (raise (NotImplementedError)))
  (defn getTotal [self]
    (import org.allbinary.business.user.commerce.money.Money [Money])
    (raise (NotImplementedError)))
  (defn getPaymentMethod [self]
    (raise (NotImplementedError))))

; from org.allbinary.business.user.address.StreetAddress import StreetAddress
; from org.allbinary.business.user.commerce.money.Money import Money
; from org.allbinary.business.user.commerce.money.payment.Payment import Payment

