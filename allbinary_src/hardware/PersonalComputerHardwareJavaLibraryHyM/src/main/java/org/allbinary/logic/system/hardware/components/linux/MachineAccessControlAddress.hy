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
(import java.lang.JavaRuntimeStatic [java_bases])
(import org.allbinary.logic.system.hardware.components.interfaces.HardwareComponentInterface [HardwareComponentInterface])
(import org.allbinary.logic.system.hardware.components.interfaces.MachineAccessControlAddressInterface [MachineAccessControlAddressInterface])
(defclass MachineAccessControlAddress [#* (java_bases HardwareComponentInterface MachineAccessControlAddressInterface)]
  (defn __init__ [self]
    None)
  (defn compareTo [self componentInterface]
    (return True))
  (defn toString [self]
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (return (. (StringUtil.getInstance) EMPTY_STRING)))
  (defn __str__ [self]
    (return (self.toString))))

; from org.allbinary.logic.string.StringUtil import StringUtil

