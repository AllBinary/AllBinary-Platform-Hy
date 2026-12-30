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
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass StoreFrontOrdersHistoryStatisticsData []
  (setv #^ StoreFrontOrdersHistoryStatisticsData instance None)
  (defn _init_fields [self]
    (setv self.NAME "STOREFRONT_ORDERS_HISTORY_STATISTICS_NAME")
    (setv self.NUMBEROFORDERS "STOREFRONT_ORDERS_HISTORY_STATISTICS_NUMBER_OF_ORDERS")
    (setv self.SUBTOTAL "STOREFRONT_ORDERS_HISTORY_STATISTICS_SUBTOTAL")
    (setv self.SHIPPINGCOST "STOREFRONT_ORDERS_HISTORY_STATISTICS_SHIPPINGCOST")
    (setv self.TAXES "STOREFRONT_ORDERS_HISTORY_STATISTICS_TAXES")
    (setv self.TOTAL "STOREFRONT_ORDERS_HISTORY_STATISTICS_TOTAL")
    None)
  (defn [staticmethod] getInstance []
    (return StoreFrontOrdersHistoryStatisticsData.instance))
  (defn __init__ [self]
    (__class__._init_fields self)
    None))

(defn _StoreFrontOrdersHistoryStatisticsData_instance []
  (return (StoreFrontOrdersHistoryStatisticsData)))

(lazy_static StoreFrontOrdersHistoryStatisticsData "instance" _StoreFrontOrdersHistoryStatisticsData_instance)

