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
(import java.lang.JavaRuntimeStatic [java_predicate])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import threading)
(import org.allbinary.game.score.remote.RemoteHighScoresSubmissionProcessorInterface [RemoteHighScoresSubmissionProcessorInterface])
(defclass RemoteHighScoresSubmissionProcessor [RemoteHighScoresSubmissionProcessorInterface]
  (setv _lock (threading.RLock))
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.logic.system.security.crypt.jcehelper.NoCrypt [NoCrypt])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (import org.allbinary.thread.SynchObject [SynchObject])
    (setv self.lockObject (SynchObject))
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.commonStrings (CommonStrings.getInstance))
    (setv self.noCrypt (NoCrypt))
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn process [self #^ RemoteHighScores remoteHighScores #^ AbeClientInformationInterface abeClientInformation #^ HighScore highScore]
    (import org.allbinary.game.score.remote.RemoteHighScoresData [RemoteHighScoresData])
    (import org.allbinary.game.score.remote.RemoteHighScoresData [RemoteHighScoresData])
    (import org.allbinary.game.score.remote.RemoteHighScoresData [RemoteHighScoresData])
    (import org.allbinary.game.score.remote.RemoteHighScoresData [RemoteHighScoresData])
    (import org.allbinary.game.score.remote.XmlRpcRemoteHighScoresClient [XmlRpcRemoteHighScoresClient])
    (import org.allbinary.game.GameInfoData [GameInfoData])
    (import org.allbinary.game.configuration.GameConfigurationCentral [GameConfigurationCentral])
    (import org.allbinary.game.score.HighScore [HighScore])
    (import org.allbinary.graphics.displayable.DisplayInfoSingleton [DisplayInfoSingleton])
    (import org.allbinary.logic.communication.xmlrpc.XmlRpcAbeClient [XmlRpcAbeClient])
    (import org.allbinary.logic.java.bool.BooleanFactory [BooleanFactory])
    (import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface [AbeClientInformationInterface])
    (import org.allbinary.util.ABHashtable [ABHashtable])
    (import org.allbinary.util.HashtableUtil [HashtableUtil])
    (with [(java_monitor self.lockObject)]
      (try
        (self.logUtil.putF "Begin Remote HighScores Submission" self self.commonStrings.PROCESS)
        (setv gameInfoData (GameInfoData.getInstance))
        (setv hashtable (abeClientInformation.toHashtable))
        (. (HashtableUtil.getInstance) (putAll (. (highScore.getGameInfo) (toHashtable)) hashtable))
        (hashtable.put (. (RemoteHighScoresData.getInstance) CUSTOMER_USER_NAME) "None")
        (hashtable.put (. (RemoteHighScoresData.getInstance) DISPLAY_NAME) (highScore.getName))
        (hashtable.put gameInfoData.SOFTWARE_INFORMATION (str (remoteHighScores.getSoftwareInformation)))
        (hashtable.put remoteHighScores.ASCENDING (str (remoteHighScores.getAscending)))
        (setv displayInfoSingleton (DisplayInfoSingleton.getInstance))
        (hashtable.put displayInfoSingleton.ORIENTATION (. (BooleanFactory.getInstance) (toStringb (java_predicate displayInfoSingleton "isPortrait"))))
        (hashtable.put (. (RemoteHighScoresData.getInstance) GAME_CONFIGURATION) (str (GameConfigurationCentral.getInstance)))
        (hashtable.put (. (RemoteHighScoresData.getInstance) SCORE) (str (highScore.getScore)))
        (when XmlRpcAbeClient.isOnline
          (setv resultHashtable (. (XmlRpcRemoteHighScoresClient abeClientInformation "highscoresubmissionservicessl.php" "HighScoreSubmissionService.process") (get hashtable self.noCrypt)))
          (remoteHighScores.update resultHashtable))
        (except [e Exception]
          (self.logUtil.put self.commonStrings.EXCEPTION self self.commonStrings.PROCESS e))))
    None))

; from org.allbinary.game.GameInfoData import GameInfoData
; from org.allbinary.game.configuration.GameConfigurationCentral import GameConfigurationCentral
; from org.allbinary.game.score.HighScore import HighScore
; from org.allbinary.graphics.displayable.DisplayInfoSingleton import DisplayInfoSingleton
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.communication.xmlrpc.XmlRpcAbeClient import XmlRpcAbeClient
; from org.allbinary.logic.java.bool.BooleanFactory import BooleanFactory
; from org.allbinary.logic.system.security.crypt.jcehelper.NoCrypt import NoCrypt
; from org.allbinary.logic.system.security.licensing.AbeClientInformationInterface import AbeClientInformationInterface
; from org.allbinary.string.CommonStrings import CommonStrings
; from org.allbinary.thread.SynchObject import SynchObject
; from org.allbinary.util.ABHashtable import ABHashtable
; from org.allbinary.util.HashtableUtil import HashtableUtil

