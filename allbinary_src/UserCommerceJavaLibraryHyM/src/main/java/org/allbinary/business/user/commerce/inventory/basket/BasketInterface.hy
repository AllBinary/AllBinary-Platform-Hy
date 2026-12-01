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
; Java interface
(import __future__ [annotations])
(defclass BasketInterface []
  (defn addItem [self id num]
    (raise (NotImplementedError)))
  (defn removeItem [self id]
    (raise (NotImplementedError)))
  (defn adjustItem [self id num]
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
  (defn getNumberOf [self product]
    (raise (NotImplementedError)))
  (defn getSubTotal [self]
    (import org.allbinary.business.user.commerce.money.Money [Money])
    (import org.allbinary.business.user.commerce.money.MoneyException [MoneyException])
    (raise (NotImplementedError))))

; from java.util.HashMap import HashMap
; from java.util.Set import Set
; from org.allbinary.business.user.commerce.money.Money import Money
; from org.allbinary.business.user.commerce.money.MoneyException import MoneyException

