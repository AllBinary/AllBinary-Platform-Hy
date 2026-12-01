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
; Java interface
(import __future__ [annotations])
(defclass HardwareInterface []
  (defn getComponent [self index]
    (import org.allbinary.logic.system.hardware.components.interfaces.HardwareComponentInterface [HardwareComponentInterface])
    (raise (NotImplementedError)))
  (defn toString [self]
    (raise (NotImplementedError)))
  (defn __str__ [self]
    (return (self.toString)))
  (defn compareTo [self hardwareInterface]
    (raise (NotImplementedError)))
  (defn difference [self hardwareInterface]
    (import org.allbinary.util.ABHashtable [ABHashtable])
    (raise (NotImplementedError))))

; from org.allbinary.logic.system.hardware.components.interfaces.HardwareComponentInterface import HardwareComponentInterface
; from org.allbinary.util.ABHashtable import ABHashtable

