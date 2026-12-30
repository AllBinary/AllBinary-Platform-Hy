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
; package org.allbinary.business.user.commerce.money.payment.types
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(defclass PaymentType []
  (defn _init_fields [self]
    (when (not-in "basicPaymentType" (vars self))
      (setv self.basicPaymentType None))
    (when (not-in "paymentTransactionInterfaceFactoryInterface" (vars self))
      (setv self.paymentTransactionInterfaceFactoryInterface None))
    (when (not-in "paymentProcessorInterfaceFactoryInterface" (vars self))
      (setv self.paymentProcessorInterfaceFactoryInterface None))
    None)
  (defn __init__ [self #* args]
    (cond
      (= (len args) 1)
        (__class__._constructor1 self #* args)
      (= (len args) 3)
        (__class__._constructor3 self #* args))
    None)
  (defn _constructor1 [self #^ BasicPaymentType basicPaymentType]
    (import org.allbinary.business.user.commerce.money.payment.types.PaymentTypeUtil [PaymentTypeUtil])
    (__class__._init_fields self)
    (setv self.basicPaymentType basicPaymentType)
    (setv self.paymentTransactionInterfaceFactoryInterface None)
    (setv self.paymentProcessorInterfaceFactoryInterface None)
    (. (PaymentTypeUtil.getInstance) (add self))
    None)
  (defn _constructor3 [self #^ BasicPaymentType basicPaymentType #^ PaymentTransactionInterfaceFactoryInterface paymentTransactionInterfaceFactoryInterface #^ PaymentProcessorInterfaceFactoryInterface paymentProcessorInterfaceFactoryInterface]
    (import org.allbinary.business.user.commerce.money.payment.types.PaymentTypeUtil [PaymentTypeUtil])
    (import org.allbinary.business.user.commerce.money.payment.gateway.processor.PaymentProcessorInterfaceFactoryInterface [PaymentProcessorInterfaceFactoryInterface])
    (import org.allbinary.business.user.commerce.money.payment.gateway.transaction.PaymentTransactionInterfaceFactoryInterface [PaymentTransactionInterfaceFactoryInterface])
    (__class__._init_fields self)
    (setv self.basicPaymentType basicPaymentType)
    (setv self.paymentTransactionInterfaceFactoryInterface paymentTransactionInterfaceFactoryInterface)
    (setv self.paymentProcessorInterfaceFactoryInterface paymentProcessorInterfaceFactoryInterface)
    (. (PaymentTypeUtil.getInstance) (add self))
    None)
  (defn getPaymentTransactionInterfaceFactoryInterface [self]
    (import org.allbinary.business.user.commerce.money.payment.gateway.transaction.PaymentTransactionInterfaceFactoryInterface [PaymentTransactionInterfaceFactoryInterface])
    (when (is self.paymentTransactionInterfaceFactoryInterface None)
      (raise (Exception "PaymentTransactionInterfaceFactoryInterface is Null")))
    (return self.paymentTransactionInterfaceFactoryInterface))
  (defn getPaymentProcessorInterfaceFactoryInterface [self]
    (import org.allbinary.business.user.commerce.money.payment.gateway.processor.PaymentProcessorInterfaceFactoryInterface [PaymentProcessorInterfaceFactoryInterface])
    (when (is self.paymentProcessorInterfaceFactoryInterface None)
      (raise (Exception "PaymentProcessorInterfaceFactoryInterface is Null")))
    (return self.paymentProcessorInterfaceFactoryInterface))
  (defn toVector [self]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (setv vector (BasicArrayListD))
    (vector.addAllList (. (self.getBasicPaymentType) (toVector)))
    (when (is-not self.paymentTransactionInterfaceFactoryInterface None)
      (vector.add (. (__import__ "java.lang.JavaRuntimeStatic" :fromlist ["java_class_name"]) (java_class_name (type self.paymentTransactionInterfaceFactoryInterface)))))
    (when (is-not self.paymentProcessorInterfaceFactoryInterface None)
      (vector.add (. (__import__ "java.lang.JavaRuntimeStatic" :fromlist ["java_class_name"]) (java_class_name (type self.paymentProcessorInterfaceFactoryInterface)))))
    (return vector))
  (defn toHashMap [self]
    (import java.util.HashMap [HashMap])
    (import org.allbinary.business.user.commerce.money.payment.gateway.PaymentGatewayData [PaymentGatewayData])
    (import org.allbinary.logic.StdUtil [StdUtil])
    (setv hashMap (. (StdUtil.getInstance) (createHashMap)))
    (hashMap.putAll (. (self.getBasicPaymentType) (toHashMap)))
    (when (is-not self.paymentTransactionInterfaceFactoryInterface None)
      (hashMap.put (str PaymentGatewayData.PAYMENTTRANSACTIONINTERFACEFACTORYINTERFACE) (. (__import__ "java.lang.JavaRuntimeStatic" :fromlist ["java_class_name"]) (java_class_name (type self.paymentTransactionInterfaceFactoryInterface)))))
    (when (is-not self.paymentProcessorInterfaceFactoryInterface None)
      (hashMap.put (str PaymentGatewayData.PAYMENTPROCESSORINTERFACEFACTORYINTERFACE) (. (__import__ "java.lang.JavaRuntimeStatic" :fromlist ["java_class_name"]) (java_class_name (type self.paymentProcessorInterfaceFactoryInterface)))))
    (return hashMap))
  (defn getBasicPaymentType [self]
    (return self.basicPaymentType)))

; from java.util.HashMap import HashMap
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD
; from org.allbinary.business.user.commerce.money.payment.gateway.PaymentGatewayData import PaymentGatewayData
; from org.allbinary.business.user.commerce.money.payment.gateway.processor.PaymentProcessorInterfaceFactoryInterface import PaymentProcessorInterfaceFactoryInterface
; from org.allbinary.business.user.commerce.money.payment.gateway.transaction.PaymentTransactionInterfaceFactoryInterface import PaymentTransactionInterfaceFactoryInterface
; from org.allbinary.logic.StdUtil import StdUtil

