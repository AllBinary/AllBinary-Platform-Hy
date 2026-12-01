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
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass RectangleCollisionUtil []
  (setv #^ RectangleCollisionUtil instance None)
  (defn [staticmethod] getInstance []
    (import jsinterop.annotations.JsMethod [JsMethod])
    (return RectangleCollisionUtil.instance))
  (defn __init__ [self]
    (import jsinterop.annotations.JsConstructor [JsConstructor])
    None)
  (defn isCollision [self rectX1 rectY1 rectX2 rectY2 rect2X1 rect2Y1 rect2X2 rect2Y2]
    (import jsinterop.annotations.JsMethod [JsMethod])
    (if (or (>= rect2X1 rectX2) (>= rect2Y1 rectY2) (<= rect2X2 rectX1) (<= rect2Y2 rectY1))
      (return False)
      (return True))
    None)
  (defn isInside [self rectX1 rectY1 rectX2 rectY2 x y]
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

