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
; package org.allbinary.business.user.commerce.money.payment.types
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(defclass BasicPaymentType []
  (defn _init_fields [self]
    (when (not-in "name" (vars self))
      (setv self.name None))
    (when (not-in "value" (vars self))
      (setv self.value None))
    (when (not-in "paymentGatewayInterfaceFactoryInterface" (vars self))
      (setv self.paymentGatewayInterfaceFactoryInterface None))
    (when (not-in "paymentGatewayDomNodeFactoryInterface" (vars self))
      (setv self.paymentGatewayDomNodeFactoryInterface None))
    None)
  (defn __init__ [self #* args]
    (cond
      (= (len args) 1)
        (__class__._constructor1 self #* args)
      (= (len args) 3)
        (__class__._constructor3 self #* args))
    None)
  (defn _constructor1 [self #^ str paymentMethod]
    (__class__._init_fields self)
    (self.init paymentMethod)
    None)
  (defn _constructor3 [self #^ str paymentMethod #^ PaymentGatewayInterfaceFactoryInterface paymentGatewayInterfaceFactoryInterface #^ PaymentGatewayDomNodeFactoryInterface paymentGatewayDomNodeFactoryInterface]
    (import org.allbinary.business.user.commerce.money.payment.gateway.PaymentGatewayInterfaceFactoryInterface [PaymentGatewayInterfaceFactoryInterface])
    (import org.allbinary.business.user.commerce.money.payment.gateway.modules.gateway.PaymentGatewayDomNodeFactoryInterface [PaymentGatewayDomNodeFactoryInterface])
    (__class__._init_fields self)
    (self.init paymentMethod)
    (setv self.paymentGatewayInterfaceFactoryInterface paymentGatewayInterfaceFactoryInterface)
    (setv self.paymentGatewayDomNodeFactoryInterface paymentGatewayDomNodeFactoryInterface)
    None)
  (defn init [self #^ str paymentMethod]
    (import org.allbinary.business.user.commerce.money.payment.types.BasicPaymentTypeUtil [BasicPaymentTypeUtil])
    (import java.util.HashMap [HashMap])
    (import org.allbinary.logic.StdUtil [StdUtil])
    (import org.allbinary.logic.io.path.AbPathData [AbPathData])
    (import org.allbinary.logic.string.regex.replace.Replace [Replace])
    (import org.allbinary.string.CommonSeps [CommonSeps])
    (setv hashMap (. (StdUtil.getInstance) (createHashMap)))
    (setv UNDERSCORE "_")
    (hashMap.put (. (CommonSeps.getInstance) SPACE) UNDERSCORE)
    (hashMap.put (. (AbPathData.getInstance) EXTENSION_SEP) UNDERSCORE)
    (hashMap.put "-" UNDERSCORE)
    (setv replace (Replace hashMap))
    (setv self.name (replace.all paymentMethod))
    (setv self.value paymentMethod)
    (. (BasicPaymentTypeUtil.getInstance) (add self))
    None)
  (defn getName [self]
    (return self.name))
  (defn getValue [self]
    (return self.value))
  (defn getPaymentGatewayInterfaceFactoryInterface [self]
    (import org.allbinary.business.user.commerce.money.payment.gateway.PaymentGatewayInterfaceFactoryInterface [PaymentGatewayInterfaceFactoryInterface])
    (when (is self.paymentGatewayInterfaceFactoryInterface None)
      (raise (Exception "PaymentGatewayInterfaceFactoryInterface is Null")))
    (return self.paymentGatewayInterfaceFactoryInterface))
  (defn getPaymentGatewayDomNodeFactoryInterface [self]
    (import org.allbinary.business.user.commerce.money.payment.gateway.modules.gateway.PaymentGatewayDomNodeFactoryInterface [PaymentGatewayDomNodeFactoryInterface])
    (when (is self.paymentGatewayDomNodeFactoryInterface None)
      (raise (Exception "PaymentGatewayDomNodeFactoryInterface is Null")))
    (return self.paymentGatewayDomNodeFactoryInterface))
  (defn getKey [self]
    (return (self.getName)))
  (defn toVector [self]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (setv vector (BasicArrayListD))
    (vector.add self.name)
    (vector.add self.value)
    (return vector))
  (defn toHashMap [self]
    (import java.util.HashMap [HashMap])
    (import org.allbinary.business.user.commerce.money.payment.gateway.PaymentGatewayData [PaymentGatewayData])
    (import org.allbinary.logic.StdUtil [StdUtil])
    (setv hashMap (. (StdUtil.getInstance) (createHashMap)))
    (hashMap.put (str PaymentGatewayData.NAME) self.name)
    (hashMap.put (str PaymentGatewayData.VALUE) self.value)
    (return hashMap))
  (defn toString [self]
    (return self.name))
  (defn __str__ [self]
    (return (self.toString))))

; from java.util.HashMap import HashMap
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD
; from org.allbinary.business.user.commerce.money.payment.gateway.PaymentGatewayData import PaymentGatewayData
; from org.allbinary.business.user.commerce.money.payment.gateway.PaymentGatewayInterfaceFactoryInterface import PaymentGatewayInterfaceFactoryInterface
; from org.allbinary.business.user.commerce.money.payment.gateway.modules.gateway.PaymentGatewayDomNodeFactoryInterface import PaymentGatewayDomNodeFactoryInterface
; from org.allbinary.logic.StdUtil import StdUtil
; from org.allbinary.logic.io.path.AbPathData import AbPathData
; from org.allbinary.logic.string.regex.replace.Replace import Replace
; from org.allbinary.string.CommonSeps import CommonSeps

