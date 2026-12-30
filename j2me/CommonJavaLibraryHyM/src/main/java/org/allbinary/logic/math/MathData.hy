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
; package org.allbinary.logic.math
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass MathData []
  (setv #^ MathData instance None)
  (defn _init_fields [self]
    (when (not-in "EQUALS" (vars self))
      (setv self.EQUALS None))
    (setv self.PLUS "+")
    (setv self.GREATER_THAN ">")
    (when (not-in "MINUS" (vars self))
      (setv self.MINUS None))
    (when (not-in "DIVIDE" (vars self))
      (setv self.DIVIDE None))
    (when (not-in "MULTIPLY" (vars self))
      (setv self.MULTIPLY None))
    None)
  (defn [staticmethod] getInstance []
    (return MathData.instance))
  (defn __init__ [self]
    (import org.allbinary.string.CommonPhoneStrings [CommonPhoneStrings])
    (import org.allbinary.string.CommonSeps [CommonSeps])
    (__class__._init_fields self)
    (setv commonSeps (CommonSeps.getInstance))
    (setv self.EQUALS commonSeps.EQUALS)
    (setv self.MINUS commonSeps.DASH)
    (setv self.DIVIDE commonSeps.FORWARD_SLASH)
    (setv self.MULTIPLY (. (CommonPhoneStrings.getInstance) STAR))
    None))

; from org.allbinary.string.CommonPhoneStrings import CommonPhoneStrings
; from org.allbinary.string.CommonSeps import CommonSeps
(defn _MathData_instance []
  (return (MathData)))

(lazy_static MathData "instance" _MathData_instance)

