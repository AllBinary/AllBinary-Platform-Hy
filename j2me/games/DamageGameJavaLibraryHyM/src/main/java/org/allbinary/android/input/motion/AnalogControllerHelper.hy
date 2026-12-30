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
; package org.allbinary.android.input.motion
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_predicate])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(defclass AnalogControllerHelper []
  (defn _init_fields [self]
    (import org.allbinary.time.TimeDelayHelper [TimeDelayHelper])
    (when (not-in "reduceTimeFactor" (vars self))
      (setv self.reduceTimeFactor 0))
    (setv self.SCALE_VALUE (. (AnalogControllerConfigurationFactory.getInstance) SCALE_VALUE))
    (setv self.rightTimeElapsedHelper (TimeDelayHelper 0))
    (setv self.leftTimeElapsedHelper (TimeDelayHelper 0))
    (setv self.downTimeElapsedHelper (TimeDelayHelper 0))
    (setv self.upTimeElapsedHelper (TimeDelayHelper 0))
    None)
  (defn __init__ [self #^ int reduceTimeFactor]
    (__class__._init_fields self)
    (setv self.reduceTimeFactor reduceTimeFactor)
    None)
  (defn right [self #^ CollidableDestroyableDamageableLayer collidableDestroyableDamageableLayer #^ int xAnalogValue]
    (import org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer [CollidableDestroyableDamageableLayer])
    (setv self.rightTimeElapsedHelper.delay (>> (int (if (and (<= (setx _jw (- self.SCALE_VALUE xAnalogValue)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000))) (& (int self.reduceTimeFactor) 31)))
    (when (java_predicate self.rightTimeElapsedHelper "isTimeTNT")
      (collidableDestroyableDamageableLayer.right))
    None)
  (defn left [self #^ CollidableDestroyableDamageableLayer collidableDestroyableDamageableLayer #^ int xAnalogValue]
    (import org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer [CollidableDestroyableDamageableLayer])
    (setv self.leftTimeElapsedHelper.delay (>> (int (if (and (<= (setx _jw (+ self.SCALE_VALUE xAnalogValue)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000))) (& (int self.reduceTimeFactor) 31)))
    (when (java_predicate self.leftTimeElapsedHelper "isTimeTNT")
      (collidableDestroyableDamageableLayer.left))
    None)
  (defn up [self #^ CollidableDestroyableDamageableLayer collidableDestroyableDamageableLayer #^ int xAnalogValue]
    (import org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer [CollidableDestroyableDamageableLayer])
    (setv self.upTimeElapsedHelper.delay (>> (int (if (and (<= (setx _jw (- self.SCALE_VALUE xAnalogValue)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000))) (& (int self.reduceTimeFactor) 31)))
    (when (java_predicate self.upTimeElapsedHelper "isTimeTNT")
      (collidableDestroyableDamageableLayer.up))
    None)
  (defn down [self #^ CollidableDestroyableDamageableLayer collidableDestroyableDamageableLayer #^ int xAnalogValue]
    (import org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer [CollidableDestroyableDamageableLayer])
    (setv self.downTimeElapsedHelper.delay (>> (int (if (and (<= (setx _jw (+ self.SCALE_VALUE xAnalogValue)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000))) (& (int self.reduceTimeFactor) 31)))
    (when (java_predicate self.downTimeElapsedHelper "isTimeTNT")
      (collidableDestroyableDamageableLayer.down))
    None))

; from org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer import CollidableDestroyableDamageableLayer
; from org.allbinary.time.TimeDelayHelper import TimeDelayHelper
(import org.allbinary.android.input.motion.AnalogControllerConfigurationFactory [AnalogControllerConfigurationFactory])

