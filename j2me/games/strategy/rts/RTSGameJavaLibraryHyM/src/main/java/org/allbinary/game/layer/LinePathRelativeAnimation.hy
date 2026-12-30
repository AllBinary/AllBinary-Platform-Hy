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
; package org.allbinary.game.layer
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(import org.allbinary.game.layer.LinePathAnimation [LinePathAnimation])
(defclass [java_inherited_overloads] LinePathRelativeAnimation [LinePathAnimation]
  (setv #^ LinePathRelativeAnimation instanceC None)
  (defn __init__ [self]
    (. (super) (__init__))
    None)
  (defn [staticmethod] getInstance []
    (return LinePathRelativeAnimation.instanceC))
  (defn paint [self #^ Graphics graphics #^ GPoint point #^ GPoint nextPoint #^ Layer tiledLayer]
    (import javax.microedition.lcdui.Graphics [Graphics])
    (import org.allbinary.graphics.GPoint [GPoint])
    (import org.allbinary.layer.Layer [Layer])
    (graphics.drawLine (- (nextPoint.getX) (tiledLayer.getXP)) (- (nextPoint.getY) (tiledLayer.getYP)) (- (point.getX) (tiledLayer.getXP)) (- (point.getY) (tiledLayer.getYP)))
    None))

; from javax.microedition.lcdui.Graphics import Graphics
; from org.allbinary.graphics.GPoint import GPoint
; from org.allbinary.layer.Layer import Layer
(defn _LinePathRelativeAnimation_instanceC []
  (return (LinePathRelativeAnimation)))

(lazy_static LinePathRelativeAnimation "instanceC" _LinePathRelativeAnimation_instanceC)

