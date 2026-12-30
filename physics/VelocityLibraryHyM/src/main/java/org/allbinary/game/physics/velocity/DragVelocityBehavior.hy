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
; package org.allbinary.game.physics.velocity
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(import org.allbinary.game.physics.velocity.VelocityBehaviorBase [VelocityBehaviorBase])
(defclass [java_inherited_overloads] DragVelocityBehavior [VelocityBehaviorBase]
  (setv #^ DragVelocityBehavior instance None)
  (defn __init__ [self]
    (. (super) (__init__))
    None)
  (defn reduce [self #^ BasicVelocityProperties velocityProperties #^ int nominator #^ int denominator]
    (import org.allbinary.logic.math.BasicDecimal [BasicDecimal])
    (when (!= (. (velocityProperties.getVelocityXBasicDecimalP) (getUnscaled)) 0)
      (setv basicDecimal (velocityProperties.getVelocityXBasicDecimalP))
      (basicDecimal.multiplyint nominator)
      (basicDecimal.divideint denominator))
    (when (!= (. (velocityProperties.getVelocityYBasicDecimalP) (getUnscaled)) 0)
      (setv basicDecimal (velocityProperties.getVelocityYBasicDecimalP))
      (basicDecimal.multiplyint nominator)
      (basicDecimal.divideint denominator))
    None)
  (defn reduceX [self #^ BasicVelocityProperties velocityProperties #^ int nominator #^ int denominator]
    (import org.allbinary.logic.math.BasicDecimal [BasicDecimal])
    (setv basicDecimal (velocityProperties.getVelocityXBasicDecimalP))
    (when (!= (basicDecimal.getUnscaled) 0)
      (basicDecimal.multiplyint nominator)
      (basicDecimal.divideint denominator))
    None)
  (defn reduceY [self #^ BasicVelocityProperties velocityProperties #^ int nominator #^ int denominator]
    (import org.allbinary.logic.math.BasicDecimal [BasicDecimal])
    (when (!= (. (velocityProperties.getVelocityYBasicDecimalP) (getUnscaled)) 0)
      (setv basicDecimal (velocityProperties.getVelocityYBasicDecimalP))
      (basicDecimal.multiplyint nominator)
      (basicDecimal.divideint denominator))
    None))

; from org.allbinary.logic.math.BasicDecimal import BasicDecimal
(defn _DragVelocityBehavior_instance []
  (return (DragVelocityBehavior)))

(lazy_static DragVelocityBehavior "instance" _DragVelocityBehavior_instance)

