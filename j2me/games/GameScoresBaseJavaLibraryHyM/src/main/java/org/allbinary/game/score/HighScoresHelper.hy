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
(import java.lang.JavaRuntimeStatic [java_super_call])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import org.allbinary.game.score.HighScoresHelperBase [HighScoresHelperBase])
(defclass [java_inherited_overloads] HighScoresHelper [HighScoresHelperBase]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "circularIndexUtil" None))
    (. (vars self) (setdefault "lastIndex" 0))
    None)
  (defn _init_fields [self]
    (import org.allbinary.util.CircularIndexUtil [CircularIndexUtil])
    (setv self.circularIndexUtil (CircularIndexUtil.createInstanceAt 0 0))
    (setv self.lastIndex (- 1))
    None)
  (defn __init__ [self]
    (__class__._java_defaults self)
    (. (super) (__init__))
    (__class__._init_fields self)
    None)
  (defn setHighScoresArray [self #^ (get list HighScores) highScoresArrayP]
    (java_super_call (super) "setHighScoresArray" highScoresArrayP)
    (self.circularIndexUtil.setSize (len self.highScoresArrayP))
    None)
  (defn getNextHighScores [self]
    (setv highScores (get self.highScoresArrayP (self.circularIndexUtil.getIndex)))
    (setv index 0)
    (while (and (or (< (highScores.getTotal) 1) (= self.lastIndex (self.circularIndexUtil.getIndex))) (< index (len self.highScoresArrayP)))
      (self.circularIndexUtil.next)
      (setv highScores (get self.highScoresArrayP (self.circularIndexUtil.getIndex)))
      (setv index (if (!= index 2147483647) (+ index 1) (- 2147483648))))
    (setv self.lastIndex (self.circularIndexUtil.getIndex))
    (return highScores))
  (defn isAnyHighScores [self]
    (when (< (len self.highScoresArrayP) 1)
      (return False))
    (setv anyScores False)
    (setv highScores None)
    (for [index (range (if (and (<= (setx _jw (- (len self.highScoresArrayP) 1)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) (- 0 1) (- 1))]
      (setv highScores (get self.highScoresArrayP index))
      (when (> (highScores.getTotal) 0)
        (setv anyScores True)))
    (return anyScores)))

; from org.allbinary.util.CircularIndexUtil import CircularIndexUtil

