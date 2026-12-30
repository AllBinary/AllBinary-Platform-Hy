; 
; AllBinary Open License Version 1 
; Copyright (c) 2022 AllBinary 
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
; package org.allbinary.media
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass ScaleProperties []
  (setv #^ ScaleProperties instance None)
  (defn _init_fields [self]
    (when (not-in "scaleX" (vars self))
      (setv self.scaleX 0.0))
    (when (not-in "scaleY" (vars self))
      (setv self.scaleY 0.0))
    (when (not-in "scaleWidth" (vars self))
      (setv self.scaleWidth 0))
    (when (not-in "scaleHeight" (vars self))
      (setv self.scaleHeight 0))
    (when (not-in "shouldScale" (vars self))
      (setv self.shouldScale False))
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn toString [self]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.string.CommonLabels [CommonLabels])
    (return (str (. (StringMaker) (append (. (CommonLabels.getInstance) COLON_SEP)) (appendboolean self.shouldScale) (append "scaleX: ") (appendfloat self.scaleX) (append "scaleY: ") (appendfloat self.scaleY) (append "scaleWidth: ") (appendint self.scaleWidth) (append "scaleHeight: ") (appendint self.scaleHeight)))))
  (defn __str__ [self]
    (return (self.toString))))

; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.string.CommonLabels import CommonLabels
(defn _ScaleProperties_instance []
  (return (ScaleProperties)))

(lazy_static ScaleProperties "instance" _ScaleProperties_instance)

