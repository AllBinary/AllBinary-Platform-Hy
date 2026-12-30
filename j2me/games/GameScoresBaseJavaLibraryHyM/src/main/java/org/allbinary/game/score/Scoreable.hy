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
; package org.allbinary.game.score
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(import org.allbinary.game.score.ScoreableInterface [ScoreableInterface])
(defclass Scoreable [ScoreableInterface]
  (setv #^ int ID None)
  (defn _init_fields [self]
    (when (not-in "points" (vars self))
      (setv self.points 0))
    None)
  (defn __init__ [self #^ int points]
    (__class__._init_fields self)
    (setv self.points points)
    None)
  (defn addPoints [self #^ int points]
    (setv self.points (if (and (<= (setx _jw (+ self.points points)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))
    None)
  (defn removePoints [self #^ int points]
    (setv self.points (if (and (<= (setx _jw (- self.points points)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))
    None)
  (defn setPoints [self #^ int points]
    (setv self.points points)
    None)
  (defn getPoints [self]
    (return self.points)))

; from org.allbinary.logic.math.SmallIntegerSingletonFactory import SmallIntegerSingletonFactory
(defn _Scoreable_ID []
  (import org.allbinary.logic.math.SmallIntegerSingletonFactory [SmallIntegerSingletonFactory])
  (return (. (SmallIntegerSingletonFactory.getInstance) (getAt 3))))

(lazy_static Scoreable "ID" _Scoreable_ID)

