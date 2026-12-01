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
; package org.allbinary.animation.image
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_super_call])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import org.allbinary.animation.image.AllBinaryFlickerAndroidImageRotationAnimation [AllBinaryFlickerAndroidImageRotationAnimation])
(defclass [java_inherited_overloads] AllBinaryAdjustedAndroidImageRotationAnimation [AllBinaryFlickerAndroidImageRotationAnimation]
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
  (defn __init__ [self originalImage image angleInfo totalAngle dx dy animationBehavior]
    (__class__._java_defaults self)
    (import javax.microedition.lcdui.Image [Image])
    (import org.allbinary.animation.AnimationBehavior [AnimationBehavior])
    (import org.allbinary.math.AngleInfo [AngleInfo])
    (. (super) (__init__ originalImage image angleInfo totalAngle animationBehavior))
    (__class__._init_fields self)
    (self.init dx dy)
    None)
  (defn init [self dx dy]
    (setv self.dx dx)
    (setv self.dy dy)
    None)
  (defn setDx [self dx]
    (setv self.dx dx)
    None)
  (defn getDx [self]
    (return self.dx))
  (defn setDy [self dy]
    (setv self.dy dy)
    None)
  (defn getDy [self]
    (return self.dy))
  (defn paintXY [self graphics x y]
    (import javax.microedition.lcdui.Graphics [Graphics])
    (java_super_call (super) "paintXY" graphics (+ x self.dx) (+ y self.dy))
    None))

; from javax.microedition.lcdui.Graphics import Graphics
; from javax.microedition.lcdui.Image import Image
; from org.allbinary.animation.AnimationBehavior import AnimationBehavior
; from org.allbinary.math.AngleInfo import AngleInfo

