;
; AllBinary Open License Version 1
; Copyright (c) 2009 AllBinary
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
; package org.allbinary.android.input.motion
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(defclass GameInputMotionInfo []
  (defn _init_fields [self]
    (when (not-in "MAX_API" (vars self))
      (setv self.MAX_API 0))
    (when (not-in "MAX_POINTERS" (vars self))
      (setv self.MAX_POINTERS 0))
    None)
  (defn __init__ [self #^ int maxApi #^ int maxPointers]
    (__class__._init_fields self)
    (setv self.MAX_API maxApi)
    (setv self.MAX_POINTERS maxPointers)
    None))


