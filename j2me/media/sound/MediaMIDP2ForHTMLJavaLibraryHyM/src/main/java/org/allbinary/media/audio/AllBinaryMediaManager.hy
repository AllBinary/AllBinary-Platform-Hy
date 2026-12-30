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
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import threading)
(import java.lang.JavaRuntimeStatic [lazy_static])
;MediaMIDP2ForHTMLJavaLibrary
(defclass AllBinaryMediaManager []
  (setv #^ SynchObject CLASS_LOCK_OBJECT None)
  (setv #^ str THIS "AllBinaryMediaManagerHTML5")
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
  (defn [staticmethod] createPlayer [#^ str resource]
    (import org.allbinary.media.audio.NoPlayer [NoPlayer])
    (import javax.microedition.media.Manager [Manager])
    (import javax.microedition.media.Player [Player])
    (import org.allbinary.TsUtil [TsUtil])
    (import org.allbinary.game.configuration.feature.Features [Features])
    (import org.allbinary.game.configuration.feature.GameFeatureFactory [GameFeatureFactory])
    (if (. (Features.getInstance) (isFeature (. (GameFeatureFactory.getInstance) SOUND)))
      (if (= (- (> resource Manager.TONE_DEVICE_LOCATOR) (< resource Manager.TONE_DEVICE_LOCATOR)) 0)
        (return (Manager.createPlayer resource))
        (return (Manager.createPlayer (java_substring resource 0 (if (and (<= (setx _jw (- (len resource) 4)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000))))))
      (return NoPlayer.NO_PLAYER))
    None)
  (defn [staticmethod] playTone [#^ int frequency #^ int time #^ int volume]
    (import javax.microedition.media.Manager [Manager])
    (import javax.microedition.media.MediaException [MediaException])
    (import org.allbinary.game.configuration.feature.Features [Features])
    (import org.allbinary.game.configuration.feature.GameFeatureFactory [GameFeatureFactory])
    (with [(java_monitor AllBinaryMediaManager.CLASS_LOCK_OBJECT)]
      (when (. (Features.getInstance) (isFeature (. (GameFeatureFactory.getInstance) SOUND)))
        (Manager.playTone frequency time volume)))
    None))

; from javax.microedition.media.Manager import Manager
; from javax.microedition.media.MediaException import MediaException
; from javax.microedition.media.Player import Player
; from org.allbinary.TsUtil import TsUtil
; from org.allbinary.game.configuration.feature.Features import Features
; from org.allbinary.game.configuration.feature.GameFeatureFactory import GameFeatureFactory
; from org.allbinary.graphics.canvas.transition.progress.ProgressCanvasFactory import ProgressCanvasFactory
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.string.CommonStrings import CommonStrings
; from org.allbinary.thread.SynchObject import SynchObject
(defn _AllBinaryMediaManager_CLASS_LOCK_OBJECT []
  (import org.allbinary.thread.SynchObject [SynchObject])
  (return (SynchObject)))

(lazy_static AllBinaryMediaManager "CLASS_LOCK_OBJECT" _AllBinaryMediaManager_CLASS_LOCK_OBJECT)

