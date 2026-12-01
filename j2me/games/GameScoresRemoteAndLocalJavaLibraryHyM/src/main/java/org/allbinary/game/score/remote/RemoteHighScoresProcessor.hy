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
(import java.lang.JavaRuntimeStatic [java_predicate])
(import threading)
(import org.allbinary.game.score.remote.RemoteHighScoresProcessorInterface [RemoteHighScoresProcessorInterface])
(defclass RemoteHighScoresProcessor [RemoteHighScoresProcessorInterface]
  (setv _lock (threading.RLock))
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.logic.system.security.crypt.jcehelper.NoCrypt [NoCrypt])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.commonStrings (CommonStrings.getInstance))
    (setv self.noCrypt (NoCrypt))
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn process [self remoteHighScores abeClientInformation gameInfo]
    (with [self._lock]
      (return ((. (get __class__.__dict__ "_process_unlocked") (__get__ self __class__)) remoteHighScores abeClientInformation gameInfo)))
    None)
  (defn _process_unlocked [self remoteHighScores abeClientInformation gameInfo]
    (import org.allbinary.game.score.remote.RemoteHighScoresData [RemoteHighScoresData])
    (import org.allbinary.game.score.remote.XmlRpcRemoteHighScoresClient [XmlRpcRemoteHighScoresClient])
    (import org.allbinary.game.GameInfo [GameInfo])
    (import org.allbinary.game.GameInfoData [GameInfoData])
    (import org.allbinary.game.configuration.GameConfigurationCentral [GameConfigurationCentral])
    (import org.allbinary.graphics.displayable.DisplayInfoSingleton [DisplayInfoSingleton])
    (import org.allbinary.logic.communication.xmlrpc.XmlRpcAbeClient [XmlRpcAbeClient])
    (import org.allbinary.logic.java.bool.BooleanFactory [BooleanFactory])
    (import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface [AbeClientInformationInterface])
    (import org.allbinary.util.ABHashtable [ABHashtable])
    (import org.allbinary.util.HashtableUtil [HashtableUtil])
    (self.logUtil.putF "Begin Remote HighScores Retrieval" self self.commonStrings.PROCESS)
    (setv gameInfoData (GameInfoData.getInstance))
    (setv hashtable (abeClientInformation.toHashtable))
    (. (HashtableUtil.getInstance) (putAll (gameInfo.toHashtable) hashtable))
    (hashtable.put gameInfoData.SOFTWARE_INFORMATION (str (remoteHighScores.getSoftwareInformation)))
    (hashtable.put remoteHighScores.ASCENDING (str (remoteHighScores.getAscending)))
    (setv displayInfoSingleton (DisplayInfoSingleton.getInstance))
    (hashtable.put displayInfoSingleton.ORIENTATION (. (BooleanFactory.getInstance) (toStringb (java_predicate displayInfoSingleton "isPortrait"))))
    (hashtable.put (. (RemoteHighScoresData.getInstance) GAME_CONFIGURATION) (str (GameConfigurationCentral.getInstance)))
    (when XmlRpcAbeClient.isOnline
      (setv resultHashtable (. (XmlRpcRemoteHighScoresClient abeClientInformation "highscoresservicessl.php" "HighScoresService.process") (get hashtable self.noCrypt)))
      (remoteHighScores.update resultHashtable))
    None))

; from org.allbinary.game.GameInfo import GameInfo
; from org.allbinary.game.GameInfoData import GameInfoData
; from org.allbinary.game.configuration.GameConfigurationCentral import GameConfigurationCentral
; from org.allbinary.graphics.displayable.DisplayInfoSingleton import DisplayInfoSingleton
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.communication.xmlrpc.XmlRpcAbeClient import XmlRpcAbeClient
; from org.allbinary.logic.java.bool.BooleanFactory import BooleanFactory
; from org.allbinary.logic.system.security.crypt.jcehelper.NoCrypt import NoCrypt
; from org.allbinary.logic.system.security.licensing.AbeClientInformationInterface import AbeClientInformationInterface
; from org.allbinary.string.CommonStrings import CommonStrings
; from org.allbinary.util.ABHashtable import ABHashtable
; from org.allbinary.util.HashtableUtil import HashtableUtil

