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
; package org.allbinary.business.user.commerce.inventory.basket
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import java.lang.JavaRuntimeStatic [java_index_of java_trim java_new_string java_string_call java_parse_int])
(import java.lang.JavaRuntimeStatic [java_bases])
; from java.io.Serializable import Serializable
(import org.allbinary.business.user.commerce.inventory.basket.BasketInterface [BasketInterface])
(defclass Basket [#* (java_bases BasketInterface object)]
  (defn _init_fields [self]
    (import org.allbinary.logic.StdUtil [StdUtil])
    (setv self.items (. (StdUtil.getInstance) (createHashMap)))
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn addItem [self #^ str id #^ str num]
    (if (self.items.containsKey id)
      (do
        (setv oldNumStr (java_new_string (self.items.get id)))
        (setv oldNumInt (int oldNumStr))
        (setv numInt (int num))
        (setv newNumInt (int (if (and (<= (setx _jw (+ (int oldNumInt) (int numInt))) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000))))
        (self.items.put id (str newNumInt)))
      (self.items.put id num))
    None)
  (defn removeItem [self #^ str id]
    (self.items.remove id)
    None)
  (defn adjustItem [self #^ str id #^ str num]
    (if (> (int (int num)) 0)
      (self.items.put id num)
      (self.items.remove id))
    None)
  (defn getTotalWeight [self]
    (import java.util.HashMap [HashMap])
    (import java.util.Set [Set])
    (import org.allbinary.business.user.commerce.money.Money [Money])
    (import org.allbinary.data.tables.user.commerce.inventory.item.InventoryEntity [InventoryEntity])
    (setv itemsAndNumberInBasket (self.getItems))
    (setv totalWeight (Money))
    (when (> (itemsAndNumberInBasket.size) 0)
      (setv items (itemsAndNumberInBasket.keySet))
      (setv product None)
      (setv weightFloat None)
      (setv itemArray (items.toArray))
      (setv size (len itemArray))
      (for [index (range 0 size)]
        (setv product (java_new_string (get itemArray index)))
        (setv weightFloat (float (. (InventoryEntity) (getWeight product))))
        (setv weightFloat (float (* (float (self.getNumberOf product)) (float weightFloat))))
        ((if (= (. (type totalWeight) __name__) "Money") (getattr totalWeight "add_j1_2" totalWeight.add) totalWeight.add) (str weightFloat))))
    (return (str totalWeight)))
  (defn getNumberOfItems [self]
    (return (int (self.items.size))))
  (defn getIds [self]
    (import java.util.Set [Set])
    (setv set (self.items.keySet))
    (return set))
  (defn getItems [self]
    (import java.util.HashMap [HashMap])
    (return self.items))
  (defn getNumberOf [self #^ str product]
    (setv numStr (self.items.get product))
    (return (int numStr)))
  (defn getSubTotal [self]
    (import java.util.HashMap [HashMap])
    (import java.util.Set [Set])
    (import org.allbinary.business.user.commerce.inventory.item.ItemInterface [ItemInterface])
    (import org.allbinary.business.user.commerce.money.Money [Money])
    (import org.allbinary.business.user.commerce.money.MoneyException [MoneyException])
    (import org.allbinary.data.tables.user.commerce.inventory.item.InventoryEntity [InventoryEntity])
    (import org.allbinary.data.tables.user.commerce.inventory.item.InventoryEntityFactory [InventoryEntityFactory])
    (setv itemsAndNumberInBasket (self.getItems))
    (setv subTotal (Money))
    (when (> (itemsAndNumberInBasket.size) 0)
      (setv items (itemsAndNumberInBasket.keySet))
      (setv inventoryEntityFactory (InventoryEntityFactory.getInstance))
      (setv inventoryEntity (inventoryEntityFactory.getInventoryEntityInstance))
      (setv itemArray (items.toArray))
      (setv size (len itemArray))
      (for [index (range 0 size)]
        (setv product (java_new_string (get itemArray index)))
        (setv itemInterface (inventoryEntity.getItem product))
        (setv productTotal (itemInterface.getPrice))
        ((if (= (. (type productTotal) __name__) "Money") (getattr productTotal "multiply_j1_2" productTotal.multiply) productTotal.multiply) (int (self.getNumberOf product)))
        ((if (= (. (type subTotal) __name__) "Money") (getattr subTotal "add_j1_2" subTotal.add) subTotal.add) (str productTotal))))
    (return subTotal)))

; from java.util.HashMap import HashMap
; from java.util.Set import Set
; from org.allbinary.business.user.commerce.inventory.item.ItemInterface import ItemInterface
; from org.allbinary.business.user.commerce.money.Money import Money
; from org.allbinary.business.user.commerce.money.MoneyException import MoneyException
; from org.allbinary.data.tables.user.commerce.inventory.item.InventoryEntity import InventoryEntity
; from org.allbinary.data.tables.user.commerce.inventory.item.InventoryEntityFactory import InventoryEntityFactory
; from org.allbinary.logic.StdUtil import StdUtil

