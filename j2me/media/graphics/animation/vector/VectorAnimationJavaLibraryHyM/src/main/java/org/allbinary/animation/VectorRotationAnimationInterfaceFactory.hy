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
(import org.allbinary.animation.AnimationInterfaceFactoryInterface [AnimationInterfaceFactoryInterface])
(defclass VectorRotationAnimationInterfaceFactory [AnimationInterfaceFactoryInterface]
  (defn _init_fields [self]
    (import org.allbinary.graphics.color.BasicColorFactory [BasicColorFactory])
    (import org.allbinary.logic.NullUtil [NullUtil])
    (setv self.currentPoints (. (NullUtil.getInstance) NULL_INT_ARRAY_ARRAY_ARRAY))
    (setv self.basicColor (. (BasicColorFactory.getInstance) WHITE))
    (when (not-in "animationBehaviorFactory" (vars self))
      (setv self.animationBehaviorFactory None))
    None)
  (defn __init__ [self currentPoints basicColor animationBehaviorFactory]
    (import org.allbinary.graphics.color.BasicColor [BasicColor])
    (__class__._init_fields self)
    (setv self.currentPoints currentPoints)
    (self.setBasicColorP basicColor)
    (setv self.animationBehaviorFactory animationBehaviorFactory)
    None)
  (defn getInstance [self instanceId]
    (import org.allbinary.animation.VectorRotationAnimation [VectorRotationAnimation])
    (return (VectorRotationAnimation self.currentPoints (self.getBasicColorP) (self.animationBehaviorFactory.getOrCreateInstance))))
  (defn setBasicColorP [self basicColor]
    (import org.allbinary.graphics.color.BasicColor [BasicColor])
    (setv self.basicColor basicColor)
    None)
  (defn getBasicColorP [self]
    (import org.allbinary.graphics.color.BasicColor [BasicColor])
    (return self.basicColor))
  (defn setInitialScale [self scaleProperties]
    (import org.allbinary.media.ScaleProperties [ScaleProperties])
    None))

; from org.allbinary.graphics.color.BasicColor import BasicColor
; from org.allbinary.graphics.color.BasicColorFactory import BasicColorFactory
; from org.allbinary.logic.NullUtil import NullUtil
; from org.allbinary.media.ScaleProperties import ScaleProperties

