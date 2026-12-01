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
; package org.allbinary.animation.text
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_super_call])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import org.allbinary.animation.text.CustomTextAnimation [CustomTextAnimation])
(defclass [java_inherited_overloads] AdjustCustomTextAnimation [CustomTextAnimation]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "dx" 0))
    (. (vars self) (setdefault "dy" 0))
    None)
  (defn _init_fields [self]
    (when (not-in "dx" (vars self))
      (setv self.dx 0))
    (when (not-in "dy" (vars self))
      (setv self.dy 0))
    None)
  (defn __init__ [self text fontSize dx dy animationBehavior]
    (__class__._java_defaults self)
    (import org.allbinary.animation.AnimationBehavior [AnimationBehavior])
    (. (super) (__init__ text fontSize animationBehavior))
    (__class__._init_fields self)
    (setv self.dx dx)
    (setv self.dy dy)
    None)
  (defn getDx [self]
    (return self.dx))
  (defn setDx [self dx]
    (setv self.dx dx)
    None)
  (defn getDy [self]
    (return self.dy))
  (defn setDy [self dy]
    (setv self.dy dy)
    None)
  (defn paintXY [self graphics x y]
    (import javax.microedition.lcdui.Graphics [Graphics])
    (java_super_call (super) "paintXY" graphics (+ x self.dx) (+ y self.dy))
    None))

; from javax.microedition.lcdui.Graphics import Graphics
; from org.allbinary.animation.AnimationBehavior import AnimationBehavior

