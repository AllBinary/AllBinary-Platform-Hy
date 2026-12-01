; Generated Code Do Not Modify
; package org.allbinary.game.score
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import org.allbinary.game.score.HighScoresBase [HighScoresBase])
(defclass [java_inherited_overloads] BasicHighScoresFactory [HighScoresBase]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "logUtil" None))
    (. (vars self) (setdefault "abeClientInformation" None))
    (. (vars self) (setdefault "highScoresArray" None))
    (. (vars self) (setdefault "TOP" None))
    (. (vars self) (setdefault "SCORES" None))
    (. (vars self) (setdefault "PERSONAL_HIGH_SCORES" None))
    (. (vars self) (setdefault "FETCH" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    (when (not-in "abeClientInformation" (vars self))
      (setv self.abeClientInformation None))
    (setv self.highScoresArray (* [None] 1))
    (setv self.TOP "Top")
    (setv self.SCORES "Scores")
    (setv self.PERSONAL_HIGH_SCORES "Personal Top Scores")
    (setv self.FETCH "fetchHighScores")
    None)
  (defn __init__ [self abeClientInformation softwareInformation]
    (__class__._java_defaults self)
    (import org.allbinary.logic.system.SoftwareInformation [SoftwareInformation])
    (import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface [AbeClientInformationInterface])
    (. (super) (__init__))
    (__class__._init_fields self)
    (setv self.abeClientInformation abeClientInformation)
    None)
  (defn fetchHighScores [self gameInfo highScoresResultsListener]
    (import org.allbinary.game.GameInfo [GameInfo])
    (self.logUtil.putF "Getting Local HighScores" self self.FETCH)
    (self.fetchHighScoresPreload gameInfo highScoresResultsListener True)
    None)
  (defn fetchHighScoresPreload [self gameInfo highScoresResultsListener preload]
    (import org.allbinary.game.score.RecordStoreHighScores [RecordStoreHighScores])
    (import org.allbinary.game.score.ScoreComparator [ScoreComparator])
    (import org.allbinary.game.GameInfo [GameInfo])
    (try
      (setv (get self.highScoresArray 0) (RecordStoreHighScores.getInstance self.abeClientInformation gameInfo self.TOP self.PERSONAL_HIGH_SCORES self.SCORES (ScoreComparator True)))
      (highScoresResultsListener.setHighScoresArray self.highScoresArray)
      (except [e Exception]
        (self.logUtil.put self.commonStrings.EXCEPTION self self.FETCH e)))
    None)
  (defn createHighScoresHelper [self]
    (import org.allbinary.game.score.HighScoresHelper2 [HighScoresHelper2])
    (return (HighScoresHelper2)))
  (defn [staticmethod] loaded [index2]
    (when (>= index2 0)
      (return True))
    (return False)))

; from org.allbinary.game.GameInfo import GameInfo
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.system.SoftwareInformation import SoftwareInformation
; from org.allbinary.logic.system.security.licensing.AbeClientInformationInterface import AbeClientInformationInterface

