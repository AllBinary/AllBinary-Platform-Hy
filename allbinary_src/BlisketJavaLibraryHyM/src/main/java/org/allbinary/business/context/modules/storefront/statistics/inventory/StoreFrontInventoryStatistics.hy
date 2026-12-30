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
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import java.lang.JavaRuntimeStatic [java_index_of java_trim java_new_string java_string_call java_parse_int])
(import org.allbinary.business.context.modules.storefront.statistics.inventory.StoreFrontInventoryStatisticsInterface [StoreFrontInventoryStatisticsInterface])
(defclass StoreFrontInventoryStatistics [StoreFrontInventoryStatisticsInterface]
  (defn _init_fields [self]
    (when (not-in "totalNumberOfItems" (vars self))
      (setv self.totalNumberOfItems 0))
    (when (not-in "totalInventorySaleValueMoney" (vars self))
      (setv self.totalInventorySaleValueMoney None))
    None)
  (defn __init__ [self #^ StoreFrontInterface storeFrontInterface]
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
      (setv numberInStock (int (int (itemInterface.getNumber))))
      (setv self.totalNumberOfItems (if (and (<= (setx _jw (+ self.totalNumberOfItems numberInStock)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x8000000000000000) 0xffffffffffffffff) 0x8000000000000000)))
      (setv itemPriceMoney (itemInterface.getPrice))
      ((if (= (. (type itemPriceMoney) __name__) "Money") (getattr itemPriceMoney "multiply_j1_2" itemPriceMoney.multiply) itemPriceMoney.multiply) numberInStock)
      ((if (= (. (type self.totalInventorySaleValueMoney) __name__) "Money") (getattr self.totalInventorySaleValueMoney "add_j1_2" self.totalInventorySaleValueMoney.add) self.totalInventorySaleValueMoney.add) (str itemPriceMoney)))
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

