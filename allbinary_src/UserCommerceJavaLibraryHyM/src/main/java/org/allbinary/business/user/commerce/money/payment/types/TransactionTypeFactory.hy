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
(defclass TransactionTypeFactory []
  (setv #^ TransactionTypeFactory instance None)
  (defn _init_fields [self]
    (setv self.SALE (TransactionType "Sale"))
    (setv self.CREDIT (TransactionType "Credit"))
    (setv self.AUTHORIZATION (TransactionType "Authorization"))
    (setv self.DELAYEDCAPTURE (TransactionType "Delayed Capture"))
    (setv self.VOID (TransactionType "Void"))
    (setv self.INQUIRY (TransactionType "Inquiry"))
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn [staticmethod] getInstance []
    (return TransactionTypeFactory.instance)))

(import org.allbinary.business.user.commerce.money.payment.types.TransactionType [TransactionType])
(defn _TransactionTypeFactory_instance []
  (return (TransactionTypeFactory)))

(lazy_static TransactionTypeFactory "instance" _TransactionTypeFactory_instance)

