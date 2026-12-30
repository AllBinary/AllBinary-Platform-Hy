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
; package org.allbinary.logic.system.security.licensing
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass LicenseTypeFactory []
  (setv #^ LicenseTypeFactory instance None)
  (defn _init_fields [self]
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (setv self.UNKNOWN (LicenseType (. (CommonStrings.getInstance) UNKNOWN)))
    (setv self.DEMO (LicenseType "Demo"))
    (setv self.NORMAL (LicenseType "Normal"))
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn [staticmethod] getInstance_j0 []
    (return LicenseTypeFactory.instance))
  (defn getInstance_j1 [self #^ str name]
    (cond
      (= (java_compare_to (self.DEMO.getName) name) 0)
        (return self.DEMO)
      (= (java_compare_to (self.NORMAL.getName) name) 0)
        (return self.NORMAL))
    (return self.UNKNOWN))
  (defn getInstance [[self None] #* args]
    (when (and (is self None) (not args))
      (return (__class__.getInstance_j0)))
    (setv implementation (__class__.__dict__.get (+ "getInstance_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (getInstance #* args)))))

; from org.allbinary.string.CommonStrings import CommonStrings
(import org.allbinary.logic.system.security.licensing.LicenseType [LicenseType])
(defn _LicenseTypeFactory_instance []
  (return (LicenseTypeFactory)))

(lazy_static LicenseTypeFactory "instance" _LicenseTypeFactory_instance)

