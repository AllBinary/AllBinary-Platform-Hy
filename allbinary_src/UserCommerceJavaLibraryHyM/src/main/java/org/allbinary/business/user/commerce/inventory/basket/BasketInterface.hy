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
; Java interface
(defclass BasketInterface []
  (defn addItem [self #^ str id #^ str num]
    (raise (NotImplementedError)))
  (defn removeItem [self #^ str id]
    (raise (NotImplementedError)))
  (defn adjustItem [self #^ str id #^ str num]
    (raise (NotImplementedError)))
  (defn getTotalWeight [self]
    (raise (NotImplementedError)))
  (defn getNumberOfItems [self]
    (raise (NotImplementedError)))
  (defn getIds [self]
    (import java.util.Set [Set])
    (raise (NotImplementedError)))
  (defn getItems [self]
    (import java.util.HashMap [HashMap])
    (raise (NotImplementedError)))
  (defn getNumberOf [self #^ str product]
    (raise (NotImplementedError)))
  (defn getSubTotal [self]
    (import org.allbinary.business.user.commerce.money.Money [Money])
    (import org.allbinary.business.user.commerce.money.MoneyException [MoneyException])
    (raise (NotImplementedError))))

; from java.util.HashMap import HashMap
; from java.util.Set import Set
; from org.allbinary.business.user.commerce.money.Money import Money
; from org.allbinary.business.user.commerce.money.MoneyException import MoneyException

