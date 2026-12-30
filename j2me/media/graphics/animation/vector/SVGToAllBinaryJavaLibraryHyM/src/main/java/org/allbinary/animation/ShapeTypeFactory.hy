; 
; AllBinary Open License Version 1 
; Copyright (c) 2026 AllBinary 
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
; package org.allbinary.animation
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass ShapeTypeFactory []
  (setv #^ ShapeTypeFactory instance None)
  (defn _init_fields [self]
    (setv self.KEY_LINE "line")
    (setv self.KEY_CIRCLE "circle")
    (setv self.KEY_RECTANGLE "rectangle")
    (setv self.KEY_RECT "rect")
    (when (not-in "LINE" (vars self))
      (setv self.LINE None))
    (when (not-in "CIRCLE" (vars self))
      (setv self.CIRCLE None))
    (when (not-in "RECTANGLE" (vars self))
      (setv self.RECTANGLE None))
    None)
  (defn [staticmethod] getInstance []
    (return ShapeTypeFactory.instance))
  (defn __init__ [self]
    (import org.allbinary.animation.ShapeType [ShapeType])
    (import org.allbinary.animation.ShapeType [ShapeType])
    (import org.allbinary.animation.ShapeType [ShapeType])
    (__class__._init_fields self)
    (setv self.LINE (ShapeType self.KEY_LINE))
    (setv self.CIRCLE (ShapeType self.KEY_CIRCLE))
    (setv self.RECTANGLE (ShapeType self.KEY_RECTANGLE))
    None))

(defn _ShapeTypeFactory_instance []
  (return (ShapeTypeFactory)))

(lazy_static ShapeTypeFactory "instance" _ShapeTypeFactory_instance)

