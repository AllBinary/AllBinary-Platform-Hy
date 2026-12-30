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
; package org.allbinary.game.layer
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import org.allbinary.game.physics.FrictionProperties [FrictionProperties])
(defclass [java_inherited_overloads] VehicleFrictionProperties [FrictionProperties]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "TIRE_FRICTION_NOMINATOR" 0))
    (. (vars self) (setdefault "BRAKE_FRICTION_NOMINATOR" 0))
    (. (vars self) (setdefault "AIR_FRICTION_NOMINATOR" 0))
    (. (vars self) (setdefault "CRASH_FRICTION_NOMINATOR" 0))
    None)
  (defn _init_fields [self]
    (when (not-in "TIRE_FRICTION_NOMINATOR" (vars self))
      (setv self.TIRE_FRICTION_NOMINATOR 0))
    (when (not-in "BRAKE_FRICTION_NOMINATOR" (vars self))
      (setv self.BRAKE_FRICTION_NOMINATOR 0))
    (when (not-in "AIR_FRICTION_NOMINATOR" (vars self))
      (setv self.AIR_FRICTION_NOMINATOR 0))
    (when (not-in "CRASH_FRICTION_NOMINATOR" (vars self))
      (setv self.CRASH_FRICTION_NOMINATOR 0))
    None)
  (defn __init__ [self #^ int tireFriction #^ int brakeFriction #^ int airFriction #^ int crashFriction]
    (__class__._java_defaults self)
    (import org.allbinary.game.physics.friction.FrictionData [FrictionData])
    (. (super) (__init__))
    (__class__._init_fields self)
    (setv self.TIRE_FRICTION_NOMINATOR (- (FrictionData.getFrictionDenominator) tireFriction))
    (setv self.BRAKE_FRICTION_NOMINATOR (- (FrictionData.getFrictionDenominator) brakeFriction))
    (setv self.AIR_FRICTION_NOMINATOR (- (FrictionData.getFrictionDenominator) airFriction))
    (setv self.CRASH_FRICTION_NOMINATOR (- (FrictionData.getFrictionDenominator) crashFriction))
    None)
  (defn getTireFrictionNominator [self]
    (return self.TIRE_FRICTION_NOMINATOR))
  (defn getBrakeFrictionNominator [self]
    (return self.BRAKE_FRICTION_NOMINATOR))
  (defn getAirFrictionNominator [self]
    (return self.AIR_FRICTION_NOMINATOR))
  (defn getCrashFrictionNominator [self]
    (return self.CRASH_FRICTION_NOMINATOR)))

; from org.allbinary.game.physics.friction.FrictionData import FrictionData

