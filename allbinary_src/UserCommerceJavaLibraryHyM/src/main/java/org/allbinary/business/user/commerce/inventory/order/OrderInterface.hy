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
(defclass OrderInterface []
  (defn setShippingMethod [self #^ str shippingType]
    (raise (NotImplementedError)))
  (defn setPaymentMethod [self #^ str value]
    (raise (NotImplementedError)))
  (defn setSpecial [self #^ str special]
    (raise (NotImplementedError)))
  (defn setStoreName [self #^ str value]
    (raise (NotImplementedError)))
  (defn setUserComments [self #^ str value]
    (raise (NotImplementedError)))
  (defn setUserCancelComments [self #^ str value]
    (raise (NotImplementedError)))
  (defn setStoreComments [self #^ str value]
    (raise (NotImplementedError)))
  (defn setStoreCancelComments [self #^ str value]
    (raise (NotImplementedError)))
  (defn getBasket [self]
    (import org.allbinary.business.user.commerce.inventory.basket.BasketInterface [BasketInterface])
    (raise (NotImplementedError)))
  (defn getShippingMethod [self]
    (raise (NotImplementedError)))
  (defn getPaymentMethod [self]
    (raise (NotImplementedError)))
  (defn getSpecial [self]
    (raise (NotImplementedError)))
  (defn getId [self]
    (raise (NotImplementedError)))
  (defn getStoreName [self]
    (raise (NotImplementedError)))
  (defn getUserComments [self]
    (raise (NotImplementedError)))
  (defn getUserCancelComments [self]
    (raise (NotImplementedError)))
  (defn getStoreComments [self]
    (raise (NotImplementedError)))
  (defn getStoreCancelComments [self]
    (raise (NotImplementedError))))

; from org.allbinary.business.user.commerce.inventory.basket.BasketInterface import BasketInterface

