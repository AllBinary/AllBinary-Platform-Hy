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
; Java interface
(import __future__ [annotations])
(defclass OrderInterface []
  (defn setShippingMethod [self shippingType]
    (raise (NotImplementedError)))
  (defn setPaymentMethod [self value]
    (raise (NotImplementedError)))
  (defn setSpecial [self special]
    (raise (NotImplementedError)))
  (defn setStoreName [self value]
    (raise (NotImplementedError)))
  (defn setUserComments [self value]
    (raise (NotImplementedError)))
  (defn setUserCancelComments [self value]
    (raise (NotImplementedError)))
  (defn setStoreComments [self value]
    (raise (NotImplementedError)))
  (defn setStoreCancelComments [self value]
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

