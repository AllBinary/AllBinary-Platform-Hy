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
(defclass [java_inherited_overloads] OrderHistoryEntityInterface [BasicDataTableInterface]
  (defn insert [self userName order]
    (import org.allbinary.business.user.commerce.inventory.order.Order [Order])
    (raise (NotImplementedError)))
  (defn setStatus [self orderId status]
    (raise (NotImplementedError)))
  (defn setPaymentMethod [self orderId status]
    (raise (NotImplementedError)))
  (defn getStoreOrders [self storeFrontInterface]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.business.context.modules.storefront.StoreFrontInterface [StoreFrontInterface])
    (raise (NotImplementedError)))
  (defn getOrders_j1 [self userName]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (raise (NotImplementedError)))
  (defn getOrders_j3 [self status fromDate toDate]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (raise (NotImplementedError)))
  (defn getOrders [self #* args]
    (setv implementation (__class__.__dict__.get (+ "getOrders_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (getOrders #* args))))
  (defn getOrder [self id]
    (import org.allbinary.business.user.commerce.inventory.order.OrderHistory [OrderHistory])
    (raise (NotImplementedError)))
  (defn update [self whereHashMap orderHashMap]
    (import java.util.HashMap [HashMap])
    (raise (NotImplementedError))))

; from java.util.HashMap import HashMap
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD
; from org.allbinary.business.context.modules.storefront.StoreFrontInterface import StoreFrontInterface
; from org.allbinary.business.user.commerce.inventory.order.Order import Order
; from org.allbinary.business.user.commerce.inventory.order.OrderHistory import OrderHistory

