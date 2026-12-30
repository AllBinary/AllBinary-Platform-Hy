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
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass BasicPaymentTypeUtil []
  (setv #^ BasicPaymentTypeUtil instance None)
  (defn _init_fields [self]
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (setv self.paymentTypeVector (BasicArrayListD))
    None)
  (defn [staticmethod] _static_init []
    None)
  (defn [staticmethod] getInstance []
    (return BasicPaymentTypeUtil.instance))
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn add [self #^ BasicPaymentType paymentType]
    (self.paymentTypeVector.add paymentType)
    None)
  (defn get [self #^ str paymentTypeString]
    (setv size (self.paymentTypeVector.size))
    (for [i (range 0 size)]
      (setv paymentType (self.paymentTypeVector.get i))
      (when (= (java_compare_to (paymentType.getName) paymentTypeString) 0)
        (return paymentType)))
    (raise (Exception (+ "Unknown PaymentType: " (if (is-not paymentTypeString None) paymentTypeString "null")))))
  (defn isContain [self #^ BasicPaymentType paymentType]
    (return (self.paymentTypeVector.contains paymentType)))
  (defn difference [self #^ BasicArrayList a_PaymentTypeVector]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (setv diff (BasicArrayListD))
    (setv size (self.paymentTypeVector.size))
    (for [i (range 0 size)]
      (setv paymentType (self.paymentTypeVector.get i))
      (when (not (a_PaymentTypeVector.contains paymentType))
        (diff.add paymentType)))
    (return diff)))

; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD
; from org.allbinary.logic.StdUtil import StdUtil
(defn _BasicPaymentTypeUtil_instance []
  (return (BasicPaymentTypeUtil)))

(lazy_static BasicPaymentTypeUtil "instance" _BasicPaymentTypeUtil_instance)
(BasicPaymentTypeUtil._static_init)

