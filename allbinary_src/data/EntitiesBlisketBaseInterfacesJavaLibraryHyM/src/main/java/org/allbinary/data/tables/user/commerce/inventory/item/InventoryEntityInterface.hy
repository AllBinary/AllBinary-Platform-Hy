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
; package org.allbinary.data.tables.user.commerce.inventory.item
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import org.allbinary.data.tables.BasicDataTableInterface [BasicDataTableInterface])
; Java interface
(defclass [java_inherited_overloads] InventoryEntityInterface [BasicDataTableInterface]
  (defn getItem [self id]
    (import org.allbinary.business.user.commerce.inventory.item.ItemInterface [ItemInterface])
    (import org.allbinary.business.user.commerce.money.MoneyException [MoneyException])
    (raise (NotImplementedError)))
  (defn getItems [self storeFrontInterface]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.business.context.modules.storefront.StoreFrontInterface [StoreFrontInterface])
    (raise (NotImplementedError)))
  (defn getWeight [self id]
    (raise (NotImplementedError)))
  (defn deleteWhere [self key value]
    (raise (NotImplementedError)))
  (defn insert [self values]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (raise (NotImplementedError)))
  (defn update [self updatedValues]
    (import java.util.HashMap [HashMap])
    (raise (NotImplementedError))))

; from java.util.HashMap import HashMap
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD
; from org.allbinary.business.context.modules.storefront.StoreFrontInterface import StoreFrontInterface
; from org.allbinary.business.user.commerce.inventory.item.ItemInterface import ItemInterface
; from org.allbinary.business.user.commerce.money.MoneyException import MoneyException

