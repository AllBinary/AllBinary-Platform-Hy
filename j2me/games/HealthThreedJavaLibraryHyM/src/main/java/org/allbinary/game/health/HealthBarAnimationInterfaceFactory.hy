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
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_bases])
(import org.allbinary.animation.AnimationInterfaceFactoryInterface [AnimationInterfaceFactoryInterface])
(import org.allbinary.animation.ProceduralAnimationInterfaceFactoryInterface [ProceduralAnimationInterfaceFactoryInterface])
(defclass HealthBarAnimationInterfaceFactory [#* (java_bases AnimationInterfaceFactoryInterface ProceduralAnimationInterfaceFactoryInterface)]
  (defn __init__ [self]
    None)
  (defn getInstanceByLocation [self #^ AllBinaryLayer layerInterface #^ int location]
    (import org.allbinary.game.health.HealthBarThreedAnimation [HealthBarThreedAnimation])
    (import org.allbinary.layer.AllBinaryLayer [AllBinaryLayer])
    (return (HealthBarThreedAnimation layerInterface location)))
  (defn getInstance [self #^ int instanceId]
    (import org.allbinary.animation.Animation [Animation])
    (return None))
  (defn getInstanceAnimation [self #^ Animation animationInterface]
    (import org.allbinary.animation.Animation [Animation])
    (return None))
  (defn setInitialScale [self #^ ScaleProperties scaleProperties]
    (import org.allbinary.media.ScaleProperties [ScaleProperties])
    None))

; from org.allbinary.animation.Animation import Animation
; from org.allbinary.layer.AllBinaryLayer import AllBinaryLayer
; from org.allbinary.media.ScaleProperties import ScaleProperties

