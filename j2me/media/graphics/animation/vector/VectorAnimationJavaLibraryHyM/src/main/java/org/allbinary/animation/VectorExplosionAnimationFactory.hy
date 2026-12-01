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
(import org.allbinary.animation.ProceduralAnimationInterfaceFactoryInterface [ProceduralAnimationInterfaceFactoryInterface])
(defclass VectorExplosionAnimationFactory [ProceduralAnimationInterfaceFactoryInterface]
  (defn _init_fields [self]
    (import org.allbinary.graphics.color.BasicColorFactory [BasicColorFactory])
    (setv self.vectorExplosionGenerator (VectorExplosionGenerator.getInstance))
    (setv self.basicColor (. (BasicColorFactory.getInstance) WHITE))
    (when (not-in "animationBehaviorFactory" (vars self))
      (setv self.animationBehaviorFactory None))
    None)
  (defn __init__ [self basicColor animationBehaviorFactory]
    (import org.allbinary.graphics.color.BasicColor [BasicColor])
    (__class__._init_fields self)
    (setv self.animationBehaviorFactory animationBehaviorFactory)
    (self.setBasicColorP basicColor)
    None)
  (defn getInstanceAnimation [self animationInterface]
    (import org.allbinary.animation.VectorRotationAnimation [VectorRotationAnimation])
    (setv vectorRotationAnimationInterface animationInterface)
    (setv frame (vectorRotationAnimationInterface.getFrame))
    (setv framePoints (vectorRotationAnimationInterface.getPoints frame))
    (setv points (self.vectorExplosionGenerator.getInstance framePoints 6 self.vectorExplosionGenerator.ROTATION))
    (return (VectorRotationAnimation points (self.getBasicColorP) (self.animationBehaviorFactory.getOrCreateInstance))))
  (defn setBasicColorP [self basicColor]
    (import org.allbinary.graphics.color.BasicColor [BasicColor])
    (setv self.basicColor basicColor)
    None)
  (defn getBasicColorP [self]
    (import org.allbinary.graphics.color.BasicColor [BasicColor])
    (return self.basicColor)))

; from org.allbinary.graphics.color.BasicColor import BasicColor
; from org.allbinary.graphics.color.BasicColorFactory import BasicColorFactory
(import org.allbinary.animation.VectorExplosionGenerator [VectorExplosionGenerator])

