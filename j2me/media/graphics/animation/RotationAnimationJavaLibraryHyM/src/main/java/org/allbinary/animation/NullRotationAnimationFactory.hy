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
(import java.lang.JavaRuntimeStatic [lazy_static])
(import java.lang.JavaRuntimeStatic [java_bases])
(import org.allbinary.animation.AnimationInterfaceFactoryInterface [AnimationInterfaceFactoryInterface])
(import org.allbinary.animation.ProceduralAnimationInterfaceFactoryInterface [ProceduralAnimationInterfaceFactoryInterface])
(defclass NullRotationAnimationFactory [#* (java_bases AnimationInterfaceFactoryInterface ProceduralAnimationInterfaceFactoryInterface)]
  (setv #^ NullRotationAnimationFactory NULL_ROTATION_ANIMATION_FACTORY None)
  (defn _init_fields [self]
    (setv self.NULL_ROTATION_ANIMATION_ARRAY (* [None] 0))
    (setv self.NULL_ANIMATION (NullRotationAnimation2))
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn [staticmethod] getFactoryInstance []
    (return NullRotationAnimationFactory.NULL_ROTATION_ANIMATION_FACTORY))
  (defn getInstance [self instanceId]
    (return self.NULL_ANIMATION))
  (defn getInstanceAnimation [self animationInterface]
    (return self.NULL_ANIMATION))
  (defn setInitialScale [self scaleProperties]
    (import org.allbinary.media.ScaleProperties [ScaleProperties])
    None))

; from org.allbinary.media.ScaleProperties import ScaleProperties
(import org.allbinary.animation.NullRotationAnimation2 [NullRotationAnimation2])
(defn _NullRotationAnimationFactory_NULL_ROTATION_ANIMATION_FACTORY []
  (return (NullRotationAnimationFactory)))

(lazy_static NullRotationAnimationFactory "NULL_ROTATION_ANIMATION_FACTORY" _NullRotationAnimationFactory_NULL_ROTATION_ANIMATION_FACTORY)

