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
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_bases])
(import org.allbinary.animation.Animation [Animation])
(import org.allbinary.animation.IndexedAnimationInterface [IndexedAnimationInterface])
(defclass [java_inherited_overloads] IndexedAnimation [#* (java_bases Animation IndexedAnimationInterface)]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "logUtil" None))
    (. (vars self) (setdefault "commonStrings" None))
    (. (vars self) (setdefault "animationBehaviorP" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.commonStrings (CommonStrings.getInstance))
    (when (not-in "animationBehaviorP" (vars self))
      (setv self.animationBehaviorP None))
    None)
  (defn __init__ [self #^ AnimationBehavior animationBehavior]
    (__class__._java_defaults self)
    (. (super) (__init__))
    (__class__._init_fields self)
    (setv self.animationBehaviorP animationBehavior)
    None)
  (defn getAnimationBehavior [self]
    (return self.animationBehaviorP))
  (defn reset [self]
    (self.animationBehaviorP.reset)
    (self.setFrame 0)
    None)
  (defn setFrame [self #^ int index]
    None)
  (defn getFrame [self]
    (return 0))
  (defn getAnimationSize [self]
    (raise (Exception self.commonStrings.NOT_IMPLEMENTED)))
  (defn getSize [self]
    (return 0))
  (defn previousFrame [self]
    None)
  (defn isLastFrame [self]
    (if (= (self.getFrame) (if (and (<= (setx _jw (- (self.getSize) 1)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))
      (return True)
      (return False))
    None)
  (defn setSequence [self #^ (get list int) sequence]
    None)
  (defn getSequence [self]
    (import org.allbinary.logic.math.PrimitiveIntUtil [PrimitiveIntUtil])
    (return (PrimitiveIntUtil.getArrayInstance)))
  (defn setState [self #^ IndexedAnimation indexedAnimation]
    (self.setFrame (indexedAnimation.getFrame))
    (self.setDx (indexedAnimation.getDx))
    (self.setDy (indexedAnimation.getDy))
    None)
  (defn getWidth [self]
    (return 0))
  (defn getHeight [self]
    (return 0)))

; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.math.PrimitiveIntUtil import PrimitiveIntUtil
; from org.allbinary.string.CommonStrings import CommonStrings

