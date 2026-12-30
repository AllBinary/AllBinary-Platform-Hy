; 
; AllBinary Open License Version 1 
; Copyright (c) 2025 AllBinary 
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
; package org.allbinary.logic.system.hardware.components.interfaces
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(import org.allbinary.logic.system.hardware.components.interfaces.HardwareComponentInterface [HardwareComponentInterface])
(defclass NoHardwareComponent [HardwareComponentInterface]
  (setv #^ NoHardwareComponent instance None)
  (defn [staticmethod] getInstance []
    (return NoHardwareComponent.instance))
  (defn compareTo [self #^ HardwareComponentInterface componentInterface]
    (when (is self componentInterface)
      (return True))
    (return False))
  (defn toString [self]
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (return (. (StringUtil.getInstance) NULL_STRING)))
  (defn __str__ [self]
    (return (self.toString))))

; from org.allbinary.logic.string.StringUtil import StringUtil
(defn _NoHardwareComponent_instance []
  (return (NoHardwareComponent)))

(lazy_static NoHardwareComponent "instance" _NoHardwareComponent_instance)

