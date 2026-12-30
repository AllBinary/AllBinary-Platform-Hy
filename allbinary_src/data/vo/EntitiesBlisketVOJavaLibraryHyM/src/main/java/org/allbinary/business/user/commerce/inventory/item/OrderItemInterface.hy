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
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import org.allbinary.business.user.commerce.inventory.item.ItemInterface [ItemInterface])
; Java interface
(defclass [java_inherited_overloads] OrderItemInterface [ItemInterface]
  (defn setGroup [self #^ str value]
    (raise (NotImplementedError)))
  (defn setTax [self #^ str value]
    (raise (NotImplementedError)))
  (defn setShippingType [self #^ str value]
    (raise (NotImplementedError)))
  (defn setShippingCost [self #^ str value]
    (raise (NotImplementedError)))
  (defn setShippingAddress [self #^ StreetAddress value]
    (import org.allbinary.business.user.address.StreetAddress [StreetAddress])
    (raise (NotImplementedError)))
  (defn setSpecial [self #^ str value]
    (raise (NotImplementedError)))
  (defn getGroup [self]
    (raise (NotImplementedError)))
  (defn getTax [self]
    (raise (NotImplementedError)))
  (defn getShippingType [self]
    (raise (NotImplementedError)))
  (defn getShippingCost [self]
    (raise (NotImplementedError)))
  (defn getShippingAddress [self]
    (import org.allbinary.business.user.address.StreetAddress [StreetAddress])
    (raise (NotImplementedError)))
  (defn getSpecial [self]
    (raise (NotImplementedError))))

; from org.allbinary.business.user.address.StreetAddress import StreetAddress

