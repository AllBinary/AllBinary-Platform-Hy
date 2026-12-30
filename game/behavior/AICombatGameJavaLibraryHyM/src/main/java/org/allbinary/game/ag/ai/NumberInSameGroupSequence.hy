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
; package org.allbinary.game.ag.ai
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(defclass NumberInSameGroupSequence []
  (defn _init_fields [self]
    (when (not-in "NUMBER_ON_SAME_TEAM_SEQUENCE_ZERO" (vars self))
      (setv self.NUMBER_ON_SAME_TEAM_SEQUENCE_ZERO None))
    (when (not-in "NUMBER_ON_SAME_TEAM_SEQUENCE_ONE" (vars self))
      (setv self.NUMBER_ON_SAME_TEAM_SEQUENCE_ONE None))
    (when (not-in "NUMBER_ON_SAME_TEAM_SEQUENCE_TWO" (vars self))
      (setv self.NUMBER_ON_SAME_TEAM_SEQUENCE_TWO None))
    (when (not-in "NUMBER_ON_SAME_TEAM_SEQUENCE_THREE" (vars self))
      (setv self.NUMBER_ON_SAME_TEAM_SEQUENCE_THREE None))
    (when (not-in "NUMBER_ON_SAME_TEAM_SEQUENCE_FOUR" (vars self))
      (setv self.NUMBER_ON_SAME_TEAM_SEQUENCE_FOUR None))
    (when (not-in "NUMBER_ON_SAME_TEAM_SEQUENCE_FIVE" (vars self))
      (setv self.NUMBER_ON_SAME_TEAM_SEQUENCE_FIVE None))
    (when (not-in "NUMBER_ON_SAME_TEAM_SEQUENCE_SIX" (vars self))
      (setv self.NUMBER_ON_SAME_TEAM_SEQUENCE_SIX None))
    (when (not-in "NUMBER_ON_SAME_TEAM_SEQUENCE_SEVEN" (vars self))
      (setv self.NUMBER_ON_SAME_TEAM_SEQUENCE_SEVEN None))
    (when (not-in "NUMBER_ON_SAME_TEAM_SEQUENCE_EIGHT" (vars self))
      (setv self.NUMBER_ON_SAME_TEAM_SEQUENCE_EIGHT None))
    (when (not-in "NUMBER_ON_SAME_TEAM_SEQUENCE_NINE" (vars self))
      (setv self.NUMBER_ON_SAME_TEAM_SEQUENCE_NINE None))
    (when (not-in "NUMBER_ON_SAME_TEAM_SEQUENCE" (vars self))
      (setv self.NUMBER_ON_SAME_TEAM_SEQUENCE None))
    None)
  (defn [staticmethod] getInstance []
    (return (NumberInSameGroupSequence)))
  (defn __init__ [self]
    (import org.allbinary.logic.math.SmallIntegerSingletonFactory [SmallIntegerSingletonFactory])
    (__class__._init_fields self)
    (setv smallIntegerSingletonFactory (SmallIntegerSingletonFactory.getInstance))
    (setv self.NUMBER_ON_SAME_TEAM_SEQUENCE_ZERO (smallIntegerSingletonFactory.getAt 100))
    (setv self.NUMBER_ON_SAME_TEAM_SEQUENCE_ONE (smallIntegerSingletonFactory.getAt 101))
    (setv self.NUMBER_ON_SAME_TEAM_SEQUENCE_TWO (smallIntegerSingletonFactory.getAt 102))
    (setv self.NUMBER_ON_SAME_TEAM_SEQUENCE_THREE (smallIntegerSingletonFactory.getAt 103))
    (setv self.NUMBER_ON_SAME_TEAM_SEQUENCE_FOUR (smallIntegerSingletonFactory.getAt 104))
    (setv self.NUMBER_ON_SAME_TEAM_SEQUENCE_FIVE (smallIntegerSingletonFactory.getAt 105))
    (setv self.NUMBER_ON_SAME_TEAM_SEQUENCE_SIX (smallIntegerSingletonFactory.getAt 106))
    (setv self.NUMBER_ON_SAME_TEAM_SEQUENCE_SEVEN (smallIntegerSingletonFactory.getAt 107))
    (setv self.NUMBER_ON_SAME_TEAM_SEQUENCE_EIGHT (smallIntegerSingletonFactory.getAt 108))
    (setv self.NUMBER_ON_SAME_TEAM_SEQUENCE_NINE (smallIntegerSingletonFactory.getAt 109))
    (setv self.NUMBER_ON_SAME_TEAM_SEQUENCE [self.NUMBER_ON_SAME_TEAM_SEQUENCE_ZERO self.NUMBER_ON_SAME_TEAM_SEQUENCE_ONE self.NUMBER_ON_SAME_TEAM_SEQUENCE_THREE self.NUMBER_ON_SAME_TEAM_SEQUENCE_FOUR self.NUMBER_ON_SAME_TEAM_SEQUENCE_FIVE self.NUMBER_ON_SAME_TEAM_SEQUENCE_SIX self.NUMBER_ON_SAME_TEAM_SEQUENCE_SEVEN self.NUMBER_ON_SAME_TEAM_SEQUENCE_EIGHT self.NUMBER_ON_SAME_TEAM_SEQUENCE_NINE])
    None))

; from org.allbinary.logic.math.SmallIntegerSingletonFactory import SmallIntegerSingletonFactory

