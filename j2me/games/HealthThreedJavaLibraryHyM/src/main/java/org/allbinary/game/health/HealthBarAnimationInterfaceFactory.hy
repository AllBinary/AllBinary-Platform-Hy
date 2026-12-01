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
; package org.allbinary.game.health
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_bases])
(import org.allbinary.animation.AnimationInterfaceFactoryInterface [AnimationInterfaceFactoryInterface])
(import org.allbinary.animation.ProceduralAnimationInterfaceFactoryInterface [ProceduralAnimationInterfaceFactoryInterface])
(defclass HealthBarAnimationInterfaceFactory [#* (java_bases AnimationInterfaceFactoryInterface ProceduralAnimationInterfaceFactoryInterface)]
  (defn __init__ [self]
    None)
  (defn getInstanceByLocation [self layerInterface location]
    (import org.allbinary.game.health.HealthBarThreedAnimation [HealthBarThreedAnimation])
    (import org.allbinary.layer.AllBinaryLayer [AllBinaryLayer])
    (return (HealthBarThreedAnimation layerInterface location)))
  (defn getInstance [self instanceId]
    (import org.allbinary.animation.Animation [Animation])
    (return None))
  (defn getInstanceAnimation [self animationInterface]
    (import org.allbinary.animation.Animation [Animation])
    (return None))
  (defn setInitialScale [self scaleProperties]
    (import org.allbinary.media.ScaleProperties [ScaleProperties])
    None))

; from org.allbinary.animation.Animation import Animation
; from org.allbinary.layer.AllBinaryLayer import AllBinaryLayer
; from org.allbinary.media.ScaleProperties import ScaleProperties

