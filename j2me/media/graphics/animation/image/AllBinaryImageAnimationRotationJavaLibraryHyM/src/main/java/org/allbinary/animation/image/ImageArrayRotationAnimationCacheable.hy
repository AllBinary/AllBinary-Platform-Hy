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
; package org.allbinary.animation.image
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_bases])
(import org.allbinary.logic.util.cache.CacheableInterface [CacheableInterface])
(import org.allbinary.animation.image.AdjustedImageArrayRotationAnimation [AdjustedImageArrayRotationAnimation])
(defclass [java_inherited_overloads] ImageArrayRotationAnimationCacheable [#* (java_bases AdjustedImageArrayRotationAnimation CacheableInterface)]
  (defn __init__ [self #^ object anyType #^ AnimationBehavior animationBehavior]
    (import org.allbinary.animation.AnimationBehavior [AnimationBehavior])
    (. (super) (__init__ (anyType.getImageArray) (anyType.getAngleInfoP) (anyType.getTotalAngle) (anyType.getDx) (anyType.getDy) animationBehavior))
    None)
  (defn getKey [self]
    (import org.allbinary.logic.NullUtil [NullUtil])
    (return (. (NullUtil.getInstance) NULL_OBJECT)))
  (defn toString [self]
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (return (. (StringUtil.getInstance) EMPTY_STRING)))
  (defn __str__ [self]
    (return (self.toString))))

; from org.allbinary.animation.AnimationBehavior import AnimationBehavior
; from org.allbinary.logic.NullUtil import NullUtil
; from org.allbinary.logic.string.StringUtil import StringUtil

