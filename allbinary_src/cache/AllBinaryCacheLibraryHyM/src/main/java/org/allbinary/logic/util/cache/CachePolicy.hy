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
; package org.allbinary.logic.util.cache
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(defclass CachePolicy []
  (defn _init_fields [self]
    (when (not-in "name" (vars self))
      (setv self.name None))
    (when (not-in "maxTime" (vars self))
      (setv self.maxTime 0))
    (when (not-in "maxSize" (vars self))
      (setv self.maxSize 0))
    None)
  (defn __init__ [self #^ str name #^ long maxTime #^ long maxSize]
    (__class__._init_fields self)
    (setv self.name name)
    (self.setMaxTime maxTime)
    (self.setMaxSize maxSize)
    None)
  (defn getMaxTime [self]
    (return self.maxTime))
  (defn setMaxTime [self #^ long maxTime]
    (setv self.maxTime maxTime)
    None)
  (defn getMaxSize [self]
    (return self.maxSize))
  (defn setMaxSize [self #^ long maxSize]
    (setv self.maxSize maxSize)
    None)
  (defn getName [self]
    (return self.name)))


