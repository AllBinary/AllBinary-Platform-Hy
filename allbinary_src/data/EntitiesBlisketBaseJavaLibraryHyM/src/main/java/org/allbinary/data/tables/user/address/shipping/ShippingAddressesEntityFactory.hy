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
; package org.allbinary.data.tables.user.address.shipping
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass ShippingAddressesEntityFactory []
  (setv #^ ShippingAddressesEntityFactory instance None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    None)
  (defn [staticmethod] getInstance_j0 []
    (return ShippingAddressesEntityFactory.instance))
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn getInstance_j1 [self #^ str userName]
    (import org.allbinary.data.tables.user.address.shipping.ShippingAddressesEntity [ShippingAddressesEntity])
    (import org.allbinary.data.tables.user.address.StreetAddressesEntity [StreetAddressesEntity])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (return (ShippingAddressesEntity userName))
      (except [e Exception]
        (setv commonStrings (CommonStrings.getInstance))
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) ENTITYFACTORYERROR))
          (self.logUtil.put commonStrings.EXCEPTION self "getShippingAddressesEntityInstance()" e))
        (return None)))
    None)
  (defn getInstance [[self None] #* args]
    (when (and (is self None) (not args))
      (return (__class__.getInstance_j0)))
    (setv implementation (__class__.__dict__.get (+ "getInstance_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (getInstance #* args)))))

; from org.allbinary.data.tables.user.address.StreetAddressesEntity import StreetAddressesEntity
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.string.CommonStrings import CommonStrings
; from org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory import LogConfigTypeFactory
; from org.allbinary.logic.communication.log.config.type.LogConfigTypes import LogConfigTypes
(defn _ShippingAddressesEntityFactory_instance []
  (return (ShippingAddressesEntityFactory)))

(lazy_static ShippingAddressesEntityFactory "instance" _ShippingAddressesEntityFactory_instance)

