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
(import org.allbinary.animation.AnimationInterfaceFactoryInterface [AnimationInterfaceFactoryInterface])
(defclass SimultaneousCompoundIndexAnimationInterfaceFactory [AnimationInterfaceFactoryInterface]
  (defn _init_fields [self]
    (when (not-in "basicAnimationInterfaceFactoryInterfaceArray" (vars self))
      (setv self.basicAnimationInterfaceFactoryInterfaceArray None))
    (when (not-in "animationBehaviorFactory" (vars self))
      (setv self.animationBehaviorFactory None))
    None)
  (defn __init__ [self basicAnimationInterfaceFactoryInterfaceArray animationBehaviorFactory]
    (import org.allbinary.animation.AnimationBehaviorFactory [AnimationBehaviorFactory])
    (__class__._init_fields self)
    (setv self.basicAnimationInterfaceFactoryInterfaceArray basicAnimationInterfaceFactoryInterfaceArray)
    (setv self.animationBehaviorFactory animationBehaviorFactory)
    None)
  (defn getInstance [self instanceId]
    (import org.allbinary.animation.Animation [Animation])
    (import org.allbinary.animation.IndexedAnimation [IndexedAnimation])
    (setv size (len self.basicAnimationInterfaceFactoryInterfaceArray))
    (setv animationInterfaceArray (* [None] size))
    (for [index (range 0 size)]
      (setv (get animationInterfaceArray index) (. (get self.basicAnimationInterfaceFactoryInterfaceArray index) (getInstance instanceId))))
    (return (self.getOrCreate animationInterfaceArray)))
  (defn getOrCreate [self animationInterfaceArray]
    (import org.allbinary.animation.compound.SimultaneousCompoundIndexAnimation [SimultaneousCompoundIndexAnimation])
    (import org.allbinary.animation.Animation [Animation])
    (import org.allbinary.animation.IndexedAnimation [IndexedAnimation])
    (return (SimultaneousCompoundIndexAnimation animationInterfaceArray (self.animationBehaviorFactory.getOrCreateInstance))))
  (defn getBasicAnimationInterfaceFactoryInterfaceArray [self]
    (return self.basicAnimationInterfaceFactoryInterfaceArray))
  (defn setInitialScale [self scaleProperties]
    (import org.allbinary.media.ScaleProperties [ScaleProperties])
    None))

; from org.allbinary.animation.Animation import Animation
; from org.allbinary.animation.AnimationBehaviorFactory import AnimationBehaviorFactory
; from org.allbinary.animation.IndexedAnimation import IndexedAnimation
; from org.allbinary.logic.communication.log.ForcedLogUtil import ForcedLogUtil
; from org.allbinary.media.ScaleProperties import ScaleProperties

