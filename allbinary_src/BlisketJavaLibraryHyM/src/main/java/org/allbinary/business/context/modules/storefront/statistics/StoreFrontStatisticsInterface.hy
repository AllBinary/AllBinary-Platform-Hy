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
; Java interface
(import __future__ [annotations])
(defclass StoreFrontStatisticsInterface []
  (defn getAdvertisements [self]
    (import org.allbinary.business.context.modules.storefront.statistics.advertisements.StoreFrontAdvertisementsStatisticsInterface [StoreFrontAdvertisementsStatisticsInterface])
    (raise (NotImplementedError)))
  (defn getUsers [self]
    (import org.allbinary.business.context.modules.storefront.statistics.users.StoreFrontUsersStatisticsInterface [StoreFrontUsersStatisticsInterface])
    (raise (NotImplementedError)))
  (defn getInventory [self]
    (import org.allbinary.business.context.modules.storefront.statistics.inventory.StoreFrontInventoryStatisticsInterface [StoreFrontInventoryStatisticsInterface])
    (raise (NotImplementedError)))
  (defn getOrders [self]
    (import org.allbinary.business.context.modules.storefront.statistics.orders.history.StoreFrontOrdersHistoryStatisticsInterface [StoreFrontOrdersHistoryStatisticsInterface])
    (raise (NotImplementedError))))

; from org.allbinary.business.context.modules.storefront.statistics.advertisements.StoreFrontAdvertisementsStatisticsInterface import StoreFrontAdvertisementsStatisticsInterface
; from org.allbinary.business.context.modules.storefront.statistics.inventory.StoreFrontInventoryStatisticsInterface import StoreFrontInventoryStatisticsInterface
; from org.allbinary.business.context.modules.storefront.statistics.orders.history.StoreFrontOrdersHistoryStatisticsInterface import StoreFrontOrdersHistoryStatisticsInterface
; from org.allbinary.business.context.modules.storefront.statistics.users.StoreFrontUsersStatisticsInterface import StoreFrontUsersStatisticsInterface

