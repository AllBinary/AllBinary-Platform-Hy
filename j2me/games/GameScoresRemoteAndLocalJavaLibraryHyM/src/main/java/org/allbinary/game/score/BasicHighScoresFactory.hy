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
(import org.allbinary.game.score.HighScoresBase [HighScoresBase])
(defclass [java_inherited_overloads] BasicHighScoresFactory [HighScoresBase]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "logUtil" None))
    (. (vars self) (setdefault "abeClientInformation" None))
    (. (vars self) (setdefault "softwareInformation" None))
    (. (vars self) (setdefault "highScoresArray" None))
    (. (vars self) (setdefault "TOP" None))
    (. (vars self) (setdefault "SCORES" None))
    (. (vars self) (setdefault "PERSONAL_HIGH_SCORES" None))
    (. (vars self) (setdefault "WORLD_TOP_SCORES" None))
    (. (vars self) (setdefault "FETCH" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    (when (not-in "abeClientInformation" (vars self))
      (setv self.abeClientInformation None))
    (when (not-in "softwareInformation" (vars self))
      (setv self.softwareInformation None))
    (setv self.highScoresArray (* [None] 2))
    (setv self.TOP "Top")
    (setv self.SCORES "Scores")
    (setv self.PERSONAL_HIGH_SCORES "Personal Top Scores")
    (setv self.WORLD_TOP_SCORES "World Top Scores")
    (setv self.FETCH "fetchHighScores")
    None)
  (defn __init__ [self #^ AbeClientInformationInterface abeClientInformation #^ SoftwareInformation softwareInformation]
    (__class__._java_defaults self)
    (import org.allbinary.logic.system.SoftwareInformation [SoftwareInformation])
    (import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface [AbeClientInformationInterface])
    (. (super) (__init__))
    (__class__._init_fields self)
    (setv self.abeClientInformation abeClientInformation)
    (setv self.softwareInformation softwareInformation)
    None)
  (defn fetchHighScores [self #^ GameInfo gameInfo #^ HighScoresResultsListener highScoresResultsListener]
    (import org.allbinary.game.GameInfo [GameInfo])
    (self.logUtil.putF "Getting Remote/Local HighScores" self self.FETCH)
    (self.fetchHighScoresPreload gameInfo highScoresResultsListener True)
    None)
  (defn fetchHighScoresPreload [self #^ GameInfo gameInfo #^ HighScoresResultsListener highScoresResultsListener #^ bool preload]
    (import org.allbinary.game.score.RecordStoreHighScores [RecordStoreHighScores])
    (import org.allbinary.game.score.ScoreComparator [ScoreComparator])
    (import org.allbinary.game.score.LastFetchHighScoresFactory [LastFetchHighScoresFactory])
    (import org.allbinary.thread.ARunnable [ARunnable])
    (import org.allbinary.game.BasicHighScoresGameInfoFactory [BasicHighScoresGameInfoFactory])
    (import org.allbinary.game.GameInfo [GameInfo])
    (import org.allbinary.game.GameType [GameType])
    (import org.allbinary.game.GameTypeFactory [GameTypeFactory])
    (import org.allbinary.game.score.remote.RemoteHighScores [RemoteHighScores])
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.logic.java.bool.BooleanFactory [BooleanFactory])
    (import org.allbinary.thread.SecondaryThreadPool [SecondaryThreadPool])
    (setv _java_listener_owner self)
    (defclass _JavaListenerN66612 [ARunnable]
      (defn run [self]
        (import org.allbinary.game.score.RecordStoreHighScores [RecordStoreHighScores])
        (import org.allbinary.game.score.ScoreComparator [ScoreComparator])
        (import org.allbinary.game.score.LastFetchHighScoresFactory [LastFetchHighScoresFactory])
        (import org.allbinary.game.BasicHighScoresGameInfoFactory [BasicHighScoresGameInfoFactory])
        (import org.allbinary.game.GameInfo [GameInfo])
        (import org.allbinary.game.GameType [GameType])
        (import org.allbinary.game.GameTypeFactory [GameTypeFactory])
        (import org.allbinary.game.score.remote.RemoteHighScores [RemoteHighScores])
        (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
        (import org.allbinary.logic.java.bool.BooleanFactory [BooleanFactory])
        (setv logUtil (LogUtil.getInstance))
        (try
          (logUtil.putF _java_listener_owner.commonStrings.START self _java_listener_owner.FETCH)
          (_java_listener_owner.highScoresArray.__setitem__ 0 (RecordStoreHighScores.getInstance _java_listener_owner.abeClientInformation gameInfo _java_listener_owner.TOP _java_listener_owner.PERSONAL_HIGH_SCORES _java_listener_owner.SCORES (ScoreComparator True)))
          (setv gameType (gameInfo.getGameType))
          (setv gameTypeFactory (GameTypeFactory.getInstance))
          (setv gameInfo2 gameInfo)
          (cond
            (or (is gameType gameTypeFactory.SINGLE_PLAYER) (is gameType gameTypeFactory.BOT))
              (setv gameInfo2 (. (BasicHighScoresGameInfoFactory.getInstance) SINGLE_PLAYER_SERVER))
            (is gameType gameTypeFactory.MULTI_PLAYER)
              (setv gameInfo2 (. (BasicHighScoresGameInfoFactory.getInstance) MULTI_PLAYER_SERVER)))
          (_java_listener_owner.highScoresArray.__setitem__ 1 (RemoteHighScores.getInstancePreload _java_listener_owner.abeClientInformation _java_listener_owner.softwareInformation gameInfo2 _java_listener_owner.WORLD_TOP_SCORES _java_listener_owner.SCORES (. (BooleanFactory.getInstance) FALSE) preload))
          (logUtil.putF _java_listener_owner.commonStrings.END self _java_listener_owner.FETCH)
          (setv (. (LastFetchHighScoresFactory.getInstance) highScoresArray) _java_listener_owner.highScoresArray)
          (highScoresResultsListener.setHighScoresArray _java_listener_owner.highScoresArray)
          (except [e Exception]
            (logUtil.put (. (if (hasattr self "commonStrings") self _java_listener_owner) commonStrings EXCEPTION) self _java_listener_owner.FETCH e)))
        None))
    (. (SecondaryThreadPool.getInstance) (runTask (_JavaListenerN66612)))
    None)
  (defn createHighScoresHelper [self]
    (import org.allbinary.game.score.HighScoresHelper2 [HighScoresHelper2])
    (return (HighScoresHelper2)))
  (defn [staticmethod] loaded [#^ int index2]
    (when (>= index2 0)
      (return True))
    (return False)))

; from org.allbinary.thread.ARunnable import ARunnable
; from org.allbinary.game.BasicHighScoresGameInfoFactory import BasicHighScoresGameInfoFactory
; from org.allbinary.game.GameInfo import GameInfo
; from org.allbinary.game.GameType import GameType
; from org.allbinary.game.GameTypeFactory import GameTypeFactory
; from org.allbinary.game.score.remote.RemoteHighScores import RemoteHighScores
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.java.bool.BooleanFactory import BooleanFactory
; from org.allbinary.logic.system.SoftwareInformation import SoftwareInformation
; from org.allbinary.logic.system.security.licensing.AbeClientInformationInterface import AbeClientInformationInterface
; from org.allbinary.thread.SecondaryThreadPool import SecondaryThreadPool

