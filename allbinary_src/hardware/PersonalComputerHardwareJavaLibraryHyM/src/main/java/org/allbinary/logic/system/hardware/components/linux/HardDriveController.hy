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
; package org.allbinary.logic.system.hardware.components.linux
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_bases])
(import org.allbinary.logic.system.hardware.components.interfaces.HardDriveControllerInterface [HardDriveControllerInterface])
(import org.allbinary.logic.system.hardware.components.interfaces.HardwareComponentInterface [HardwareComponentInterface])
(defclass HardDriveController [#* (java_bases HardwareComponentInterface HardDriveControllerInterface)]
  (defn _init_fields [self]
    (when (not-in "data" (vars self))
      (setv self.data None))
    None)
  (defn __init__ [self #^ str data]
    (__class__._init_fields self)
    (setv self.data data)
    None)
  (defn compareTo [self #^ HardwareComponentInterface componentInterface]
    (return True))
  (defn toString [self]
    (return self.data))
  (defn __str__ [self]
    (return (self.toString))))


