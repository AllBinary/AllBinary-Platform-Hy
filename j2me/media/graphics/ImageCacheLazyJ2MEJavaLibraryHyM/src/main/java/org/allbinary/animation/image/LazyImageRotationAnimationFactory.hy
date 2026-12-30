; 
; AllBinary Open License Version 1 
; Copyright (c) 2022 AllBinary 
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
(import java.lang.JavaRuntimeStatic [java_predicate])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import org.allbinary.animation.AnimationInterfaceFactoryInterface [AnimationInterfaceFactoryInterface])
(defclass LazyImageRotationAnimationFactory [AnimationInterfaceFactoryInterface]
  (defn _init_fields [self]
    (import org.allbinary.media.ScaleProperties [ScaleProperties])
    (when (not-in "layoutIndex" (vars self))
      (setv self.layoutIndex 0))
    (when (not-in "animationInterfaceFactoryInterface" (vars self))
      (setv self.animationInterfaceFactoryInterface None))
    (setv self.scaleProperties ScaleProperties.instance)
    None)
  (defn __init__ [self #^ int layoutIndex #^ int associatedLazyAnimationId #^ BaseImageAnimationFactory animationInterfaceFactoryInterface]
    (import org.allbinary.animation.AnimationBehaviorFactory [AnimationBehaviorFactory])
    (import org.allbinary.image.ImageCacheFactory [ImageCacheFactory])
    (import org.allbinary.logic.communication.log.ForcedLogUtil [ForcedLogUtil])
    (__class__._init_fields self)
    (setv self.layoutIndex layoutIndex)
    (setv self.animationInterfaceFactoryInterface animationInterfaceFactoryInterface)
    (setv (. (ImageCacheFactory.getInstance) hasAnyLazyAnimationFactories) True)
    (when (is self.animationInterfaceFactoryInterface.animationBehaviorFactory (AnimationBehaviorFactory.getInstance))
      (ForcedLogUtil.log "Using default AnimationBehaviorFactory with IndexedAnimationFactory" self))
    None)
  (defn getInstance [self #^ int instanceId]
    (import org.allbinary.animation.image.LazyImageRotationAnimation [LazyImageRotationAnimation])
    (import org.allbinary.animation.Animation [Animation])
    (if (java_predicate (self.animationInterfaceFactoryInterface.getImage) "isReady")
      (do
        (self.animationInterfaceFactoryInterface.setInitialScale self.scaleProperties)
        (return (self.animationInterfaceFactoryInterface.getInstance instanceId)))
      (return (LazyImageRotationAnimation self.layoutIndex instanceId self.scaleProperties self.animationInterfaceFactoryInterface (self.animationInterfaceFactoryInterface.animationBehaviorFactory.getOrCreateInstance))))
    None)
  (defn setInitialScale [self #^ ScaleProperties scaleProperties]
    (import org.allbinary.media.ScaleProperties [ScaleProperties])
    (setv self.scaleProperties scaleProperties)
    None))

; from org.allbinary.animation.Animation import Animation
; from org.allbinary.animation.AnimationBehaviorFactory import AnimationBehaviorFactory
; from org.allbinary.image.ImageCacheFactory import ImageCacheFactory
; from org.allbinary.logic.communication.log.ForcedLogUtil import ForcedLogUtil
; from org.allbinary.media.ScaleProperties import ScaleProperties

