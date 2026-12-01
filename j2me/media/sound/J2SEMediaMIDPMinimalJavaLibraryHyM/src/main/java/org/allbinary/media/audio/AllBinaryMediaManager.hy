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
(import threading)
;J2SEMediaMIDPMinimalJavaLibrary
(defclass AllBinaryMediaManager []
  (setv #^ str THIS "AllBinaryMediaManagerPC")
  (setv #^ str CREATE_PLAYER "createPlayer")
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
    (import org.allbinary.graphics.canvas.transition.progress.ProgressCanvasFactory [ProgressCanvasFactory])
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (setv logUtil (LogUtil.getInstance))
    (setv commonString (CommonStrings.getInstance))
    (logUtil.putF commonString.START AllBinaryMediaManager.THIS commonString.INIT)
    (. (ProgressCanvasFactory.getInstance) (addNormalPortion 50 "Media Manager"))
    (. (Sounds soundsFactoryInterface) (init))
    None)
  (defn [staticmethod] shutdown [soundsFactoryInterface]
    (import org.allbinary.media.audio.Sounds [Sounds])
    (import org.allbinary.media.audio.Sounds [Sounds])
    (import org.allbinary.TsUtil [TsUtil])
    (. (Sounds soundsFactoryInterface) (stopAll))
    (. (Sounds soundsFactoryInterface) (closeAll))
    (. (TsUtil.getInstance) (gc))
    None)
  (defn [staticmethod] createPlayer [resource]
    (import org.allbinary.media.audio.NoPlayer [NoPlayer])
    (import org.allbinary.media.audio.PCClipWavPlayer [PCClipWavPlayer])
    (import org.allbinary.media.audio.NoPlayer [NoPlayer])
    (import java.io.BufferedInputStream [BufferedInputStream])
    (import java.io.ByteArrayInputStream [ByteArrayInputStream])
    (import java.io.InputStream [InputStream])
    (import javax.microedition.media.Manager [Manager])
    (import javax.microedition.media.Player [Player])
    (import org.allbinary.audio.AudioContentTypeDataFactory [AudioContentTypeDataFactory])
    (import org.allbinary.data.resource.ResourceUtil [ResourceUtil])
    (import org.allbinary.game.configuration.feature.Features [Features])
    (import org.allbinary.game.configuration.feature.GameFeatureFactory [GameFeatureFactory])
    (import org.allbinary.logic.NullUtil [NullUtil])
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (cond
      (resource.startswith Manager.TONE_DEVICE_LOCATOR)
        (return (AllBinaryMediaManager.createPlayerFromInputStream (ByteArrayInputStream (. (NullUtil.getInstance) NULL_BYTE_ARRAY)) (. (AudioContentTypeDataFactory.getInstance) MIME_AUDIO_TONE (getName))))
      (. (Features.getInstance) (isFeature (. (GameFeatureFactory.getInstance) SOUND)))
        (try
          (setv inputStream (. (ResourceUtil.getInstance) (getResourceAsStream resource)))
          (setv bufferedInputStream (BufferedInputStream inputStream))
          (return (PCClipWavPlayer bufferedInputStream))
          (except [e Exception]
            (setv logUtil (LogUtil.getInstance))
            (setv commonString (CommonStrings.getInstance))
            (logUtil.put commonString.EXCEPTION AllBinaryMediaManager.THIS AllBinaryMediaManager.CREATE_PLAYER e)
            (return NoPlayer.NO_PLAYER)))
      True
        (return NoPlayer.NO_PLAYER))
    None)
  (defn [staticmethod] createPlayerFromInputStream [stream type_]
    (import java.io.InputStream [InputStream])
    (import javax.microedition.media.MediaException [MediaException])
    (import javax.microedition.media.Player [Player])
    (raise (MediaException "No Impl")))
  (defn [staticmethod] playTone [frequency time volume]
    (with [AllBinaryMediaManager._lock]
      (return (AllBinaryMediaManager._playTone_unlocked frequency time volume)))
    None)
  (defn [staticmethod] _playTone_unlocked [frequency time volume]
    (import javax.microedition.media.MediaException [MediaException])
    (raise (MediaException "No Impl")))
  (defn [staticmethod] isInitialized []
    (return True)))

; from java.io.BufferedInputStream import BufferedInputStream
; from java.io.ByteArrayInputStream import ByteArrayInputStream
; from java.io.IOException import IOException
; from java.io.InputStream import InputStream
; from javax.microedition.media.Manager import Manager
; from javax.microedition.media.MediaException import MediaException
; from javax.microedition.media.Player import Player
; from org.allbinary.TsUtil import TsUtil
; from org.allbinary.audio.AudioContentTypeDataFactory import AudioContentTypeDataFactory
; from org.allbinary.data.resource.ResourceUtil import ResourceUtil
; from org.allbinary.game.configuration.feature.Features import Features
; from org.allbinary.game.configuration.feature.GameFeatureFactory import GameFeatureFactory
; from org.allbinary.graphics.canvas.transition.progress.ProgressCanvasFactory import ProgressCanvasFactory
; from org.allbinary.logic.NullUtil import NullUtil
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.string.CommonStrings import CommonStrings

