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
; package org.allbinary.data.tables.user.commerce.inventory.order
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import org.allbinary.data.tables.BasicDataTableInterface [BasicDataTableInterface])
; Java interface
(defclass [java_inherited_overloads] OrderItemsEntityInterface [BasicDataTableInterface]
  (defn setStatus [self orderId groupId status]
    (raise (NotImplementedError)))
  (defn isEverythingShipped [self orderId]
    (raise (NotImplementedError)))
  (defn getBasketReview [self orderId]
    (import org.allbinary.business.user.commerce.inventory.basket.BasketReview [BasketReview])
    (raise (NotImplementedError)))
  (defn insert_j2 [self userName order]
    (import org.allbinary.business.user.commerce.inventory.order.OrderInterface [OrderInterface])
    (raise (NotImplementedError)))
  (defn insert_j1 [self values]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (raise (NotImplementedError)))
  (defn insert [self #* args]
    (setv implementation (__class__.__dict__.get (+ "insert_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (insert #* args)))))

; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD
; from org.allbinary.business.user.commerce.inventory.basket.BasketReview import BasketReview
; from org.allbinary.business.user.commerce.inventory.order.OrderInterface import OrderInterface

