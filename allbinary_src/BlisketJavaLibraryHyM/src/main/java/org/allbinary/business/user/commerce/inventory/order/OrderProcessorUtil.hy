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
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass OrderProcessorUtil []
  (setv #^ OrderProcessorUtil instance None)
  (defn _init_fields [self]
    (setv self.ORDER_PROCESSED "Order Processed")
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn [staticmethod] getInstance []
    (return OrderProcessorUtil.instance))
  (defn process [self #^ str userName #^ Order order]
    (import org.allbinary.data.generator.OrderIdGenerator [OrderIdGenerator])
    (import org.allbinary.data.tables.user.commerce.inventory.order.OrderHistoryEntity [OrderHistoryEntity])
    (import org.allbinary.data.tables.user.commerce.inventory.order.OrderItemsEntity [OrderItemsEntity])
    (setv orderItems (OrderItemsEntity))
    (setv orderHistory (OrderHistoryEntity))
    (order.setId (. (OrderIdGenerator) (getNext)))
    (orderItems.insert userName order)
    (orderHistory.insert userName order)
    (return self.ORDER_PROCESSED)))

; from org.allbinary.data.generator.OrderIdGenerator import OrderIdGenerator
; from org.allbinary.data.tables.user.commerce.inventory.order.OrderHistoryEntity import OrderHistoryEntity
; from org.allbinary.data.tables.user.commerce.inventory.order.OrderItemsEntity import OrderItemsEntity
(defn _OrderProcessorUtil_instance []
  (return (OrderProcessorUtil)))

(lazy_static OrderProcessorUtil "instance" _OrderProcessorUtil_instance)

