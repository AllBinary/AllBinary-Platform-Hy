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
; package org.allbinary.logic.system.os
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass OperatingSystems []
  (setv #^ OperatingSystems instance None)
  (defn _init_fields [self]
    (setv self.LINUX "Linux")
    (setv self.WINDOWS "Windows")
    (setv self.SOLARIS "Solaris")
    (setv self.WINDOWS2000 "Windows 2000")
    (setv self.WINDOWS_NT "Windows NT")
    (setv self.WINDOWS_10 "Windows 10")
    (setv self.WINDOWS_11 "Windows 11")
    (setv self.WINDOWS_VISTA "Windows Vista")
    (setv self.WINDOWS_XP "Windows XP")
    (setv self.ANDROID self.LINUX)
    (setv self.HARMONY "HarmonyOS")
    (setv self.unknownSpecificOSAllowed True)
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn isUnknownSpecificOSAllowed [self]
    (return self.unknownSpecificOSAllowed))
  (defn setUnknownSpecificOSAllowed [self #^ bool aUnknownSpecificOSAllowed]
    (setv self.unknownSpecificOSAllowed aUnknownSpecificOSAllowed)
    None)
  (defn [staticmethod] getInstance []
    (return OperatingSystems.instance)))

(defn _OperatingSystems_instance []
  (return (OperatingSystems)))

(lazy_static OperatingSystems "instance" _OperatingSystems_instance)

