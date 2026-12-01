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
  (defn addItem [self id num]
    (if (self.items.containsKey id)
      (do
        (setv oldNumStr (str (self.items.get id)))
        (setv oldNumInt (str oldNumStr))
        (setv numInt (str num))
        (setv newNumInt (int (+ (int oldNumInt) (int numInt))))
        (self.items.put id (str newNumInt)))
      (self.items.put id num))
    None)
  (defn removeItem [self id]
    (self.items.remove id)
    None)
  (defn adjustItem [self id num]
    (if (> (int (str num)) 0)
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
        (setv product (str (get itemArray index)))
        (setv weightFloat (float (. (InventoryEntity) (getWeight product))))
        (setv weightFloat (float (* (float (self.getNumberOf product)) (float weightFloat))))
        (totalWeight.add (str weightFloat))))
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
  (defn getNumberOf [self product]
    (setv numStr (self.items.get product))
    (return (str numStr)))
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
        (setv product (str (get itemArray index)))
        (setv itemInterface (inventoryEntity.getItem product))
        (setv productTotal (itemInterface.getPrice))
        (productTotal.multiply (int (self.getNumberOf product)))
        (subTotal.add (str productTotal))))
    (return subTotal)))

; from java.util.HashMap import HashMap
; from java.util.Set import Set
; from org.allbinary.business.user.commerce.inventory.item.ItemInterface import ItemInterface
; from org.allbinary.business.user.commerce.money.Money import Money
; from org.allbinary.business.user.commerce.money.MoneyException import MoneyException
; from org.allbinary.data.tables.user.commerce.inventory.item.InventoryEntity import InventoryEntity
; from org.allbinary.data.tables.user.commerce.inventory.item.InventoryEntityFactory import InventoryEntityFactory
; from org.allbinary.logic.StdUtil import StdUtil

