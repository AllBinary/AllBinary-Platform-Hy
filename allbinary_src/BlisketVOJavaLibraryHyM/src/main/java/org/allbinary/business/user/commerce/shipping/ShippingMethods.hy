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
; package org.allbinary.business.user.commerce.shipping
(import __future__ [annotations])
(import org.allbinary.business.user.commerce.shipping.ShippingMethodsInterface [ShippingMethodsInterface])
(defclass ShippingMethods [ShippingMethodsInterface]
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.commonStrings (CommonStrings.getInstance))
    (when (not-in "shippingVector" (vars self))
      (setv self.shippingVector None))
    (when (not-in "defaultShippingMethodInterface" (vars self))
      (setv self.defaultShippingMethodInterface None))
    None)
  (defn __init__ [self abeClientInformation storeFrontInterface]
    (import org.allbinary.business.user.commerce.shipping.ShippingMethodsFactory [ShippingMethodsFactory])
    (import org.allbinary.business.user.commerce.shipping.ShippingMethodsFactory [ShippingMethodsFactory])
    (import org.allbinary.business.context.modules.storefront.StoreFrontInterface [StoreFrontInterface])
    (import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface [AbeClientInformationInterface])
    (__class__._init_fields self)
    (setv self.defaultShippingMethodInterface (. (ShippingMethodsFactory abeClientInformation storeFrontInterface) (getDefaultInstance)))
    (setv self.shippingVector (. (ShippingMethodsFactory abeClientInformation storeFrontInterface) (getInstance)))
    None)
  (defn get [self]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (return self.shippingVector))
  (defn getShippingInterface [self name]
    (import org.allbinary.business.user.commerce.shipping.modules.ShippingInterface [ShippingInterface])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (setv shipping None)
    (setv size (self.shippingVector.size))
    (for [index (range 0 size)]
      (setv shipping (self.shippingVector.get index))
      (when (= (- (> name (shipping.getName)) (< name (shipping.getName))) 0)
        (return shipping)))
    (setv error (+ "Error Finding Shipping: " name))
    (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SHIPPINGERROR))
      (self.logUtil.putF self.commonStrings.EXCEPTION self "getShippingInterface(String name)"))
    (raise (Exception error)))
  (defn getDefault [self]
    (import org.allbinary.business.user.commerce.shipping.modules.ShippingInterface [ShippingInterface])
    (return self.defaultShippingMethodInterface)))

; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD
; from org.allbinary.business.context.modules.storefront.StoreFrontInterface import StoreFrontInterface
; from org.allbinary.business.user.commerce.shipping.modules.ShippingInterface import ShippingInterface
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.system.security.licensing.AbeClientInformationInterface import AbeClientInformationInterface
; from org.allbinary.string.CommonStrings import CommonStrings
; from org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory import LogConfigTypeFactory
; from org.allbinary.logic.communication.log.config.type.LogConfigTypes import LogConfigTypes

