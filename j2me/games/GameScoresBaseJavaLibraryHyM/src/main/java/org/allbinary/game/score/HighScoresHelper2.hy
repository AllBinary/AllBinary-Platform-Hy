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
(defclass [java_inherited_overloads] HighScoresHelper2 [HighScoresHelperBase]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "circularIndexUtil" None))
    (. (vars self) (setdefault "selectedHighScores" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.util.CircularIndexUtil [CircularIndexUtil])
    (setv self.circularIndexUtil (CircularIndexUtil.createInstanceAt 0 0))
    (setv self.selectedHighScores (NullHighScoresSingletonFactory.getInstance))
    None)
  (defn __init__ [self]
    (__class__._java_defaults self)
    (. (super) (__init__))
    (__class__._init_fields self)
    None)
  (defn setSelectedHighScores [self #^ HighScores selectedHighScores]
    (setv self.selectedHighScores selectedHighScores)
    None)
  (defn getSelectedHighScores [self]
    (return self.selectedHighScores))
  (defn setHighScoresArray [self #^ (get list HighScores) highScoresArrayP]
    (java_super_call (super) "setHighScoresArray" highScoresArrayP)
    (self.circularIndexUtil.setSize (len self.highScoresArrayP))
    (self.selectHighScores)
    None)
  (defn selectHighScores [self]
    (import org.allbinary.game.score.NullHighScoresSingletonFactory [NullHighScoresSingletonFactory])
    (when (= (len self.highScoresArrayP) 0)
      (self.setSelectedHighScores (NullHighScoresSingletonFactory.getInstance))
      (return))
    (self.circularIndexUtil.next)
    (setv highScores (get self.highScoresArrayP (self.circularIndexUtil.getIndex)))
    (setv index 0)
    (while (and (< (highScores.getTotal) 1) (< index (len self.highScoresArrayP)))
      (setv highScores (get self.highScoresArrayP (self.circularIndexUtil.next)))
      (setv index (if (!= index 2147483647) (+ index 1) (- 2147483648))))
    (self.setSelectedHighScores highScores)
    None))

; from org.allbinary.util.CircularIndexUtil import CircularIndexUtil
(import org.allbinary.game.score.NullHighScoresSingletonFactory [NullHighScoresSingletonFactory])

