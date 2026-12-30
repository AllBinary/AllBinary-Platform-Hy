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
; package org.allbinary.data.tables.user.commerce.money.payment
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import org.allbinary.data.tables.BasicDataTableInterface [BasicDataTableInterface])
; Java interface
(defclass [java_inherited_overloads] PaymentEntityInterface [BasicDataTableInterface]
  (defn getLastId [self #^ str userName]
    (raise (NotImplementedError)))
  (defn setDefault [self #^ str userName #^ int index]
    (raise (NotImplementedError)))
  (defn getDefault [self #^ str userName]
    (import org.allbinary.business.user.commerce.money.payment.PaymentInterface [PaymentInterface])
    (raise (NotImplementedError)))
  (defn get [self #^ str userName]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (raise (NotImplementedError)))
  (defn add [self #^ str userName #^ PaymentInterface paymentInterface]
    (import org.allbinary.business.user.commerce.money.payment.PaymentInterface [PaymentInterface])
    (raise (NotImplementedError)))
  (defn remove [self #^ str userName #^ int index]
    (raise (NotImplementedError)))
  (defn insert [self #^ BasicArrayList values]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (raise (NotImplementedError))))

; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD
; from org.allbinary.business.user.commerce.money.payment.PaymentInterface import PaymentInterface

