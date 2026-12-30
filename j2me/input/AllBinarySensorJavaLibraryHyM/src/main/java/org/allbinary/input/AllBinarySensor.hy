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
; package org.allbinary.input
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(import org.allbinary.input.AllBinarySensorListener [AllBinarySensorListener])
(defclass AllBinarySensor [AllBinarySensorListener]
  (setv #^ AllBinarySensor NULL_ALLBINARY_SENSOR None)
  (setv #^ int max 100)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.commonStrings (CommonStrings.getInstance))
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn init [self]
    None)
  (defn update [self]
    None)
  (defn [staticmethod] setMax [#^ int max]
    (setv AllBinarySensor.max max)
    None)
  (defn [staticmethod] getMax []
    (return AllBinarySensor.max))
  (defn getId [self]
    (return (AllBinarySensor.getMax)))
  (defn shutdown [self]
    (self.logUtil.putF self.commonStrings.START self "shutdown")
    None)
  (defn onSensorChange [self]
    (import org.allbinary.logic.communication.log.ForcedLogUtil [ForcedLogUtil])
    (ForcedLogUtil.log self.commonStrings.NOT_IMPLEMENTED self)
    None))

; from org.allbinary.logic.communication.log.ForcedLogUtil import ForcedLogUtil
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.string.CommonStrings import CommonStrings
(defn _AllBinarySensor_NULL_ALLBINARY_SENSOR []
  (return (AllBinarySensor)))

(lazy_static AllBinarySensor "NULL_ALLBINARY_SENSOR" _AllBinarySensor_NULL_ALLBINARY_SENSOR)

