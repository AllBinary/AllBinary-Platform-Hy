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
(import java.lang.JavaMonitor [java_monitor java_wait])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import threading)
(import java.lang.JavaRuntimeStatic [lazy_static])
;NotDeviceSpecificNoMediaMIDP1Library
(defclass AllBinaryMediaManager []
  (setv #^ SynchObject CLASS_LOCK_OBJECT None)
  (setv #^ str THIS "AllBinaryMediaManagerNoMediaMIDP1")
  (setv _lock (threading.RLock))
  (defn __init__ [self]
    None)
  (defn [staticmethod] isMuted []
    (return False))
  (defn [staticmethod] setMuted [#^ bool aMuted]
    None)
  (defn [staticmethod] update []
    (return True))
  (defn [staticmethod] init [#^ SoundsFactoryInterface soundsFactoryInterface]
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
  (defn [staticmethod] shutdown [#^ SoundsFactoryInterface soundsFactoryInterface]
    (import org.allbinary.media.audio.Sounds [Sounds])
    (import org.allbinary.media.audio.Sounds [Sounds])
    (import org.allbinary.TsUtil [TsUtil])
    (. (Sounds soundsFactoryInterface) (stopAll))
    (. (Sounds soundsFactoryInterface) (closeAll))
    (. (TsUtil.getInstance) (gc))
    None)
  (defn [staticmethod] createPlayerFromInputStream [#^ InputStream stream #^ str type_]
    (import org.allbinary.media.audio.NoPlayer [NoPlayer])
    (import java.io.InputStream [InputStream])
    (import javax.microedition.media.Player [Player])
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (setv logUtil (LogUtil.getInstance))
    (setv commonString (CommonStrings.getInstance))
    (logUtil.putF commonString.START AllBinaryMediaManager.THIS "creatPlayer(InputStream)")
    (return NoPlayer.NO_PLAYER))
  (defn [staticmethod] createPlayer [#^ str locator]
    (import org.allbinary.media.audio.NoPlayer [NoPlayer])
    (import javax.microedition.media.Player [Player])
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (setv logUtil (LogUtil.getInstance))
    (setv commonString (CommonStrings.getInstance))
    (logUtil.putF commonString.START AllBinaryMediaManager.THIS "creatPlayer(locator)")
    (return NoPlayer.NO_PLAYER))
  (defn [staticmethod] playTone [#^ int frequency #^ int time #^ int volume]
    (with [(java_monitor AllBinaryMediaManager.CLASS_LOCK_OBJECT)]
      None)
    None)
  (defn [staticmethod] getSupportedContentTypes [#^ str protocol]
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (return (. (StringUtil.getInstance) (getArrayInstance))))
  (defn [staticmethod] getSupportedProtocols [#^ str content_type]
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (return (. (StringUtil.getInstance) (getArrayInstance)))))

; from java.io.InputStream import InputStream
; from javax.microedition.media.Player import Player
; from org.allbinary.TsUtil import TsUtil
; from org.allbinary.graphics.canvas.transition.progress.ProgressCanvasFactory import ProgressCanvasFactory
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.string.StringUtil import StringUtil
; from org.allbinary.string.CommonStrings import CommonStrings
; from org.allbinary.thread.SynchObject import SynchObject
(defn _AllBinaryMediaManager_CLASS_LOCK_OBJECT []
  (import org.allbinary.thread.SynchObject [SynchObject])
  (return (SynchObject)))

(lazy_static AllBinaryMediaManager "CLASS_LOCK_OBJECT" _AllBinaryMediaManager_CLASS_LOCK_OBJECT)

