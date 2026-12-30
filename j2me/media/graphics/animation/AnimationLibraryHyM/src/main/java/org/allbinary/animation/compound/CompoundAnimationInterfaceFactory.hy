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
; package org.allbinary.animation.compound
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import org.allbinary.animation.AnimationInterfaceFactoryInterface [AnimationInterfaceFactoryInterface])
(defclass CompoundAnimationInterfaceFactory [AnimationInterfaceFactoryInterface]
  (defn _init_fields [self]
    (when (not-in "basicAnimationInterfaceFactoryInterfaceArrayP" (vars self))
      (setv self.basicAnimationInterfaceFactoryInterfaceArrayP None))
    (when (not-in "animationBehaviorFactory" (vars self))
      (setv self.animationBehaviorFactory None))
    None)
  (defn __init__ [self #^ (get list AnimationInterfaceFactoryInterface) basicAnimationInterfaceFactoryInterfaceArray #^ AnimationBehaviorFactory animationBehaviorFactory]
    (import org.allbinary.animation.AnimationBehaviorFactory [AnimationBehaviorFactory])
    (__class__._init_fields self)
    (setv self.basicAnimationInterfaceFactoryInterfaceArrayP basicAnimationInterfaceFactoryInterfaceArray)
    (setv self.animationBehaviorFactory animationBehaviorFactory)
    None)
  (defn getInstance [self #^ int instanceId]
    (import org.allbinary.animation.Animation [Animation])
    (setv size (len self.basicAnimationInterfaceFactoryInterfaceArrayP))
    (setv animationInterfaceArray (self.createArray size))
    (for [index (range 0 size)]
      (setv (get animationInterfaceArray index) (. (get self.basicAnimationInterfaceFactoryInterfaceArrayP index) (getInstance instanceId))))
    (return (self.createAnimation animationInterfaceArray)))
  (defn createArray [self #^ int size]
    (import org.allbinary.animation.Animation [Animation])
    (import org.allbinary.animation.NullAnimationFactory [NullAnimationFactory])
    (return (. (NullAnimationFactory.getFactoryInstance) EMPTY_ARRAY)))
  (defn createAnimation [self #^ (get list Animation) animationInterfaceArray]
    (import org.allbinary.animation.Animation [Animation])
    (import org.allbinary.animation.NullAnimationFactory [NullAnimationFactory])
    (return (. (NullAnimationFactory.getFactoryInstance) (getInstance 0))))
  (defn getBasicAnimationInterfaceFactoryInterfaceArray [self]
    (return self.basicAnimationInterfaceFactoryInterfaceArrayP))
  (defn setInitialScale [self #^ ScaleProperties scaleProperties]
    (import org.allbinary.media.ScaleProperties [ScaleProperties])
    (setv size (len self.basicAnimationInterfaceFactoryInterfaceArrayP))
    (for [index (range 0 size)]
      (. (get self.basicAnimationInterfaceFactoryInterfaceArrayP index) (setInitialScale scaleProperties)))
    None))

; from org.allbinary.animation.Animation import Animation
; from org.allbinary.animation.AnimationBehaviorFactory import AnimationBehaviorFactory
; from org.allbinary.animation.NullAnimationFactory import NullAnimationFactory
; from org.allbinary.logic.communication.log.ForcedLogUtil import ForcedLogUtil
; from org.allbinary.media.ScaleProperties import ScaleProperties

