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
; package org.allbinary.business.context.modules.storefront.statistics.inventory
(import __future__ [annotations])
(import org.allbinary.business.context.modules.storefront.statistics.inventory.StoreFrontInventoryStatisticsInterface [StoreFrontInventoryStatisticsInterface])
(defclass StoreFrontInventoryStatistics [StoreFrontInventoryStatisticsInterface]
  (defn _init_fields [self]
    (when (not-in "totalNumberOfItems" (vars self))
      (setv self.totalNumberOfItems 0))
    (when (not-in "totalInventorySaleValueMoney" (vars self))
      (setv self.totalInventorySaleValueMoney None))
    None)
  (defn __init__ [self storeFrontInterface]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.business.context.modules.storefront.StoreFrontInterface [StoreFrontInterface])
    (import org.allbinary.business.user.commerce.inventory.item.ItemInterface [ItemInterface])
    (import org.allbinary.business.user.commerce.money.Money [Money])
    (import org.allbinary.data.tables.user.commerce.inventory.item.InventoryEntityFactory [InventoryEntityFactory])
    (import org.allbinary.data.tables.user.commerce.inventory.item.InventoryEntityInterface [InventoryEntityInterface])
    (__class__._init_fields self)
    (setv self.totalInventorySaleValueMoney (Money))
    (setv inventoryEntityInterface (. (InventoryEntityFactory.getInstance) (getInventoryEntityInstance)))
    (setv itemVector (inventoryEntityInterface.getItems storeFrontInterface))
    (setv size (itemVector.size))
    (for [index (range 0 size)]
      (setv itemInterface (itemVector.get index))
      (setv numberInStock (int (str (itemInterface.getNumber))))
      (setv self.totalNumberOfItems (+ self.totalNumberOfItems numberInStock))
      (setv itemPriceMoney (itemInterface.getPrice))
      (itemPriceMoney.multiply numberInStock)
      (self.totalInventorySaleValueMoney.add (str itemPriceMoney)))
    None)
  (defn getNumber [self]
    (return (int self.totalNumberOfItems)))
  (defn getTotal [self]
    (import org.allbinary.business.user.commerce.money.Money [Money])
    (return self.totalInventorySaleValueMoney))
  (defn toHashMap [self]
    (import org.allbinary.business.context.modules.storefront.statistics.inventory.StoreFrontInventoryStatisticsData [StoreFrontInventoryStatisticsData])
    (import org.allbinary.business.context.modules.storefront.statistics.inventory.StoreFrontInventoryStatisticsData [StoreFrontInventoryStatisticsData])
    (import java.util.HashMap [HashMap])
    (import org.allbinary.logic.StdUtil [StdUtil])
    (setv hashMap (. (StdUtil.getInstance) (createHashMap)))
    (hashMap.put (. (StoreFrontInventoryStatisticsData.getInstance) NUMBEROFITEMS) (str (self.getNumber)))
    (hashMap.put (. (StoreFrontInventoryStatisticsData.getInstance) TOTALVALUE) (str (self.getTotal)))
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
; from org.allbinary.business.user.commerce.inventory.item.ItemInterface import ItemInterface
; from org.allbinary.business.user.commerce.money.Money import Money
; from org.allbinary.data.tables.user.commerce.inventory.item.InventoryEntityFactory import InventoryEntityFactory
; from org.allbinary.data.tables.user.commerce.inventory.item.InventoryEntityInterface import InventoryEntityInterface
; from org.allbinary.logic.StdUtil import StdUtil

