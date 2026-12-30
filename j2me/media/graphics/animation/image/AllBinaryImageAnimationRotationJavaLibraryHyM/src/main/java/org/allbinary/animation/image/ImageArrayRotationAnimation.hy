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
(import java.lang.JavaRuntimeStatic [java_divide])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import org.allbinary.animation.image.ImageArrayBaseRotationAnimation [ImageArrayBaseRotationAnimation])
(defclass [java_inherited_overloads] ImageArrayRotationAnimation [ImageArrayBaseRotationAnimation]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "expectedTotalFrames" 0))
    None)
  (defn _init_fields [self]
    (when (not-in "expectedTotalFrames" (vars self))
      (setv self.expectedTotalFrames 0))
    None)
  (defn [staticmethod] createAnimation [#^ object anyType #^ AnimationBehavior animationBehavior]
    (import org.allbinary.animation.AnimationBehavior [AnimationBehavior])
    (setv imageRotationAnimationInfo anyType)
    (return (ImageArrayRotationAnimation (imageRotationAnimationInfo.getImageArray) (imageRotationAnimationInfo.getAngleInfoP) (imageRotationAnimationInfo.getTotalAngle) animationBehavior)))
  (defn __init__ [self #^ (get list Image) imageArray #^ AngleInfo angleInfo #^ int totalAngle #^ AnimationBehavior animationBehavior]
    (__class__._java_defaults self)
    (import javax.microedition.lcdui.Image [Image])
    (import org.allbinary.animation.AnimationBehavior [AnimationBehavior])
    (import org.allbinary.math.AngleInfo [AngleInfo])
    (. (super) (__init__ imageArray angleInfo animationBehavior))
    (__class__._init_fields self)
    (self.initImageArray imageArray angleInfo totalAngle)
    None)
  (defn initImageArray [self #^ (get list Image) imageArray #^ AngleInfo angleInfo #^ int totalAngle]
    (import javax.microedition.lcdui.Image [Image])
    (import org.allbinary.math.AngleInfo [AngleInfo])
    (setv self.expectedTotalFrames (java_divide totalAngle (. (self.angleInfo.getAngleIncrementInfo) (getAngleIncrement))))
    (self.angleInfo.adjustAngle 0)
    (when (!= self.expectedTotalFrames (self.getSize))
      (raise (Exception "Wrong Number of Frames")))
    None)
  (defn setImageArray [self #^ (get list Image) imageArray]
    (import javax.microedition.lcdui.Image [Image])
    (java_super_call (super) "setImageArray" imageArray)
    (self.angleInfo.adjustAngle 0)
    None))

; from javax.microedition.lcdui.Image import Image
; from org.allbinary.animation.AnimationBehavior import AnimationBehavior
; from org.allbinary.math.AngleInfo import AngleInfo

