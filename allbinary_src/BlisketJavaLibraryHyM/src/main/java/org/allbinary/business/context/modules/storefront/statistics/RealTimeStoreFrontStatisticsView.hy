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
(import org.allbinary.data.tree.dom.DomNodeInterface [DomNodeInterface])
(defclass RealTimeStoreFrontStatisticsView [DomNodeInterface]
  (defn _init_fields [self]
    (when (not-in "storeFrontStatisticsInterface" (vars self))
      (setv self.storeFrontStatisticsInterface None))
    (when (not-in "userRole" (vars self))
      (setv self.userRole None))
    None)
  (defn __init__ [self #^ StoreFrontStatisticsInterface storeFrontStatisticsInterface #^ UserRole userRole]
    (import org.allbinary.business.user.role.UserRole [UserRole])
    (__class__._init_fields self)
    (setv self.storeFrontStatisticsInterface storeFrontStatisticsInterface)
    (setv self.userRole userRole)
    None)
  (defn toXmlNode [self #^ Document document]
    (import org.allbinary.business.context.modules.storefront.statistics.StoreFrontStatisticsData [StoreFrontStatisticsData])
    (import org.allbinary.business.context.modules.storefront.statistics.advertisements.StoreFrontAdvertisementsStatisticsInterface [StoreFrontAdvertisementsStatisticsInterface])
    (import org.allbinary.business.context.modules.storefront.statistics.advertisements.StoreFrontAdvertisementsStatisticsView [StoreFrontAdvertisementsStatisticsView])
    (import org.allbinary.business.context.modules.storefront.statistics.inventory.StoreFrontInventoryStatisticsInterface [StoreFrontInventoryStatisticsInterface])
    (import org.allbinary.business.context.modules.storefront.statistics.inventory.StoreFrontInventoryStatisticsView [StoreFrontInventoryStatisticsView])
    (import org.allbinary.business.context.modules.storefront.statistics.orders.history.StoreFrontOrdersHistoryStatisticsInterface [StoreFrontOrdersHistoryStatisticsInterface])
    (import org.allbinary.business.context.modules.storefront.statistics.orders.history.StoreFrontOrdersHistoryStatisticsView [StoreFrontOrdersHistoryStatisticsView])
    (import org.allbinary.business.context.modules.storefront.statistics.users.StoreFrontUsersStatisticsInterface [StoreFrontUsersStatisticsInterface])
    (import org.allbinary.business.context.modules.storefront.statistics.users.StoreFrontUsersStatisticsView [StoreFrontUsersStatisticsView])
    (import org.allbinary.business.user.role.UserRoleFactory [UserRoleFactory])
    (import org.w3c.dom.Document [Document])
    (import org.w3c.dom.Node [Node])
    (setv node (document.createElement (. (StoreFrontStatisticsData.getInstance) NAME)))
    (setv storeFrontAdvertisementsStatisticsInterface (self.storeFrontStatisticsInterface.getAdvertisements))
    (setv storeFrontAdvertisementsStatisticsDomNodeInterface (StoreFrontAdvertisementsStatisticsView storeFrontAdvertisementsStatisticsInterface))
    (node.appendChild (storeFrontAdvertisementsStatisticsDomNodeInterface.toXmlNode document))
    (setv storeFrontInventoryStatisticsInterface (self.storeFrontStatisticsInterface.getInventory))
    (setv storeFrontInventoryStatisticsDomNodeInterface (StoreFrontInventoryStatisticsView storeFrontInventoryStatisticsInterface))
    (node.appendChild (storeFrontInventoryStatisticsDomNodeInterface.toXmlNode document))
    (setv storeFrontOrdersHistoryStatisticsInterface (self.storeFrontStatisticsInterface.getOrders))
    (setv storeFrontOrdersHistoryStatisticsDomNodeInterface (StoreFrontOrdersHistoryStatisticsView storeFrontOrdersHistoryStatisticsInterface))
    (node.appendChild (storeFrontOrdersHistoryStatisticsDomNodeInterface.toXmlNode document))
    (when (is self.userRole (. (UserRoleFactory.getInstance) ADMINISTRATOR))
      (setv storeFrontUsersStatisticsInterface (self.storeFrontStatisticsInterface.getUsers))
      (setv storeFrontUsersStatisticsDomNodeInterface (StoreFrontUsersStatisticsView storeFrontUsersStatisticsInterface))
      (node.appendChild (storeFrontUsersStatisticsDomNodeInterface.toXmlNode document)))
    (return node)))

; from org.allbinary.business.context.modules.storefront.statistics.advertisements.StoreFrontAdvertisementsStatisticsInterface import StoreFrontAdvertisementsStatisticsInterface
; from org.allbinary.business.context.modules.storefront.statistics.advertisements.StoreFrontAdvertisementsStatisticsView import StoreFrontAdvertisementsStatisticsView
; from org.allbinary.business.context.modules.storefront.statistics.inventory.StoreFrontInventoryStatisticsInterface import StoreFrontInventoryStatisticsInterface
; from org.allbinary.business.context.modules.storefront.statistics.inventory.StoreFrontInventoryStatisticsView import StoreFrontInventoryStatisticsView
; from org.allbinary.business.context.modules.storefront.statistics.orders.history.StoreFrontOrdersHistoryStatisticsInterface import StoreFrontOrdersHistoryStatisticsInterface
; from org.allbinary.business.context.modules.storefront.statistics.orders.history.StoreFrontOrdersHistoryStatisticsView import StoreFrontOrdersHistoryStatisticsView
; from org.allbinary.business.context.modules.storefront.statistics.users.StoreFrontUsersStatisticsInterface import StoreFrontUsersStatisticsInterface
; from org.allbinary.business.context.modules.storefront.statistics.users.StoreFrontUsersStatisticsView import StoreFrontUsersStatisticsView
; from org.allbinary.business.user.role.UserRole import UserRole
; from org.allbinary.business.user.role.UserRoleFactory import UserRoleFactory
; from org.w3c.dom.Document import Document
; from org.w3c.dom.Node import Node

