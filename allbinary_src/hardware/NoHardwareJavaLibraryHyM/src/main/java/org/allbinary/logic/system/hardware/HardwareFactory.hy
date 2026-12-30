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
; package org.allbinary.logic.system.hardware
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass HardwareFactory []
  (setv #^ HardwareFactory instance None)
  (defn _init_fields [self]
    (setv self.SINGLETON (NoHardware.getInstance))
    None)
  (defn [staticmethod] getInstance_j0 []
    (return HardwareFactory.instance))
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn getInstance_j1 [self #^ OperatingSystemInterface os]
    (import org.allbinary.logic.system.os.OperatingSystemInterface [OperatingSystemInterface])
    (try
      (return self.SINGLETON)
      (except [e Exception]
        (raise e)))
    None)
  (defn getInstance [[self None] #* args]
    (when (and (is self None) (not args))
      (return (__class__.getInstance_j0)))
    (setv implementation (__class__.__dict__.get (+ "getInstance_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (getInstance #* args)))))

; from org.allbinary.logic.system.os.OperatingSystemInterface import OperatingSystemInterface
(import org.allbinary.logic.system.hardware.NoHardware [NoHardware])
(defn _HardwareFactory_instance []
  (return (HardwareFactory)))

(lazy_static HardwareFactory "instance" _HardwareFactory_instance)

