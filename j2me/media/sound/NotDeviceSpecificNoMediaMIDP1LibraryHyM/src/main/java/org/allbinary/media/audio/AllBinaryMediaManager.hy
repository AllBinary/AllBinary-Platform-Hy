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
;NotDeviceSpecificNoMediaMIDP1Library
(defclass AllBinaryMediaManager []
  (setv #^ str THIS "AllBinaryMediaManagerNoMediaMIDP1")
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
  (defn [staticmethod] createPlayerFromInputStream [stream type_]
    (import org.allbinary.media.audio.NoPlayer [NoPlayer])
    (import java.io.InputStream [InputStream])
    (import javax.microedition.media.Player [Player])
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (setv logUtil (LogUtil.getInstance))
    (setv commonString (CommonStrings.getInstance))
    (logUtil.putF commonString.START AllBinaryMediaManager.THIS "creatPlayer(InputStream)")
    (return NoPlayer.NO_PLAYER))
  (defn [staticmethod] createPlayer [locator]
    (import org.allbinary.media.audio.NoPlayer [NoPlayer])
    (import javax.microedition.media.Player [Player])
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (setv logUtil (LogUtil.getInstance))
    (setv commonString (CommonStrings.getInstance))
    (logUtil.putF commonString.START AllBinaryMediaManager.THIS "creatPlayer(locator)")
    (return NoPlayer.NO_PLAYER))
  (defn [staticmethod] playTone [frequency time volume]
    (with [AllBinaryMediaManager._lock]
      (return (AllBinaryMediaManager._playTone_unlocked frequency time volume)))
    None)
  (defn [staticmethod] _playTone_unlocked [frequency time volume]
    None)
  (defn [staticmethod] getSupportedContentTypes [protocol]
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (return (. (StringUtil.getInstance) (getArrayInstance))))
  (defn [staticmethod] getSupportedProtocols [content_type]
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (return (. (StringUtil.getInstance) (getArrayInstance)))))

; from java.io.InputStream import InputStream
; from javax.microedition.media.Player import Player
; from org.allbinary.TsUtil import TsUtil
; from org.allbinary.graphics.canvas.transition.progress.ProgressCanvasFactory import ProgressCanvasFactory
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.string.StringUtil import StringUtil
; from org.allbinary.string.CommonStrings import CommonStrings

