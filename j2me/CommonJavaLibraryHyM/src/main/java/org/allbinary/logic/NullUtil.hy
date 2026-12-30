; 
; AllBinary Open License Version 1 
; Copyright (c) 2025 AllBinary 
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
; package org.allbinary.logic
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
;ActualPlatform
(defclass NullUtil []
  (setv #^ NullUtil instance None)
  (defn _init_fields [self]
    (setv self.NULL_OBJECT (object))
    (setv self.NULL_CLASS (type self.NULL_OBJECT))
    (setv self.NULL_OBJECT_ARRAY (* [None] 0))
    (setv self.NULL_CHAR_ARRAY (* ["\x00"] 0))
    (setv self.NULL_BYTE_ARRAY (* [0] 0))
    (setv self.NULL_SHORT_ARRAY_ARRAY (lfor _ (range 0) (* [0] 0)))
    (setv self.NULL_INT_ARRAY (* [0] 0))
    (setv self.NULL_INT_ARRAY_ARRAY (lfor _ (range 0) (* [0] 0)))
    (setv self.NULL_INT_ARRAY_ARRAY_ARRAY (lfor _ (range 0) (lfor _ (range 0) (* [0] 0))))
    (setv self.NULL_FLOAT_ARRAY (* [0.0] 0))
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn [staticmethod] getInstance []
    (return NullUtil.instance)))

; from jsinterop.annotations.JsType import JsType
(defn _NullUtil_instance []
  (return (NullUtil)))

(lazy_static NullUtil "instance" _NullUtil_instance)

