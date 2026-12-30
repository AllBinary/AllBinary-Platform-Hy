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
(import org.allbinary.logic.system.hardware.HardwareInterface [HardwareInterface])
(defclass NoHardware [HardwareInterface]
  (setv #^ HardwareInterface instance None)
  (defn [staticmethod] getInstance []
    (return NoHardware.instance))
  (defn getComponent [self #^ int index]
    (import org.allbinary.logic.system.hardware.components.interfaces.HardwareComponentInterface [HardwareComponentInterface])
    (import org.allbinary.logic.system.hardware.components.interfaces.NoHardwareComponent [NoHardwareComponent])
    (return (NoHardwareComponent.getInstance)))
  (defn toString [self]
    (return "No Hardware"))
  (defn __str__ [self]
    (return (self.toString)))
  (defn compareTo [self #^ HardwareInterface hardwareInterface]
    (return True))
  (defn difference [self #^ HardwareInterface hardwareInterface]
    (import org.allbinary.logic.StdUtil [StdUtil])
    (import org.allbinary.util.ABHashtable [ABHashtable])
    (return (. (StdUtil.getInstance) NULL_TABLE))))

; from org.allbinary.logic.StdUtil import StdUtil
; from org.allbinary.logic.system.hardware.components.interfaces.HardwareComponentInterface import HardwareComponentInterface
; from org.allbinary.logic.system.hardware.components.interfaces.NoHardwareComponent import NoHardwareComponent
; from org.allbinary.util.ABHashtable import ABHashtable
(defn _NoHardware_instance []
  (return (NoHardware)))

(lazy_static NoHardware "instance" _NoHardware_instance)

