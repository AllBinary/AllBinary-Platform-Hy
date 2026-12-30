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
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(import java.lang.JavaRuntimeStatic [java_bases])
(import org.allbinary.animation.AnimationInterfaceFactoryInterface [AnimationInterfaceFactoryInterface])
(import org.allbinary.animation.ProceduralAnimationInterfaceFactoryInterface [ProceduralAnimationInterfaceFactoryInterface])
(defclass NullSpecialAnimationFactory [#* (java_bases AnimationInterfaceFactoryInterface ProceduralAnimationInterfaceFactoryInterface)]
  (setv #^ NullSpecialAnimationFactory NULL_SPECIAL_ANIMATION_FACTORY None)
  (defn __init__ [self]
    None)
  (defn [staticmethod] getFactoryInstance []
    (return NullSpecialAnimationFactory.NULL_SPECIAL_ANIMATION_FACTORY))
  (defn getInstance [self #^ int instanceId]
    (import org.allbinary.animation.special.SpecialAnimation [SpecialAnimation])
    (return (SpecialAnimation.getInstance)))
  (defn getInstanceAnimation [self #^ Animation animationInterface]
    (import org.allbinary.animation.special.SpecialAnimation [SpecialAnimation])
    (return (SpecialAnimation.getInstance)))
  (defn setInitialScale [self #^ ScaleProperties scaleProperties]
    (import org.allbinary.media.ScaleProperties [ScaleProperties])
    None))

; from org.allbinary.animation.special.SpecialAnimation import SpecialAnimation
; from org.allbinary.media.ScaleProperties import ScaleProperties
(defn _NullSpecialAnimationFactory_NULL_SPECIAL_ANIMATION_FACTORY []
  (return (NullSpecialAnimationFactory)))

(lazy_static NullSpecialAnimationFactory "NULL_SPECIAL_ANIMATION_FACTORY" _NullSpecialAnimationFactory_NULL_SPECIAL_ANIMATION_FACTORY)

