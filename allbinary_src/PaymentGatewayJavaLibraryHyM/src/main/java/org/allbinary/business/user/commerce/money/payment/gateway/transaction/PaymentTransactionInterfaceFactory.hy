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
; package org.allbinary.business.user.commerce.money.payment.gateway.transaction
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass PaymentTransactionInterfaceFactory []
  (setv #^ PaymentTransactionInterfaceFactory instance None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    None)
  (defn [staticmethod] getInstance_j0 []
    (return PaymentTransactionInterfaceFactory.instance))
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn getInstance_j1 [self #^ OrderHistory orderReview]
    (import org.allbinary.business.user.commerce.inventory.order.OrderHistory [OrderHistory])
    (import org.allbinary.business.user.commerce.money.payment.types.PaymentType [PaymentType])
    (import org.allbinary.business.user.commerce.money.payment.types.PaymentTypeUtil [PaymentTypeUtil])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (setv gatewayName (orderReview.getPaymentMethod))
      (when (is-not gatewayName None)
        (setv paymentType (. (PaymentTypeUtil.getInstance) (get gatewayName)))
        (setv paymentTransactionInterfaceFactoryInterface (paymentType.getPaymentTransactionInterfaceFactoryInterface))
        (setv paymentTransactionInterface (paymentTransactionInterfaceFactoryInterface.getInstance orderReview))
        (return paymentTransactionInterface))
      (raise (Exception (+ "Failed to create PaymentTransactionInterface: " "GatewayName is: " (if (is-not gatewayName None) gatewayName "null"))))
      (except [e Exception]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) PAYMENTERROR))
          (setv commonStrings (CommonStrings.getInstance))
          (self.logUtil.put "Failed to generate test data" self commonStrings.GET_INSTANCE e))
        (raise e)))
    None)
  (defn getInstance [[self None] #* args]
    (when (and (is self None) (not args))
      (return (__class__.getInstance_j0)))
    (setv implementation (__class__.__dict__.get (+ "getInstance_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (getInstance #* args)))))

; from org.allbinary.business.user.commerce.inventory.order.OrderHistory import OrderHistory
; from org.allbinary.business.user.commerce.money.payment.types.PaymentType import PaymentType
; from org.allbinary.business.user.commerce.money.payment.types.PaymentTypeUtil import PaymentTypeUtil
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.string.CommonStrings import CommonStrings
; from org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory import LogConfigTypeFactory
; from org.allbinary.logic.communication.log.config.type.LogConfigTypes import LogConfigTypes
(defn _PaymentTransactionInterfaceFactory_instance []
  (return (PaymentTransactionInterfaceFactory)))

(lazy_static PaymentTransactionInterfaceFactory "instance" _PaymentTransactionInterfaceFactory_instance)

