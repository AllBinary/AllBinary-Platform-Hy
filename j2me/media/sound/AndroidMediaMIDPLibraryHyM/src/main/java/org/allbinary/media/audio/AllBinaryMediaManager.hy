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
; package org.allbinary.media.audio
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_predicate])
(import threading)
;AndroidMediaMIDPLibrary
(defclass AllBinaryMediaManager []
  (setv #^ str THIS "AllBinaryMediaManagerAndroid")
  (setv #^ int mostUsedTotal 0)
  (setv _lock (threading.RLock))
  (defn __init__ [self]
    None)
  (defn [staticmethod] isMuted []
    (return False))
  (defn [staticmethod] setMuted [aMuted]
    None)
  (defn [staticmethod] update []
    (return True))
  (defn [staticmethod] init [soundsFactoryInterface]
    (import org.allbinary.media.audio.Sounds [Sounds])
    (import org.allbinary.TsUtil [TsUtil])
    (import org.allbinary.graphics.canvas.transition.progress.ProgressCanvasFactory [ProgressCanvasFactory])
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (setv logUtil (LogUtil.getInstance))
    (setv commonString (CommonStrings.getInstance))
    (logUtil.putF commonString.START AllBinaryMediaManager.THIS commonString.INIT)
    (AllBinaryMediaManager.shutdown soundsFactoryInterface)
    (. (ProgressCanvasFactory.getInstance) (addNormalPortion 50 "Media Manager"))
    (. (TsUtil.getInstance) (gc))
    (. (Sounds soundsFactoryInterface) (init))
    (logUtil.putF commonString.END AllBinaryMediaManager.THIS commonString.INIT)
    None)
  (defn [staticmethod] shutdown [soundsFactoryInterface]
    (import org.allbinary.media.audio.Sounds [Sounds])
    (import org.allbinary.media.audio.AndroidMediaPlayerWrapper [AndroidMediaPlayerWrapper])
    (import org.allbinary.media.audio.MediaPlayerUtil [MediaPlayerUtil])
    (import org.allbinary.media.audio.Sounds [Sounds])
    (import javax.microedition.media.Player [Player])
    (import org.allbinary.TsUtil [TsUtil])
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (setv logUtil (LogUtil.getInstance))
    (setv commonString (CommonStrings.getInstance))
    (logUtil.putF commonString.START AllBinaryMediaManager.THIS "shutdown")
    (when (java_predicate soundsFactoryInterface "isInitialized")
      (. (Sounds soundsFactoryInterface) (stopAll))
      (setv soundInterfaceArray (soundsFactoryInterface.getSoundInterfaceArray))
      (setv player None)
      (setv player2 None)
      (setv androidMediaPlayerWrapper None)
      (for [i (range 0 (len soundInterfaceArray))]
        (when (is-not (get soundInterfaceArray i) None)
          (setv player (. (get soundInterfaceArray i) (getPlayerP)))
          (when (is-not player None)
            (setv player2 (player.getPlayerP))
            (if (isinstance player2 AndroidMediaPlayerWrapper)
              (do
                (setv androidMediaPlayerWrapper player2)
                (. (MediaPlayerUtil.getInstance) (waitForMediaPlayer (androidMediaPlayerWrapper.getMediaPlayer))))
              (raise (Exception (+ "Unknown Property Player: " (. (__import__ "java.lang.JavaRuntimeStatic" :fromlist ["java_class_name"]) (java_class_name (type player))))))))))
      (. (Sounds soundsFactoryInterface) (closeAll))
      (. (TsUtil.getInstance) (gc))
      (soundsFactoryInterface.setInitialized False)
      (setv AllBinaryMediaManager.mostUsedTotal 0))
    (logUtil.putF commonString.START AllBinaryMediaManager.THIS "shutdown")
    None)
  (defn [staticmethod] createPlayer [resource]
    (import org.allbinary.media.audio.NoPlayer [NoPlayer])
    (import org.allbinary.media.audio.AndroidMediaPlayerWrapper [AndroidMediaPlayerWrapper])
    (import org.allbinary.media.audio.NoPlayer [NoPlayer])
    (import javax.microedition.media.Player [Player])
    (import org.allbinary.game.configuration.feature.Features [Features])
    (import org.allbinary.game.configuration.feature.GameFeatureFactory [GameFeatureFactory])
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.string.CommonLabels [CommonLabels])
    (+= AllBinaryMediaManager.mostUsedTotal 1)
    (setv logUtil (LogUtil.getInstance))
    (if (. (Features.getInstance) (isFeature (. (GameFeatureFactory.getInstance) SOUND)))
      (try
        (return (AndroidMediaPlayerWrapper resource))
        (except [e Exception]
          (logUtil.put (+ "Could not create AndroidMediaPlayerWrapper using NoPlayer at " (str (. (CommonLabels.getInstance) TOTAL_LABEL)) (str AllBinaryMediaManager.mostUsedTotal)) AllBinaryMediaManager.THIS "createPlayer" e)
          (return NoPlayer.NO_PLAYER)))
      (return NoPlayer.NO_PLAYER))
    None)
  (defn [staticmethod] createPlayerFromInputStream [stream type_]
    (import java.io.InputStream [InputStream])
    (import javax.microedition.media.MediaException [MediaException])
    (import javax.microedition.media.Player [Player])
    (raise (MediaException "No Input Stream Player")))
  (defn [staticmethod] playTone [frequency time volume]
    (with [AllBinaryMediaManager._lock]
      (return (AllBinaryMediaManager._playTone_unlocked frequency time volume)))
    None)
  (defn [staticmethod] _playTone_unlocked [frequency time volume]
    (import javax.microedition.media.MediaException [MediaException])
    (raise (MediaException "No Tone Player")))
  (defn [staticmethod] isInitialized []
    (return True)))

; from java.io.IOException import IOException
; from java.io.InputStream import InputStream
; from javax.microedition.media.MediaException import MediaException
; from javax.microedition.media.Player import Player
; from org.allbinary.TsUtil import TsUtil
; from org.allbinary.game.configuration.feature.Features import Features
; from org.allbinary.game.configuration.feature.GameFeatureFactory import GameFeatureFactory
; from org.allbinary.graphics.canvas.transition.progress.ProgressCanvasFactory import ProgressCanvasFactory
; from org.allbinary.logic.ABSystemWrapper import ABSystemWrapper
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.string.CommonLabels import CommonLabels
; from org.allbinary.string.CommonStrings import CommonStrings

