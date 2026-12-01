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
(import org.allbinary.animation.image.ImageArrayRotationAnimation [ImageArrayRotationAnimation])
;TWB - Adjustments should be done in the resource creation and not at the animation level
(defclass [java_inherited_overloads] AdjustedImageArrayRotationAnimation [ImageArrayRotationAnimation]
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
  (defn [staticmethod] createAdjustedImageArrayRotationAnimationInfo [anyType animationBehavior]
    (import org.allbinary.animation.AnimationBehavior [AnimationBehavior])
    (setv imageRotationAnimationInfo anyType)
    (return (AdjustedImageArrayRotationAnimation (imageRotationAnimationInfo.getImageArray) (imageRotationAnimationInfo.getAngleInfoP) (imageRotationAnimationInfo.getTotalAngle) (imageRotationAnimationInfo.getDx) (imageRotationAnimationInfo.getDy) animationBehavior)))
  (defn [staticmethod] createAnimation [imageArray angleInfo totalAngle animationBehavior]
    (import javax.microedition.lcdui.Image [Image])
    (import org.allbinary.animation.AnimationBehavior [AnimationBehavior])
    (import org.allbinary.math.AngleInfo [AngleInfo])
    (return (AdjustedImageArrayRotationAnimation imageArray angleInfo totalAngle (>> (- (. (get imageArray 0) (getWidth))) 2) (>> (- (. (get imageArray 0) (getHeight))) 2) animationBehavior)))
  (defn __init__ [self imageArray angleInfo totalAngle dx dy animationBehavior]
    (__class__._java_defaults self)
    (import javax.microedition.lcdui.Image [Image])
    (import org.allbinary.animation.AnimationBehavior [AnimationBehavior])
    (import org.allbinary.math.AngleInfo [AngleInfo])
    (. (super) (__init__ imageArray angleInfo totalAngle animationBehavior))
    (__class__._init_fields self)
    (self.init dx dy)
    None)
  (defn init [self dx dy]
    (self.setDx dx)
    (self.setDy dy)
    None)
  (defn paintXY [self graphics x y]
    (import javax.microedition.lcdui.Graphics [Graphics])
    (java_super_call (super) "paintXY" graphics (+ x self.dx) (+ y self.dy))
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
    (return self.dy)))

; from javax.microedition.lcdui.Graphics import Graphics
; from javax.microedition.lcdui.Image import Image
; from org.allbinary.animation.AnimationBehavior import AnimationBehavior
; from org.allbinary.math.AngleInfo import AngleInfo

