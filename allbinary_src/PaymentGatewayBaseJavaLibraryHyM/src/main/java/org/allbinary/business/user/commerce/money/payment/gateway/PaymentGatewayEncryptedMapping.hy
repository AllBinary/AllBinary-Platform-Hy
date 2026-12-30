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
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import org.allbinary.data.tables.TableMappingInterface [TableMappingInterface])
(defclass PaymentGatewayEncryptedMapping [TableMappingInterface]
  (defn _init_fields [self]
    (when (not-in "paymentGatewayInterface" (vars self))
      (setv self.paymentGatewayInterface None))
    None)
  (defn __init__ [self #^ PaymentGatewayInterface paymentGatewayInterface]
    (__class__._init_fields self)
    (setv self.paymentGatewayInterface paymentGatewayInterface)
    None)
  (defn toHashMap [self]
    (import java.util.HashMap [HashMap])
    (return (self.paymentGatewayInterface.toHashMap True)))
  (defn toVector [self]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (return (self.paymentGatewayInterface.toVector True)))
  (defn getKey [self]
    (return (self.paymentGatewayInterface.getKey))))

; from java.util.HashMap import HashMap
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD

