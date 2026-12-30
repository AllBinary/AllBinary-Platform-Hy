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
; package org.allbinary.business.user.commerce.inventory.item
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_super_call])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_bases])
(import org.allbinary.business.user.commerce.inventory.item.BasicItem [BasicItem])
(import org.allbinary.business.user.commerce.inventory.item.OrderItemInterface [OrderItemInterface])
(defclass [java_inherited_overloads] Item [#* (java_bases BasicItem OrderItemInterface)]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "group" None))
    (. (vars self) (setdefault "tax" None))
    (. (vars self) (setdefault "shippingType" None))
    (. (vars self) (setdefault "shippingCost" None))
    (. (vars self) (setdefault "shippedDate" None))
    (. (vars self) (setdefault "shippingAddress" None))
    (. (vars self) (setdefault "special" None))
    None)
  (defn _init_fields [self]
    (when (not-in "group" (vars self))
      (setv self.group None))
    (when (not-in "tax" (vars self))
      (setv self.tax None))
    (when (not-in "shippingType" (vars self))
      (setv self.shippingType None))
    (when (not-in "shippingCost" (vars self))
      (setv self.shippingCost None))
    (when (not-in "shippedDate" (vars self))
      (setv self.shippedDate None))
    (when (not-in "shippingAddress" (vars self))
      (setv self.shippingAddress None))
    (when (not-in "special" (vars self))
      (setv self.special None))
    None)
  (defn __init__ [self #* args]
    (cond
      (= (len args) 1)
        (__class__._constructor1 self #* args)
      (= (len args) 0)
        (__class__._constructor0 self #* args))
    None)
  (defn _constructor1 [self #^ HashMap itemHashMap]
    (__class__._java_defaults self)
    (import java.util.HashMap [HashMap])
    (import org.allbinary.business.user.commerce.money.MoneyException [MoneyException])
    (. (super) (__init__ itemHashMap))
    (__class__._init_fields self)
    (self.setData itemHashMap)
    None)
  (defn _constructor0 [self]
    (__class__._java_defaults self)
    (import org.allbinary.business.user.address.StreetAddress [StreetAddress])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (. (super) (__init__))
    (__class__._init_fields self)
    (setv EMPTY (. (StringUtil.getInstance) EMPTY_STRING))
    (setv self.group EMPTY)
    (setv self.tax EMPTY)
    (setv self.shippingType EMPTY)
    (setv self.shippingCost EMPTY)
    (setv self.shippingAddress (StreetAddress))
    None)
  (defn setData [self #^ HashMap itemHashMap]
    (import java.util.HashMap [HashMap])
    (import org.allbinary.business.user.address.ShippingAddressData [ShippingAddressData])
    (import org.allbinary.business.user.address.StreetAddress [StreetAddress])
    (import org.allbinary.business.user.address.StreetAddressData [StreetAddressData])
    (import org.allbinary.business.user.commerce.inventory.order.OrderHistoryData [OrderHistoryData])
    (import org.allbinary.business.user.commerce.shipping.ShippingMethodData [ShippingMethodData])
    (setv self.group (itemHashMap.get ShippingMethodData.GROUP))
    (setv self.tax (itemHashMap.get OrderHistoryData.TAX))
    (setv self.shippingType (itemHashMap.get ShippingMethodData.NAME))
    (setv self.shippingCost (itemHashMap.get ShippingMethodData.COST))
    (setv self.shippedDate (itemHashMap.get OrderHistoryData.SHIPPEDDATE))
    (itemHashMap.put StreetAddressData.NAME (itemHashMap.get ShippingAddressData.NAME))
    (itemHashMap.put StreetAddressData.STREET (itemHashMap.get ShippingAddressData.STREET))
    (itemHashMap.put StreetAddressData.CITY (itemHashMap.get ShippingAddressData.CITY))
    (itemHashMap.put StreetAddressData.STATE (itemHashMap.get ShippingAddressData.STATE))
    (itemHashMap.put StreetAddressData.CODE (itemHashMap.get ShippingAddressData.CODE))
    (itemHashMap.put StreetAddressData.COUNTRY (itemHashMap.get ShippingAddressData.COUNTRY))
    (setv self.shippingAddress (StreetAddress itemHashMap))
    None)
  (defn setGroup [self #^ str value]
    (setv self.group value)
    None)
  (defn setTax [self #^ str value]
    (setv self.tax value)
    None)
  (defn setShippingType [self #^ str value]
    (setv self.shippingType value)
    None)
  (defn setShippingCost [self #^ str value]
    (setv self.shippingCost value)
    None)
  (defn setShippingAddress [self #^ StreetAddress value]
    (import org.allbinary.business.user.address.StreetAddress [StreetAddress])
    (setv self.shippingAddress value)
    None)
  (defn setSpecial [self #^ str value]
    (setv self.special value)
    None)
  (defn getGroup [self]
    (return self.group))
  (defn getTax [self]
    (return self.tax))
  (defn getShippingType [self]
    (return self.shippingType))
  (defn getShippingCost [self]
    (return self.shippingCost))
  (defn getShippingAddress [self]
    (import org.allbinary.business.user.address.StreetAddress [StreetAddress])
    (return self.shippingAddress))
  (defn getSpecial [self]
    (return self.special))
  (defn toHashMap [self]
    (import java.util.HashMap [HashMap])
    (import org.allbinary.business.entry.EntryData [EntryData])
    (import org.allbinary.business.user.commerce.inventory.order.OrderHistoryData [OrderHistoryData])
    (import org.allbinary.business.user.commerce.shipping.ShippingMethodData [ShippingMethodData])
    (setv hashMap (java_super_call (super) "toHashMap"))
    (hashMap.put ShippingMethodData.GROUP self.group)
    (hashMap.put OrderHistoryData.TAX self.tax)
    (hashMap.put ShippingMethodData.NAME self.shippingType)
    (hashMap.put ShippingMethodData.COST self.shippingCost)
    (hashMap.put OrderHistoryData.SHIPPEDDATE self.shippedDate)
    (hashMap.put (. (EntryData.getInstance) SPECIAL) self.special)
    (return hashMap)))

; from java.util.HashMap import HashMap
; from org.allbinary.business.entry.EntryData import EntryData
; from org.allbinary.business.user.address.ShippingAddressData import ShippingAddressData
; from org.allbinary.business.user.address.StreetAddress import StreetAddress
; from org.allbinary.business.user.address.StreetAddressData import StreetAddressData
; from org.allbinary.business.user.commerce.inventory.order.OrderHistoryData import OrderHistoryData
; from org.allbinary.business.user.commerce.money.MoneyException import MoneyException
; from org.allbinary.business.user.commerce.shipping.ShippingMethodData import ShippingMethodData
; from org.allbinary.logic.string.StringUtil import StringUtil

