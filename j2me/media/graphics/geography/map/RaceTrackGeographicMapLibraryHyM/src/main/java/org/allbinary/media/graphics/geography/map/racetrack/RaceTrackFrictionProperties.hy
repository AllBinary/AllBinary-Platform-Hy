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
; package org.allbinary.media.graphics.geography.map.racetrack
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(defclass RaceTrackFrictionProperties []
  (defn _init_fields [self]
    (when (not-in "ROAD_FRICTION_NOMINATOR" (vars self))
      (setv self.ROAD_FRICTION_NOMINATOR 0))
    (when (not-in "GROUND_FRICTION_NOMINATOR" (vars self))
      (setv self.GROUND_FRICTION_NOMINATOR 0))
    None)
  (defn __init__ [self #^ int roadFriction #^ int groundFriction]
    (import org.allbinary.game.physics.friction.FrictionData [FrictionData])
    (__class__._init_fields self)
    (setv self.ROAD_FRICTION_NOMINATOR (- (FrictionData.getFrictionDenominator) roadFriction))
    (setv self.GROUND_FRICTION_NOMINATOR (- (FrictionData.getFrictionDenominator) groundFriction))
    None)
  (defn getRoadFrictionNominator [self]
    (return self.ROAD_FRICTION_NOMINATOR))
  (defn getGroundFrictionNominator [self]
    (return self.GROUND_FRICTION_NOMINATOR)))

; from org.allbinary.game.physics.friction.FrictionData import FrictionData

