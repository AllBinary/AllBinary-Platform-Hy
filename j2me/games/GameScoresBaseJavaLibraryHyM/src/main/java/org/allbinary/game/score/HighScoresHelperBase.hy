; 
; AllBinary Open License Version 1 
; Copyright (c) 2022 AllBinary 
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
(import org.allbinary.game.score.HighScoresHelperBaseInterface [HighScoresHelperBaseInterface])
(defclass HighScoresHelperBase [HighScoresHelperBaseInterface]
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.highScoresArrayP (. (LastFetchHighScoresFactory.getInstance) highScoresArray))
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn setHighScoresArray [self highScoresArrayP]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (if (is-not highScoresArrayP None)
      (do
        (setv commonStrings (CommonStrings.getInstance))
        (self.logUtil.putF (str (. (StringMaker) (append commonStrings.START) (appendint (len highScoresArrayP)))) self "setHighScoresArray"))
      (do
        (setv commonStrings (CommonStrings.getInstance))
        (self.logUtil.putF commonStrings.START self "setHighScoresArray")))
    (setv self.highScoresArrayP highScoresArrayP)
    None)
  (defn getNextHighScores [self]
    (import org.allbinary.game.score.NullHighScoresSingletonFactory [NullHighScoresSingletonFactory])
    (return (NullHighScoresSingletonFactory.getInstance)))
  (defn isAnyHighScores [self]
    (raise (RuntimeError)))
  (defn setSelectedHighScores [self selectedHighScores]
    None)
  (defn getSelectedHighScores [self]
    (import org.allbinary.game.score.NullHighScoresSingletonFactory [NullHighScoresSingletonFactory])
    (return (NullHighScoresSingletonFactory.getInstance)))
  (defn getHighScoresArray [self]
    (return self.highScoresArrayP))
  (defn selectHighScores [self]
    None))

; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.string.CommonStrings import CommonStrings
(import org.allbinary.game.score.LastFetchHighScoresFactory [LastFetchHighScoresFactory])

