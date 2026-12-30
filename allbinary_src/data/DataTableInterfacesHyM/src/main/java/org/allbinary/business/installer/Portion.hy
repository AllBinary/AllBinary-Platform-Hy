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
; package org.allbinary.business.installer
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(defclass Portion []
  (defn _init_fields [self]
    (when (not-in "current" (vars self))
      (setv self.current None))
    (when (not-in "total" (vars self))
      (setv self.total None))
    None)
  (defn __init__ [self #^ HashMap hashMap]
    (import java.util.HashMap [HashMap])
    (__class__._init_fields self)
    (setv self.current (hashMap.get "current"))
    (setv self.total (hashMap.get "total"))
    None)
  (defn getCurrent [self]
    (return self.current))
  (defn getTotal [self]
    (return self.total)))

; from java.util.HashMap import HashMap

