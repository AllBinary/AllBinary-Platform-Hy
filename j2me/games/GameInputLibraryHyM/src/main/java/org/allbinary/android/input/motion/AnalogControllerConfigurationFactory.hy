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
; package org.allbinary.android.input.motion
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass AnalogControllerConfigurationFactory []
  (setv #^ AnalogControllerConfigurationFactory instance None)
  (defn _init_fields [self]
    (import org.allbinary.android.input.motion.event.AnalogControllerConfigurationEvent [AnalogControllerConfigurationEvent])
    (import org.allbinary.logic.math.ScaleFactorFactory [ScaleFactorFactory])
    (setv self.SCALE_FACTOR (. (ScaleFactorFactory.getInstance) DEFAULT_SCALE_FACTOR))
    (setv self.SCALE_VALUE (. (ScaleFactorFactory.getInstance) DEFAULT_SCALE_VALUE))
    (when (not-in "available" (vars self))
      (setv self.available False))
    (setv self.analogControllerConfigurationEvent (AnalogControllerConfigurationEvent self))
    None)
  (defn [staticmethod] getInstance []
    (return AnalogControllerConfigurationFactory.instance))
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn isAvailable [self]
    (return self.available))
  (defn setAvailable [self #^ bool available]
    (import org.allbinary.android.input.motion.event.AnalogControllerConfigurationEventHandler [AnalogControllerConfigurationEventHandler])
    (setv self.available available)
    (. (AnalogControllerConfigurationEventHandler.getInstance) (fireEvent self.analogControllerConfigurationEvent))
    None))

; from org.allbinary.android.input.motion.event.AnalogControllerConfigurationEvent import AnalogControllerConfigurationEvent
; from org.allbinary.android.input.motion.event.AnalogControllerConfigurationEventHandler import AnalogControllerConfigurationEventHandler
; from org.allbinary.logic.math.ScaleFactorFactory import ScaleFactorFactory
(defn _AnalogControllerConfigurationFactory_instance []
  (return (AnalogControllerConfigurationFactory)))

(lazy_static AnalogControllerConfigurationFactory "instance" _AnalogControllerConfigurationFactory_instance)

