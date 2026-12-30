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
; package org.allbinary.graphics
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass PointFactory []
  (setv #^ PointFactory instance None)
  (defn _init_fields [self]
    (setv self.ZERO_ZERO (self.createXYZ 0 0 0))
    None)
  (defn [staticmethod] getInstance []
    (import jsinterop.annotations.JsMethod [JsMethod])
    (return PointFactory.instance))
  (defn init [self]
    (import jsinterop.annotations.JsMethod [JsMethod])
    None)
  (defn __init__ [self]
    (import jsinterop.annotations.JsConstructor [JsConstructor])
    (__class__._init_fields self)
    None)
  (defn createXY [self #^ int x #^ int y]
    (import org.allbinary.graphics.GPoint [GPoint])
    (import jsinterop.annotations.JsMethod [JsMethod])
    (return (GPoint x y 0)))
  (defn createXYZ [self #^ int x #^ int y #^ int z]
    (import org.allbinary.graphics.GPoint [GPoint])
    (import jsinterop.annotations.JsMethod [JsMethod])
    (return (GPoint x y z))))

; from jsinterop.annotations.JsType import JsType
; from jsinterop.annotations.JsMethod import JsMethod
; from jsinterop.annotations.JsConstructor import JsConstructor
; from jsinterop.annotations.JsProperty import JsProperty
(defn _PointFactory_instance []
  (return (PointFactory)))

(lazy_static PointFactory "instance" _PointFactory_instance)

