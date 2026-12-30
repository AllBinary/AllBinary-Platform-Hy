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
; package org.allbinary.game.layer.hud
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_predicate])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass LapInfo []
  (setv #^ LapInfo NULL_LAP_INFO None)
  (defn _init_fields [self]
    (when (not-in "numberOfLaps" (vars self))
      (setv self.numberOfLaps 0))
    (when (not-in "totalLaps" (vars self))
      (setv self.totalLaps 0))
    None)
  (defn __init__ [self #^ int totalLaps]
    (__class__._init_fields self)
    (setv self.totalLaps totalLaps)
    (setv self.numberOfLaps 1)
    None)
  (defn add [self]
    (setv self.numberOfLaps (if (!= self.numberOfLaps 2147483647) (+ self.numberOfLaps 1) (- 2147483648)))
    None)
  (defn getCurrentLap [self]
    (return self.numberOfLaps))
  (defn getTotalLaps [self]
    (return self.totalLaps))
  (defn isDone [self]
    (when (>= self.numberOfLaps self.totalLaps)
      (return True))
    (return False))
  (defn toString [self]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (setv stringBuffer (StringMaker))
    (stringBuffer.append "isDone: ")
    (stringBuffer.appendboolean (java_predicate self "isDone"))
    (stringBuffer.append " CurrentLap: ")
    (stringBuffer.appendint (self.getCurrentLap))
    (stringBuffer.append " Total Laps: ")
    (stringBuffer.appendint (self.getTotalLaps))
    (return (str stringBuffer)))
  (defn __str__ [self]
    (return (self.toString))))

; from org.allbinary.logic.string.StringMaker import StringMaker
(defn _LapInfo_NULL_LAP_INFO []
  (return (LapInfo (- 1))))

(lazy_static LapInfo "NULL_LAP_INFO" _LapInfo_NULL_LAP_INFO)

