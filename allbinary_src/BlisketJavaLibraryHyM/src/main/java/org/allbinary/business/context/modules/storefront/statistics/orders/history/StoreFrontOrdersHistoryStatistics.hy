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
; package org.allbinary.business.context.modules.storefront.statistics.orders.history
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import org.allbinary.business.context.modules.storefront.statistics.orders.history.StoreFrontOrdersHistoryStatisticsInterface [StoreFrontOrdersHistoryStatisticsInterface])
(defclass StoreFrontOrdersHistoryStatistics [StoreFrontOrdersHistoryStatisticsInterface]
  (defn _init_fields [self]
    (when (not-in "numberOfOrdersLong" (vars self))
      (setv self.numberOfOrdersLong None))
    (when (not-in "subTotalMoney" (vars self))
      (setv self.subTotalMoney None))
    (when (not-in "shippingCostMoney" (vars self))
      (setv self.shippingCostMoney None))
    (when (not-in "taxesMoney" (vars self))
      (setv self.taxesMoney None))
    (when (not-in "totalMoney" (vars self))
      (setv self.totalMoney None))
    None)
  (defn __init__ [self #^ StoreFrontInterface storeFrontInterface]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.business.context.modules.storefront.StoreFrontInterface [StoreFrontInterface])
    (import org.allbinary.business.user.commerce.inventory.order.OrderHistoryInterface [OrderHistoryInterface])
    (import org.allbinary.business.user.commerce.money.Money [Money])
    (import org.allbinary.data.tables.user.commerce.inventory.order.OrderHistoryEntityFactory [OrderHistoryEntityFactory])
    (import org.allbinary.data.tables.user.commerce.inventory.order.OrderHistoryEntityInterface [OrderHistoryEntityInterface])
    (__class__._init_fields self)
    (setv self.subTotalMoney (Money))
    (setv self.shippingCostMoney (Money))
    (setv self.taxesMoney (Money))
    (setv self.totalMoney (Money))
    (setv orderHistoryEntityInterface (OrderHistoryEntityFactory.getInstance))
    (setv orderHistoryInterfaceVector (orderHistoryEntityInterface.getStoreOrders storeFrontInterface))
    (setv numberOfOrders 0)
    (setv orderHistoryInterface None)
    (setv size (orderHistoryInterfaceVector.size))
    (for [index (range 0 size)]
      (setv orderHistoryInterface (orderHistoryInterfaceVector.get index))
      (setv numberOfOrders (if (and (<= (setx _jw (+ numberOfOrders 1)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x8000000000000000) 0xffffffffffffffff) 0x8000000000000000)))
      ((if (= (. (type self.subTotalMoney) __name__) "Money") (getattr self.subTotalMoney "add_j1_1" self.subTotalMoney.add) self.subTotalMoney.add) (orderHistoryInterface.getSubTotal))
      ((if (= (. (type self.shippingCostMoney) __name__) "Money") (getattr self.shippingCostMoney "add_j1_1" self.shippingCostMoney.add) self.shippingCostMoney.add) (orderHistoryInterface.getShippingCost))
      ((if (= (. (type self.taxesMoney) __name__) "Money") (getattr self.taxesMoney "add_j1_1" self.taxesMoney.add) self.taxesMoney.add) (orderHistoryInterface.getTaxes))
      ((if (= (. (type self.totalMoney) __name__) "Money") (getattr self.totalMoney "add_j1_1" self.totalMoney.add) self.totalMoney.add) (orderHistoryInterface.getTotal)))
    (setv self.numberOfOrdersLong (int numberOfOrders))
    None)
  (defn getNumberOfOrders [self]
    (return self.numberOfOrdersLong))
  (defn getSubTotal [self]
    (import org.allbinary.business.user.commerce.money.Money [Money])
    (return self.subTotalMoney))
  (defn getShippingCost [self]
    (import org.allbinary.business.user.commerce.money.Money [Money])
    (return self.shippingCostMoney))
  (defn getTaxes [self]
    (import org.allbinary.business.user.commerce.money.Money [Money])
    (return self.taxesMoney))
  (defn getTotal [self]
    (import org.allbinary.business.user.commerce.money.Money [Money])
    (return self.totalMoney))
  (defn toHashMap [self]
    (import org.allbinary.business.context.modules.storefront.statistics.orders.history.StoreFrontOrdersHistoryStatisticsData [StoreFrontOrdersHistoryStatisticsData])
    (import java.util.HashMap [HashMap])
    (import org.allbinary.logic.StdUtil [StdUtil])
    (setv hashMap (. (StdUtil.getInstance) (createHashMap)))
    (setv storeFrontOrdersHistoryStatisticsData (StoreFrontOrdersHistoryStatisticsData.getInstance))
    (hashMap.put storeFrontOrdersHistoryStatisticsData.NUMBEROFORDERS (str (self.getNumberOfOrders)))
    (hashMap.put storeFrontOrdersHistoryStatisticsData.SUBTOTAL (str (self.getSubTotal)))
    (hashMap.put storeFrontOrdersHistoryStatisticsData.SHIPPINGCOST (str (self.getShippingCost)))
    (hashMap.put storeFrontOrdersHistoryStatisticsData.TAXES (str (self.getTaxes)))
    (hashMap.put storeFrontOrdersHistoryStatisticsData.TOTAL (str (self.getTotal)))
    (return hashMap))
  (defn toVector [self]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (return None))
  (defn getKey [self]
    (return None)))

; from java.util.HashMap import HashMap
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD
; from org.allbinary.business.context.modules.storefront.StoreFrontInterface import StoreFrontInterface
; from org.allbinary.business.user.commerce.inventory.order.OrderHistoryInterface import OrderHistoryInterface
; from org.allbinary.business.user.commerce.money.Money import Money
; from org.allbinary.data.tables.user.commerce.inventory.order.OrderHistoryEntityFactory import OrderHistoryEntityFactory
; from org.allbinary.data.tables.user.commerce.inventory.order.OrderHistoryEntityInterface import OrderHistoryEntityInterface
; from org.allbinary.logic.StdUtil import StdUtil

