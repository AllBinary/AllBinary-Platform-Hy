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
(import java.lang.JavaRuntimeStatic [java_super_call])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(import java.lang.JavaRuntimeStatic [java_bases])
(import org.allbinary.game.physics.velocity.BasicVelocityProperties [BasicVelocityProperties])
(import org.allbinary.game.physics.velocity.VelocityInterface [VelocityInterface])
(defclass [java_inherited_overloads] VelocityProperties [#* (java_bases BasicVelocityProperties VelocityInterface)]
  (setv #^ VelocityProperties NULL_VELOCITY_PROPERTIES None)
  (defn _java_defaults [self]
    (. (vars self) (setdefault "maxForwardVelocity" 0))
    (. (vars self) (setdefault "maxReverseVelocity" 0))
    None)
  (defn _init_fields [self]
    (when (not-in "maxForwardVelocity" (vars self))
      (setv self.maxForwardVelocity 0))
    (when (not-in "maxReverseVelocity" (vars self))
      (setv self.maxReverseVelocity 0))
    None)
  (defn __init__ [self #^ int maxForwardVelocity #^ int maxReverseVelocity]
    (__class__._java_defaults self)
    (. (super) (__init__))
    (__class__._init_fields self)
    (self.setMaxForwardVelocity maxForwardVelocity)
    (self.setMaxReverseVelocity maxReverseVelocity)
    None)
  (defn getMaxForwardVelocity [self]
    (return self.maxForwardVelocity))
  (defn setMaxForwardVelocity [self #^ int maxForwardVelocity]
    (setv self.maxForwardVelocity maxForwardVelocity)
    None)
  (defn getMaxReverseVelocity [self]
    (return self.maxReverseVelocity))
  (defn setMaxReverseVelocity [self #^ int maxReverseVelocity]
    (setv self.maxReverseVelocity maxReverseVelocity)
    None)
  (defn limitMaxXYForwardVelocity [self]
    (self.limitMaxXYVelocity (self.getMaxForwardVelocity))
    None)
  (defn limitMaxXYReverseVelocity [self]
    (self.limitMaxXYVelocity (self.getMaxReverseVelocity))
    None)
  (defn limitMaxYForwardVelocity [self]
    (self.limitMaxYVelocity (self.getMaxForwardVelocity))
    None)
  (defn limitMaxYReverseVelocity [self]
    (self.limitMaxYVelocity (self.getMaxReverseVelocity))
    None)
  (defn limitMaxXForwardVelocity [self]
    (self.limitMaxXVelocity (self.getMaxForwardVelocity))
    None)
  (defn limitMaxXReverseVelocity [self]
    (self.limitMaxXVelocity (self.getMaxReverseVelocity))
    None)
  (defn isOverXYMaxForwardVelocity [self]
    (return (self.isOverXYMaxVelocity (self.getMaxForwardVelocity))))
  (defn isOverXYMaxReverseVelocity [self]
    (return (self.isOverXYMaxVelocity (self.getMaxReverseVelocity))))
  (defn limitXYToForwardAndReverseMaxVelocity [self]
    (self.limitMaxXYForwardVelocity)
    (self.limitMaxXYReverseVelocity)
    None)
  (defn limitMaxXYVelocity [self #^ int maxVelocity]
    (self.limitMaxXVelocity maxVelocity)
    (self.limitMaxYVelocity maxVelocity)
    None)
  (defn limitMaxPositiveYVelocity [self #^ int maxVelocity]
    (when (> (self.velocityYBasicDecimal.getUnscaled) maxVelocity)
      (self.velocityYBasicDecimal.setint maxVelocity))
    None)
  (defn limitMaxNegativeYVelocity [self #^ int maxVelocity]
    (when (< (self.velocityYBasicDecimal.getUnscaled) (if (and (<= (setx _jw (- maxVelocity)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))
      (self.velocityYBasicDecimal.setint (if (and (<= (setx _jw (- maxVelocity)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000))))
    None)
  (defn limitMaxYVelocity [self #^ int maxVelocity]
    (self.limitMaxPositiveYVelocity maxVelocity)
    (self.limitMaxNegativeYVelocity maxVelocity)
    None)
  (defn limitMaxXVelocity [self #^ int maxVelocity]
    (when (> (self.velocityXBasicDecimal.getUnscaled) maxVelocity)
      (self.velocityXBasicDecimal.setint maxVelocity))
    (when (< (self.velocityXBasicDecimal.getUnscaled) (if (and (<= (setx _jw (- maxVelocity)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))
      (self.velocityXBasicDecimal.setint (if (and (<= (setx _jw (- maxVelocity)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000))))
    None)
  (defn isOverXYMaxVelocity [self #^ int maxVelocity]
    (when (> (self.velocityXBasicDecimal.getUnscaled) maxVelocity)
      (return True))
    (when (< (self.velocityXBasicDecimal.getUnscaled) (if (and (<= (setx _jw (- maxVelocity)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))
      (return True))
    (when (> (self.velocityYBasicDecimal.getUnscaled) maxVelocity)
      (return True))
    (when (< (self.velocityYBasicDecimal.getUnscaled) (if (and (<= (setx _jw (- maxVelocity)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))
      (return True))
    (return False))
  (defn setVelocityi [self #^ long magnitude #^ int angle #^ int otherAngle]
    (java_super_call (super) "setVelocityi" magnitude angle otherAngle)
    (self.limitXYToForwardAndReverseMaxVelocity)
    None)
  (defn addVelocityi [self #^ long magnitude #^ int angle #^ int otherAngle]
    (java_super_call (super) "addVelocityi" magnitude angle otherAngle)
    (self.limitXYToForwardAndReverseMaxVelocity)
    None))

(defn _VelocityProperties_NULL_VELOCITY_PROPERTIES []
  (return (VelocityProperties 0 0)))

(lazy_static VelocityProperties "NULL_VELOCITY_PROPERTIES" _VelocityProperties_NULL_VELOCITY_PROPERTIES)

