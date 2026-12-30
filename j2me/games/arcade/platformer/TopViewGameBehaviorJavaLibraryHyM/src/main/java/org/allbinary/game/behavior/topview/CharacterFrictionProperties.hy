; 
; AllBinary Open License Version 1 
; Copyright (c) 2006 AllBinary 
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
; package org.allbinary.game.behavior.topview
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import org.allbinary.game.physics.FrictionProperties [FrictionProperties])
(defclass [java_inherited_overloads] CharacterFrictionProperties [FrictionProperties]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "WATER_FRICTION_NOMINATOR" 0))
    (. (vars self) (setdefault "AIR_FRICTION_NOMINATOR" 0))
    (. (vars self) (setdefault "COLLISION_FRICTION_NOMINATOR" 0))
    None)
  (defn _init_fields [self]
    (when (not-in "WATER_FRICTION_NOMINATOR" (vars self))
      (setv self.WATER_FRICTION_NOMINATOR 0))
    (when (not-in "AIR_FRICTION_NOMINATOR" (vars self))
      (setv self.AIR_FRICTION_NOMINATOR 0))
    (when (not-in "COLLISION_FRICTION_NOMINATOR" (vars self))
      (setv self.COLLISION_FRICTION_NOMINATOR 0))
    None)
  (defn __init__ [self #^ int airFriction #^ int waterFriction #^ int collisionFriction]
    (__class__._java_defaults self)
    (import org.allbinary.game.physics.friction.FrictionData [FrictionData])
    (. (super) (__init__))
    (__class__._init_fields self)
    (setv self.AIR_FRICTION_NOMINATOR (- (FrictionData.getFrictionDenominator) airFriction))
    (setv self.COLLISION_FRICTION_NOMINATOR (- (FrictionData.getFrictionDenominator) collisionFriction))
    (setv self.WATER_FRICTION_NOMINATOR (- (FrictionData.getFrictionDenominator) waterFriction))
    None)
  (defn getWATER_FRICTION_NOMINATOR [self]
    (return self.WATER_FRICTION_NOMINATOR))
  (defn getAIR_FRICTION_NOMINATOR [self]
    (return self.AIR_FRICTION_NOMINATOR))
  (defn getCOLLISION_FRICTION_NOMINATOR [self]
    (return self.COLLISION_FRICTION_NOMINATOR)))

; from org.allbinary.game.physics.friction.FrictionData import FrictionData

