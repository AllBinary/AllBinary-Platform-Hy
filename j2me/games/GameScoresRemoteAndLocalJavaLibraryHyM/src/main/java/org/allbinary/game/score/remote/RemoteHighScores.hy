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
; package org.allbinary.game.score.remote
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import threading)
(import java.lang.JavaRuntimeStatic [lazy_static])
(import org.allbinary.game.score.HighScores [HighScores])
(defclass [java_inherited_overloads] RemoteHighScores [HighScores]
  (setv #^ (get ABHashtable #(object object)) hashTable None)
  (setv _lock (threading.RLock))
  (defn _java_defaults [self]
    (. (vars self) (setdefault "logUtil" None))
    (. (vars self) (setdefault "enumerationUtil" None))
    (. (vars self) (setdefault "abeClientInformation" None))
    (. (vars self) (setdefault "softwareInformation" None))
    (. (vars self) (setdefault "ascending" None))
    (. (vars self) (setdefault "ASCENDING" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.util.EnumerationUtil [EnumerationUtil])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.enumerationUtil (EnumerationUtil.getInstance))
    (when (not-in "abeClientInformation" (vars self))
      (setv self.abeClientInformation None))
    (when (not-in "softwareInformation" (vars self))
      (setv self.softwareInformation None))
    (when (not-in "ascending" (vars self))
      (setv self.ascending None))
    (setv self.ASCENDING "ASCENDING")
    None)
  (defn __init__ [self abeClientInformation softwareInformation gameInfo heading columnTwoHeading ascending preload]
    (__class__._java_defaults self)
    (import org.allbinary.game.score.remote.RemoteHighScoresProcessorFactory [RemoteHighScoresProcessorFactory])
    (import org.allbinary.game.GameInfo [GameInfo])
    (import org.allbinary.logic.system.SoftwareInformation [SoftwareInformation])
    (import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface [AbeClientInformationInterface])
    (. (super) (__init__ (str gameInfo) heading columnTwoHeading))
    (__class__._init_fields self)
    (setv self.abeClientInformation abeClientInformation)
    (setv self.softwareInformation softwareInformation)
    (self.setAscending ascending)
    (when preload
      (. (RemoteHighScoresProcessorFactory.getInstance) (process self self.abeClientInformation gameInfo)))
    None)
  (defn [staticmethod] getInstance [abeClientInformation softwareInformation gameInfo heading columnTwoHeading isAscending]
    (with [RemoteHighScores._lock]
      (return (RemoteHighScores._getInstance_unlocked abeClientInformation softwareInformation gameInfo heading columnTwoHeading isAscending)))
    None)
  (defn [staticmethod] _getInstance_unlocked [abeClientInformation softwareInformation gameInfo heading columnTwoHeading isAscending]
    (import org.allbinary.game.GameInfo [GameInfo])
    (import org.allbinary.logic.system.SoftwareInformation [SoftwareInformation])
    (import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface [AbeClientInformationInterface])
    (return (RemoteHighScores.getInstancePreload abeClientInformation softwareInformation gameInfo heading columnTwoHeading isAscending True)))
  (defn [staticmethod] getInstancePreload [abeClientInformation softwareInformation gameInfo heading columnTwoHeading isAscending preload]
    (with [RemoteHighScores._lock]
      (return (RemoteHighScores._getInstancePreload_unlocked abeClientInformation softwareInformation gameInfo heading columnTwoHeading isAscending preload)))
    None)
  (defn [staticmethod] _getInstancePreload_unlocked [abeClientInformation softwareInformation gameInfo heading columnTwoHeading isAscending preload]
    (import org.allbinary.game.GameInfo [GameInfo])
    (import org.allbinary.game.score.RemoteErrorHighScoresSingletonFactory [RemoteErrorHighScoresSingletonFactory])
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.logic.system.SoftwareInformation [SoftwareInformation])
    (import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface [AbeClientInformationInterface])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (setv logUtil (LogUtil.getInstance))
    (try
      (setv highScores (RemoteHighScores.hashTable.get gameInfo))
      (when (is highScores None)
        (setv highScores (RemoteHighScores abeClientInformation softwareInformation gameInfo heading columnTwoHeading isAscending preload))
        (RemoteHighScores.hashTable.put gameInfo highScores))
      (return highScores)
      (except [e Exception]
        (setv commonStrings (CommonStrings.getInstance))
        (logUtil.put commonStrings.EXCEPTION (RemoteErrorHighScoresSingletonFactory.getInstance) commonStrings.GET_INSTANCE e)
        (return (RemoteErrorHighScoresSingletonFactory.getInstance))))
    None)
  (defn addHighScore [self newHighScore]
    (import org.allbinary.game.score.remote.RemoteHighScoresSubmissionProcessorFactory [RemoteHighScoresSubmissionProcessorFactory])
    (import org.allbinary.game.score.HighScore [HighScore])
    (. (RemoteHighScoresSubmissionProcessorFactory.getInstance) (process self self.abeClientInformation newHighScore))
    None)
  (defn update [self hashtable]
    (import org.allbinary.game.score.remote.RemoteHighScoresData [RemoteHighScoresData])
    (import java.util.Enumeration [Enumeration])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.game.score.HighScore [HighScore])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.string.CommonLabels [CommonLabels])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (import org.allbinary.util.ABHashtable [ABHashtable])
    (. (self.getList) (clear))
    (setv vector (hashtable.get (. (RemoteHighScoresData.getInstance) HIGH_SCORES)))
    (if (is-not vector None)
      (do
        (setv size (vector.size))
        (for [index (range 0 size)]
          (setv highScoreVector (vector.get index))
          (setv displayName (highScoreVector.get 0))
          (setv score (highScoreVector.get 1))
          (setv longScore (int score))
          (setv highScore (HighScore (- 1) displayName None longScore))
          (. (self.getList) (add highScore))))
      (do
        (setv NEXT_ELEMENT (str (. (StringMaker) (append (. (CommonLabels.getInstance) NEXT)) (append "Element: "))))
        (setv commonStrings (CommonStrings.getInstance))
        (setv enumeration (hashtable.elements))
        (setv nextElement None)
        (while (self.enumerationUtil.hasMoreElements enumeration)
          (setv nextElement (self.enumerationUtil.nextElement enumeration))
          (self.logUtil.putF (+ NEXT_ELEMENT (str nextElement)) self commonStrings.PROCESS))))
    None)
  (defn setAscending [self ascending]
    (setv self.ascending ascending)
    None)
  (defn getAscending [self]
    (return self.ascending))
  (defn getSoftwareInformation [self]
    (import org.allbinary.logic.system.SoftwareInformation [SoftwareInformation])
    (return self.softwareInformation)))

; from java.util.Enumeration import Enumeration
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.game.GameInfo import GameInfo
; from org.allbinary.game.score.HighScore import HighScore
; from org.allbinary.game.score.RemoteErrorHighScoresSingletonFactory import RemoteErrorHighScoresSingletonFactory
; from org.allbinary.logic.StdUtil import StdUtil
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.logic.system.SoftwareInformation import SoftwareInformation
; from org.allbinary.logic.system.security.licensing.AbeClientInformationInterface import AbeClientInformationInterface
; from org.allbinary.string.CommonLabels import CommonLabels
; from org.allbinary.string.CommonStrings import CommonStrings
; from org.allbinary.util.ABHashtable import ABHashtable
; from org.allbinary.util.EnumerationUtil import EnumerationUtil
(defn _RemoteHighScores_hashTable []
  (import org.allbinary.logic.StdUtil [StdUtil])
  (import org.allbinary.util.ABHashtable [ABHashtable])
  (return (. (StdUtil.getInstance) (createHashtable))))

(lazy_static RemoteHighScores "hashTable" _RemoteHighScores_hashTable)

