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
; package org.allbinary.business.user.commerce.money.payment.gateway
; from java.io.Serializable import Serializable
(import __future__ [annotations])
(defclass PaymentGatewayPrimaryKey [object]
  (defn _init_fields [self]
    (when (not-in "storeName" (vars self))
      (setv self.storeName None))
    (when (not-in "name" (vars self))
      (setv self.name None))
    None)
  (defn __init__ [self storeName gatewayName]
    (__class__._init_fields self)
    (self.setStoreName storeName)
    (self.setName gatewayName)
    None)
  (defn getStoreName [self]
    (return self.storeName))
  (defn setStoreName [self storeName]
    (setv self.storeName storeName)
    None)
  (defn getName [self]
    (return self.name))
  (defn setName [self name]
    (setv self.name name)
    None)
  (defn toString [self]
    (import org.allbinary.business.context.modules.storefront.StoreFront [StoreFront])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.string.CommonSeps [CommonSeps])
    (setv stringBuffer (StringMaker))
    (stringBuffer.append (. (__import__ "java.lang.JavaRuntimeStatic" :fromlist ["java_class_name"]) (java_class_name PaymentGatewayPrimaryKey)))
    (stringBuffer.append (. (__import__ "java.lang.JavaRuntimeStatic" :fromlist ["java_class_name"]) (java_class_name StoreFront)))
    (stringBuffer.append " =")
    (stringBuffer.append (self.getStoreName))
    (stringBuffer.append (. (CommonSeps.getInstance) SPACE))
    (stringBuffer.append (. (__import__ "java.lang.JavaRuntimeStatic" :fromlist ["java_class_name"]) (java_class_name PaymentGateway)))
    (stringBuffer.append "=")
    (stringBuffer.append (self.getName))
    (return (str stringBuffer)))
  (defn __str__ [self]
    (return (self.toString))))

; from org.allbinary.business.context.modules.storefront.StoreFront import StoreFront
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.string.CommonSeps import CommonSeps

