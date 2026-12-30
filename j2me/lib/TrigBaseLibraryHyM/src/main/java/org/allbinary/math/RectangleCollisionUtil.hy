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
(defclass RectangleCollisionUtil []
  (setv #^ RectangleCollisionUtil instance None)
  (defn [staticmethod] getInstance []
    (import jsinterop.annotations.JsMethod [JsMethod])
    (return RectangleCollisionUtil.instance))
  (defn __init__ [self]
    (import jsinterop.annotations.JsConstructor [JsConstructor])
    None)
  (defn isCollision [self #^ int rectX1 #^ int rectY1 #^ int rectX2 #^ int rectY2 #^ int rect2X1 #^ int rect2Y1 #^ int rect2X2 #^ int rect2Y2]
    (import jsinterop.annotations.JsMethod [JsMethod])
    (if (or (>= rect2X1 rectX2) (>= rect2Y1 rectY2) (<= rect2X2 rectX1) (<= rect2Y2 rectY1))
      (return False)
      (return True))
    None)
  (defn isInside [self #^ int rectX1 #^ int rectY1 #^ int rectX2 #^ int rectY2 #^ int x #^ int y]
    (import jsinterop.annotations.JsMethod [JsMethod])
    (if (or (>= x rectX2) (>= y rectY2) (<= x rectX1) (<= y rectY1))
      (return False)
      (return True))
    None))

; from jsinterop.annotations.JsType import JsType
; from jsinterop.annotations.JsMethod import JsMethod
; from jsinterop.annotations.JsConstructor import JsConstructor
(defn _RectangleCollisionUtil_instance []
  (return (RectangleCollisionUtil)))

(lazy_static RectangleCollisionUtil "instance" _RectangleCollisionUtil_instance)

