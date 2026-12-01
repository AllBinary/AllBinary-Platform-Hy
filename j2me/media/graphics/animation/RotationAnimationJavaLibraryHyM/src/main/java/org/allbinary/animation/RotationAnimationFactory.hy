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
(import java.lang.JavaRuntimeStatic [java_divide])
(import java.lang.JavaRuntimeStatic [java_bases])
(import org.allbinary.animation.AnimationInterfaceFactoryInterface [AnimationInterfaceFactoryInterface])
(import org.allbinary.animation.ProceduralAnimationInterfaceFactoryInterface [ProceduralAnimationInterfaceFactoryInterface])
(defclass RotationAnimationFactory [#* (java_bases AnimationInterfaceFactoryInterface ProceduralAnimationInterfaceFactoryInterface)]
  (defn _init_fields [self]
    (when (not-in "totalAngle" (vars self))
      (setv self.totalAngle 0))
    (when (not-in "angleIncrement" (vars self))
      (setv self.angleIncrement 0))
    None)
  (defn [staticmethod] createFactory []
    (import org.allbinary.game.configuration.GameConfigurationCentral [GameConfigurationCentral])
    (import org.allbinary.math.AngleFactory [AngleFactory])
    (setv totalAngle (. (AngleFactory.getInstance) TOTAL_ANGLE))
    (return (RotationAnimationFactory totalAngle (- (% (+ (int (java_divide totalAngle (. (GameConfigurationCentral.getInstance) (getGameControlFidelity)))) 32768) 65536) 32768))))
  (defn __init__ [self totalAngle angleIncrement]
    (__class__._init_fields self)
    (setv self.totalAngle totalAngle)
    (setv self.angleIncrement angleIncrement)
    None)
  (defn getInstance [self instanceId]
    (import org.allbinary.animation.NullRotationAnimation [NullRotationAnimation])
    (import org.allbinary.animation.AnimationBehavior [AnimationBehavior])
    (import org.allbinary.math.AngleInfo [AngleInfo])
    (return (NullRotationAnimation.createTotalAngle (AngleInfo.getInstance self.angleIncrement) self.totalAngle (AnimationBehavior.getInstance))))
  (defn getInstanceAnimation [self animationInterface]
    (import org.allbinary.animation.NullRotationAnimation [NullRotationAnimation])
    (import org.allbinary.animation.AnimationBehavior [AnimationBehavior])
    (import org.allbinary.math.AngleInfo [AngleInfo])
    (return (NullRotationAnimation.createTotalAngle (AngleInfo.getInstance self.angleIncrement) self.totalAngle (AnimationBehavior.getInstance))))
  (defn setInitialScale [self scaleProperties]
    (import org.allbinary.media.ScaleProperties [ScaleProperties])
    None))

; from org.allbinary.game.configuration.GameConfigurationCentral import GameConfigurationCentral
; from org.allbinary.math.AngleFactory import AngleFactory
; from org.allbinary.math.AngleInfo import AngleInfo
; from org.allbinary.media.ScaleProperties import ScaleProperties

