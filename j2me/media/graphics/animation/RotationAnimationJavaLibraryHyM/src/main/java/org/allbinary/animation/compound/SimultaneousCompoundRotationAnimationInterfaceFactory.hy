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
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import org.allbinary.animation.compound.CompoundAnimationInterfaceFactory [CompoundAnimationInterfaceFactory])
(defclass [java_inherited_overloads] SimultaneousCompoundRotationAnimationInterfaceFactory [CompoundAnimationInterfaceFactory]
  (defn __init__ [self #^ (get list AnimationInterfaceFactoryInterface) basicAnimationInterfaceFactoryInterfaceArray #^ AnimationBehaviorFactory animationBehaviorFactory]
    (import org.allbinary.animation.AnimationBehaviorFactory [AnimationBehaviorFactory])
    (import org.allbinary.animation.AnimationInterfaceFactoryInterface [AnimationInterfaceFactoryInterface])
    (import org.allbinary.logic.communication.log.ForcedLogUtil [ForcedLogUtil])
    (. (super) (__init__ basicAnimationInterfaceFactoryInterfaceArray animationBehaviorFactory))
    (when (is animationBehaviorFactory (AnimationBehaviorFactory.getInstance))
      (ForcedLogUtil.log "Using default AnimationBehaviorFactory with IndexedAnimationFactory" self))
    None)
  (defn createArray [self #^ int size]
    (import org.allbinary.animation.Animation [Animation])
    (import org.allbinary.animation.RotationAnimation [RotationAnimation])
    (return (* [None] size)))
  (defn createAnimation [self #^ (get list Animation) animationInterfaceArray]
    (import org.allbinary.animation.compound.SimultaneousCompoundRotationAnimation [SimultaneousCompoundRotationAnimation])
    (import org.allbinary.animation.Animation [Animation])
    (import org.allbinary.animation.RotationAnimation [RotationAnimation])
    (return (SimultaneousCompoundRotationAnimation animationInterfaceArray (self.animationBehaviorFactory.getOrCreateInstance)))))

; from org.allbinary.animation.Animation import Animation
; from org.allbinary.animation.AnimationBehaviorFactory import AnimationBehaviorFactory
; from org.allbinary.animation.AnimationInterfaceFactoryInterface import AnimationInterfaceFactoryInterface
; from org.allbinary.animation.RotationAnimation import RotationAnimation
; from org.allbinary.logic.communication.log.ForcedLogUtil import ForcedLogUtil

