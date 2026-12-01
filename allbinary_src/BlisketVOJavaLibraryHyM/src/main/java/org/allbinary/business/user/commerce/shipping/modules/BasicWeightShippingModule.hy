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
; package org.allbinary.business.user.commerce.shipping.modules
(import __future__ [annotations])
(import org.allbinary.business.user.commerce.shipping.modules.ShippingInterface [ShippingInterface])
(defclass BasicWeightShippingModule [ShippingInterface]
  (defn _init_fields [self]
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (setv self.commonStrings (CommonStrings.getInstance))
    (setv self.name "Basic Shipping (5 to 7 working days)")
    (setv self.description "We will soon provide a variety of shipping methods.")
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn getCost [self order]
    (import org.allbinary.business.user.commerce.inventory.basket.BasketInterface [BasketInterface])
    (import org.allbinary.business.user.commerce.inventory.order.OrderInterface [OrderInterface])
    (import org.allbinary.business.user.commerce.money.Money [Money])
    (setv basket (order.getBasket))
    (setv money (Money))
    (money.add (basket.getTotalWeight))
    (money.multiply 1)
    (money.add "3.50")
    (return money))
  (defn getDescription [self]
    (return self.description))
  (defn getName [self]
    (return self.name)))

; from org.allbinary.business.user.commerce.inventory.basket.BasketInterface import BasketInterface
; from org.allbinary.business.user.commerce.inventory.order.OrderInterface import OrderInterface
; from org.allbinary.business.user.commerce.money.Money import Money
; from org.allbinary.string.CommonStrings import CommonStrings

