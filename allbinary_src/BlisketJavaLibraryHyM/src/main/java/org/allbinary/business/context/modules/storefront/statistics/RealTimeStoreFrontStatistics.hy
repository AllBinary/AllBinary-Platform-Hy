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
; package org.allbinary.business.context.modules.storefront.statistics
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import org.allbinary.business.context.modules.storefront.statistics.StoreFrontStatisticsInterface [StoreFrontStatisticsInterface])
(defclass RealTimeStoreFrontStatistics [StoreFrontStatisticsInterface]
  (defn _init_fields [self]
    (when (not-in "storeFrontAdvertisementsStatisticsInterface" (vars self))
      (setv self.storeFrontAdvertisementsStatisticsInterface None))
    (when (not-in "storeFrontUsersStatisticsInterface" (vars self))
      (setv self.storeFrontUsersStatisticsInterface None))
    (when (not-in "storeFrontInventoryStatisticsInterface" (vars self))
      (setv self.storeFrontInventoryStatisticsInterface None))
    (when (not-in "storeFrontOrderHistoryStatisticsInterface" (vars self))
      (setv self.storeFrontOrderHistoryStatisticsInterface None))
    None)
  (defn __init__ [self #^ StoreFrontInterface storeFrontInterface]
    (import org.allbinary.business.context.modules.storefront.StoreFrontInterface [StoreFrontInterface])
    (import org.allbinary.business.context.modules.storefront.statistics.advertisements.StoreFrontAdvertisementsStatistics [StoreFrontAdvertisementsStatistics])
    (import org.allbinary.business.context.modules.storefront.statistics.advertisements.StoreFrontAdvertisementsStatisticsInterface [StoreFrontAdvertisementsStatisticsInterface])
    (import org.allbinary.business.context.modules.storefront.statistics.inventory.StoreFrontInventoryStatistics [StoreFrontInventoryStatistics])
    (import org.allbinary.business.context.modules.storefront.statistics.inventory.StoreFrontInventoryStatisticsInterface [StoreFrontInventoryStatisticsInterface])
    (import org.allbinary.business.context.modules.storefront.statistics.orders.history.StoreFrontOrdersHistoryStatistics [StoreFrontOrdersHistoryStatistics])
    (import org.allbinary.business.context.modules.storefront.statistics.orders.history.StoreFrontOrdersHistoryStatisticsInterface [StoreFrontOrdersHistoryStatisticsInterface])
    (import org.allbinary.business.context.modules.storefront.statistics.users.StoreFrontUsersStatistics [StoreFrontUsersStatistics])
    (import org.allbinary.business.context.modules.storefront.statistics.users.StoreFrontUsersStatisticsInterface [StoreFrontUsersStatisticsInterface])
    (__class__._init_fields self)
    (setv self.storeFrontAdvertisementsStatisticsInterface (StoreFrontAdvertisementsStatistics storeFrontInterface))
    (setv self.storeFrontUsersStatisticsInterface (StoreFrontUsersStatistics storeFrontInterface))
    (setv self.storeFrontInventoryStatisticsInterface (StoreFrontInventoryStatistics storeFrontInterface))
    (setv self.storeFrontOrderHistoryStatisticsInterface (StoreFrontOrdersHistoryStatistics storeFrontInterface))
    None)
  (defn getAdvertisements [self]
    (import org.allbinary.business.context.modules.storefront.statistics.advertisements.StoreFrontAdvertisementsStatisticsInterface [StoreFrontAdvertisementsStatisticsInterface])
    (return self.storeFrontAdvertisementsStatisticsInterface))
  (defn getUsers [self]
    (import org.allbinary.business.context.modules.storefront.statistics.users.StoreFrontUsersStatisticsInterface [StoreFrontUsersStatisticsInterface])
    (return self.storeFrontUsersStatisticsInterface))
  (defn getInventory [self]
    (import org.allbinary.business.context.modules.storefront.statistics.inventory.StoreFrontInventoryStatisticsInterface [StoreFrontInventoryStatisticsInterface])
    (return self.storeFrontInventoryStatisticsInterface))
  (defn getOrders [self]
    (import org.allbinary.business.context.modules.storefront.statistics.orders.history.StoreFrontOrdersHistoryStatisticsInterface [StoreFrontOrdersHistoryStatisticsInterface])
    (return self.storeFrontOrderHistoryStatisticsInterface)))

; from org.allbinary.business.context.modules.storefront.StoreFrontInterface import StoreFrontInterface
; from org.allbinary.business.context.modules.storefront.statistics.advertisements.StoreFrontAdvertisementsStatistics import StoreFrontAdvertisementsStatistics
; from org.allbinary.business.context.modules.storefront.statistics.advertisements.StoreFrontAdvertisementsStatisticsInterface import StoreFrontAdvertisementsStatisticsInterface
; from org.allbinary.business.context.modules.storefront.statistics.inventory.StoreFrontInventoryStatistics import StoreFrontInventoryStatistics
; from org.allbinary.business.context.modules.storefront.statistics.inventory.StoreFrontInventoryStatisticsInterface import StoreFrontInventoryStatisticsInterface
; from org.allbinary.business.context.modules.storefront.statistics.orders.history.StoreFrontOrdersHistoryStatistics import StoreFrontOrdersHistoryStatistics
; from org.allbinary.business.context.modules.storefront.statistics.orders.history.StoreFrontOrdersHistoryStatisticsInterface import StoreFrontOrdersHistoryStatisticsInterface
; from org.allbinary.business.context.modules.storefront.statistics.users.StoreFrontUsersStatistics import StoreFrontUsersStatistics
; from org.allbinary.business.context.modules.storefront.statistics.users.StoreFrontUsersStatisticsInterface import StoreFrontUsersStatisticsInterface

