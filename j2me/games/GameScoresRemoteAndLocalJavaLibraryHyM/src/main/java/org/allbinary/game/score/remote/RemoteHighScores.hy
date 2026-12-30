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
(import java.lang.JavaMonitor [java_monitor java_wait])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import java.lang.JavaRuntimeStatic [java_index_of java_trim java_new_string java_string_call java_parse_int])
(import threading)
(import java.lang.JavaRuntimeStatic [lazy_static])
(import org.allbinary.game.score.HighScores [HighScores])
(defclass [java_inherited_overloads] RemoteHighScores [HighScores]
  (setv #^ SynchObject CLASS_LOCK_OBJECT None)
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
  (defn __init__ [self #^ AbeClientInformationInterface abeClientInformation #^ SoftwareInformation softwareInformation #^ GameInfo gameInfo #^ str heading #^ str columnTwoHeading #^ bool ascending #^ bool preload]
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
  (defn [staticmethod] getInstance [#^ AbeClientInformationInterface abeClientInformation #^ SoftwareInformation softwareInformation #^ GameInfo gameInfo #^ str heading #^ str columnTwoHeading #^ bool isAscending]
    (import org.allbinary.game.GameInfo [GameInfo])
    (import org.allbinary.logic.system.SoftwareInformation [SoftwareInformation])
    (import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface [AbeClientInformationInterface])
    (with [(java_monitor RemoteHighScores.CLASS_LOCK_OBJECT)]
      (return (RemoteHighScores.getInstancePreload abeClientInformation softwareInformation gameInfo heading columnTwoHeading isAscending True)))
    None)
  (defn [staticmethod] getInstancePreload [#^ AbeClientInformationInterface abeClientInformation #^ SoftwareInformation softwareInformation #^ GameInfo gameInfo #^ str heading #^ str columnTwoHeading #^ bool isAscending #^ bool preload]
    (import org.allbinary.game.GameInfo [GameInfo])
    (import org.allbinary.game.score.RemoteErrorHighScoresSingletonFactory [RemoteErrorHighScoresSingletonFactory])
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.logic.system.SoftwareInformation [SoftwareInformation])
    (import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface [AbeClientInformationInterface])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (with [(java_monitor RemoteHighScores.CLASS_LOCK_OBJECT)]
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
          (return (RemoteErrorHighScoresSingletonFactory.getInstance)))))
    None)
  (defn addHighScore [self #^ HighScore newHighScore]
    (import org.allbinary.game.score.remote.RemoteHighScoresSubmissionProcessorFactory [RemoteHighScoresSubmissionProcessorFactory])
    (import org.allbinary.game.score.HighScore [HighScore])
    (. (RemoteHighScoresSubmissionProcessorFactory.getInstance) (process self self.abeClientInformation newHighScore))
    None)
  (defn update [self #^ (get ABHashtable #(object object)) hashtable]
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
          (setv longScore (java_parse_int score 10 64))
          (setv highScore (HighScore (- 1) displayName None longScore))
          (. (self.getList) (add highScore))))
      (do
        (setv NEXT_ELEMENT (str (. (StringMaker) (append (. (CommonLabels.getInstance) NEXT)) (append "Element: "))))
        (setv commonStrings (CommonStrings.getInstance))
        (setv enumeration (hashtable.elements))
        (setv nextElement None)
        (while (self.enumerationUtil.hasMoreElements enumeration)
          (setv nextElement (self.enumerationUtil.nextElement enumeration))
          (self.logUtil.putF (+ (if (is-not NEXT_ELEMENT None) NEXT_ELEMENT "null") (java_str nextElement)) self commonStrings.PROCESS))))
    None)
  (defn setAscending [self #^ bool ascending]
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
; from org.allbinary.thread.SynchObject import SynchObject
; from org.allbinary.util.ABHashtable import ABHashtable
; from org.allbinary.util.EnumerationUtil import EnumerationUtil
(defn _RemoteHighScores_CLASS_LOCK_OBJECT []
  (import org.allbinary.thread.SynchObject [SynchObject])
  (return (SynchObject)))

(lazy_static RemoteHighScores "CLASS_LOCK_OBJECT" _RemoteHighScores_CLASS_LOCK_OBJECT)
(defn _RemoteHighScores_hashTable []
  (import org.allbinary.logic.StdUtil [StdUtil])
  (import org.allbinary.util.ABHashtable [ABHashtable])
  (return (. (StdUtil.getInstance) (createHashtable))))

(lazy_static RemoteHighScores "hashTable" _RemoteHighScores_hashTable)

