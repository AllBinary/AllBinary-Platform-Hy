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
; package org.allbinary.animation
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import org.allbinary.animation.VectorAnimation [VectorAnimation])
(defclass [java_inherited_overloads] ColorLessVectorAnimation [VectorAnimation]
  (defn __init__ [self #^ (get list (get list (get list int))) currentPoints #^ AnimationBehavior animationBehavior]
    (import org.allbinary.graphics.color.BasicColorFactory [BasicColorFactory])
    (. (super) (__init__ currentPoints (. (BasicColorFactory.getInstance) WHITE) animationBehavior))
    None)
  (defn paintXY [self #^ Graphics graphics #^ int x #^ int y]
    (import javax.microedition.lcdui.Graphics [Graphics])
    (self.paintVectors graphics x y)
    None))

; from javax.microedition.lcdui.Graphics import Graphics
; from org.allbinary.graphics.color.BasicColorFactory import BasicColorFactory

