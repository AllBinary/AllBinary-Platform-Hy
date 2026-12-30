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
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass Driver []
  (setv #^ Driver NULL_DRIVER None)
  (defn _init_fields [self]
    (import org.allbinary.logic.math.SmallIntegerSingletonFactory [SmallIntegerSingletonFactory])
    (setv self.turnSpeed (. (SmallIntegerSingletonFactory.getInstance) (getAt 0)))
    (setv self.trackPathSelectionSkill (. (SmallIntegerSingletonFactory.getInstance) (getAt 0)))
    (when (not-in "aggression" (vars self))
      (setv self.aggression None))
    None)
  (defn __init__ [self #^ int turnSpeed #^ int trackPathSelectionSkill #^ Aggression aggression]
    (__class__._init_fields self)
    (self.setTurnSpeed turnSpeed)
    (self.setTrackPathSelectionSkill trackPathSelectionSkill)
    (setv self.aggression aggression)
    None)
  (defn getTurnSpeed [self]
    (return self.turnSpeed))
  (defn setTurnSpeed [self #^ int turnSpeed]
    (setv self.turnSpeed turnSpeed)
    None)
  (defn getTrackPathSelectionSkill [self]
    (return self.trackPathSelectionSkill))
  (defn setTrackPathSelectionSkill [self #^ int trackPathSelectionSkill]
    (setv self.trackPathSelectionSkill trackPathSelectionSkill)
    None)
  (defn getAggression [self]
    (return self.aggression))
  (defn setAggression [self #^ Aggression aggression]
    (setv self.aggression aggression)
    None))

; from org.allbinary.logic.math.SmallIntegerSingletonFactory import SmallIntegerSingletonFactory
(defn _Driver_NULL_DRIVER []
  (import org.allbinary.game.layer.Aggression [Aggression])
  (import org.allbinary.logic.math.SmallIntegerSingletonFactory [SmallIntegerSingletonFactory])
  (return (Driver (. (SmallIntegerSingletonFactory.getInstance) (getAt 0)) (. (SmallIntegerSingletonFactory.getInstance) (getAt 0)) (Aggression (. (SmallIntegerSingletonFactory.getInstance) (getAt 0)) (. (SmallIntegerSingletonFactory.getInstance) (getAt 0)) (. (SmallIntegerSingletonFactory.getInstance) (getAt 0))))))

(lazy_static Driver "NULL_DRIVER" _Driver_NULL_DRIVER)

