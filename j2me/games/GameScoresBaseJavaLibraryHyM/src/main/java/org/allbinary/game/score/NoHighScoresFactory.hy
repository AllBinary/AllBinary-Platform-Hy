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
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(import org.allbinary.game.score.HighScoresBase [HighScoresBase])
(defclass [java_inherited_overloads] NoHighScoresFactory [HighScoresBase]
  (setv #^ NoHighScoresFactory instance None)
  (defn _java_defaults [self]
    (. (vars self) (setdefault "logUtil" None))
    (. (vars self) (setdefault "NO_HIGH_SCORES" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.NO_HIGH_SCORES (* [None] 0))
    None)
  (defn [staticmethod] getInstance []
    (return NoHighScoresFactory.instance))
  (defn __init__ [self]
    (__class__._java_defaults self)
    (. (super) (__init__))
    (__class__._init_fields self)
    None)
  (defn fetchHighScores [self #^ GameInfo gameInfo #^ HighScoresResultsListener highScoresResultsListener]
    (import org.allbinary.game.GameInfo [GameInfo])
    (self.logUtil.putF "Getting No HighScores" self "fetchHighScores")
    (highScoresResultsListener.setHighScoresArray self.NO_HIGH_SCORES)
    None)
  (defn createHighScoresHelper [self]
    (import org.allbinary.game.score.HighScoresHelperBase [HighScoresHelperBase])
    (return (HighScoresHelperBase))))

; from org.allbinary.game.GameInfo import GameInfo
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
(defn _NoHighScoresFactory_instance []
  (return (NoHighScoresFactory)))

(lazy_static NoHighScoresFactory "instance" _NoHighScoresFactory_instance)

