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
; package org.allbinary.animation.special
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(import java.lang.JavaRuntimeStatic [java_bases])
(import org.allbinary.animation.IndexedAnimation [IndexedAnimation])
(import org.allbinary.animation.special.SpecialAnimationInterface [SpecialAnimationInterface])
(defclass [java_inherited_overloads] SpecialAnimation [#* (java_bases IndexedAnimation SpecialAnimationInterface)]
  (setv #^ SpecialAnimation NULL_SPECIAL_ANIMATION None)
  (defn [staticmethod] getInstance []
    (return SpecialAnimation.NULL_SPECIAL_ANIMATION))
  (defn __init__ [self #^ AnimationBehavior animationBehavior]
    (import org.allbinary.animation.AnimationBehavior [AnimationBehavior])
    (. (super) (__init__ animationBehavior))
    None)
  (defn nextFrame [self]
    (import org.allbinary.animation.IndexedAnimationBehavior [IndexedAnimationBehavior])
    (setv indexedAnimationBehavior self.animationBehaviorP)
    (setv indexedAnimationBehavior.loopIndex (if (!= indexedAnimationBehavior.loopIndex 2147483647) (+ indexedAnimationBehavior.loopIndex 1) (- 2147483648)))
    None)
  (defn setLastFrame [self]
    None)
  (defn isComplete [self]
    (return False))
  (defn open [self]
    None)
  (defn close [self]
    None)
  (defn process [self]
    None))

; from org.allbinary.animation.AnimationBehavior import AnimationBehavior
; from org.allbinary.animation.IndexedAnimationBehavior import IndexedAnimationBehavior
(defn _SpecialAnimation_NULL_SPECIAL_ANIMATION []
  (import org.allbinary.animation.IndexedAnimationBehavior [IndexedAnimationBehavior])
  (return (SpecialAnimation (IndexedAnimationBehavior 1 250))))

(lazy_static SpecialAnimation "NULL_SPECIAL_ANIMATION" _SpecialAnimation_NULL_SPECIAL_ANIMATION)

