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
; package org.allbinary.math
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass PositionStrings []
  (setv #^ PositionStrings instance None)
  (defn _init_fields [self]
    (setv self.X "x")
    (setv self.Y "y")
    (setv self.X_LABEL "x: ")
    (setv self.Y_LABEL "y: ")
    (setv self.Z_LABEL "z: ")
    (setv self.DX_LABEL "dx: ")
    (setv self.DY_LABEL "dy: ")
    (setv self.DZ_LABEL "dz: ")
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn [staticmethod] getInstance []
    (import jsinterop.annotations.JsMethod [JsMethod])
    (return PositionStrings.instance)))

; from jsinterop.annotations.JsType import JsType
; from jsinterop.annotations.JsMethod import JsMethod
; from jsinterop.annotations.JsProperty import JsProperty
(defn _PositionStrings_instance []
  (return (PositionStrings)))

(lazy_static PositionStrings "instance" _PositionStrings_instance)

