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
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(defclass ImageArrayRotationAnimationInfo []
  (defn _init_fields [self]
    (when (not-in "imageArray" (vars self))
      (setv self.imageArray None))
    (when (not-in "angleIncrement" (vars self))
      (setv self.angleIncrement 0))
    (when (not-in "totalAngle" (vars self))
      (setv self.totalAngle 0))
    (when (not-in "dx" (vars self))
      (setv self.dx 0))
    (when (not-in "dy" (vars self))
      (setv self.dy 0))
    None)
  (defn __init__ [self #^ (get list Image) imageArray #^ int angleIncrement #^ int totalAngle #^ int dx #^ int dy]
    (import javax.microedition.lcdui.Image [Image])
    (__class__._init_fields self)
    (setv self.imageArray imageArray)
    (setv self.angleIncrement angleIncrement)
    (setv self.totalAngle totalAngle)
    (setv self.dx dx)
    (setv self.dy dy)
    None)
  (defn setImageArray [self #^ (get list Image) imageArray]
    (import javax.microedition.lcdui.Image [Image])
    (setv self.imageArray imageArray)
    None)
  (defn getImageArray [self]
    (import javax.microedition.lcdui.Image [Image])
    (return self.imageArray))
  (defn getAngleInfoP [self]
    (import org.allbinary.math.AngleInfo [AngleInfo])
    (return (AngleInfo.getInstance (- (% (+ (int self.angleIncrement) 32768) 65536) 32768))))
  (defn setTotalAngle [self #^ int totalAngle]
    (setv self.totalAngle totalAngle)
    None)
  (defn getTotalAngle [self]
    (return self.totalAngle))
  (defn setDx [self #^ int dx]
    (setv self.dx dx)
    None)
  (defn getDx [self]
    (return self.dx))
  (defn setDy [self #^ int dy]
    (setv self.dy dy)
    None)
  (defn getDy [self]
    (return self.dy)))

; from javax.microedition.lcdui.Image import Image
; from org.allbinary.math.AngleInfo import AngleInfo

