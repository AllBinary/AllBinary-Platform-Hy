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
; package org.allbinary.logic.system.hardware.components
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass ComponentFactory []
  (setv #^ ComponentFactory instance None)
  (defn _init_fields [self]
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (setv self.VGA (Component "VGA"))
    (setv self.IDE (Component "IDE"))
    (setv self.SCSI (Component "SCSI"))
    (setv self.BRIDGE (Component "bridge"))
    (setv self.ETHERNET (Component "Ethernet"))
    (setv self.USB (Component "USB"))
    (setv self.MULTIMEDIA (Component "Multimedia"))
    (setv self.PCI (Component "PCI"))
    (setv self.RAID (Component "RAID"))
    (setv self.SMBUS (Component "SMBus"))
    (setv self.PIC (Component "PIC"))
    (setv self.Class (Component "Class"))
    (setv self.UNKNOWN (Component (. (CommonStrings.getInstance) UNKNOWN)))
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn [staticmethod] getInstance []
    (return ComponentFactory.instance)))

; from org.allbinary.string.CommonStrings import CommonStrings
(import org.allbinary.logic.system.hardware.components.Component [Component])
(defn _ComponentFactory_instance []
  (return (ComponentFactory)))

(lazy_static ComponentFactory "instance" _ComponentFactory_instance)

