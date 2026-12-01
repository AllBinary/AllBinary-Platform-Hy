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
(import java.lang.JavaRuntimeStatic [java_bases])
(import javax.microedition.media.Controllable [Controllable])
(import javax.microedition.media.Player [Player])
;BasicPlayerMIDP2
(defclass PlayerComposite [#* (java_bases Controllable Player)]
  (setv _lock (threading.RLock))
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (import org.allbinary.time.GameTickTimeDelayHelperFactory [GameTickTimeDelayHelperFactory])
    (import org.allbinary.time.TimeDelayHelper [TimeDelayHelper])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.commonStrings (CommonStrings.getInstance))
    (when (not-in "player" (vars self))
      (setv self.player None))
    (setv self.timeElapsedHelper (TimeDelayHelper 0))
    (setv self.gameTickTimeDelayHelper (GameTickTimeDelayHelperFactory.getInstance))
    None)
  (defn __init__ [self player repeatTime]
    (__class__._init_fields self)
    (setv self.player player)
    (setv self.timeElapsedHelper.delay repeatTime)
    None)
  (defn addPlayerListener [self playerListener]
    (with [self._lock]
      (return ((. (get __class__.__dict__ "_addPlayerListener_unlocked") (__get__ self __class__)) playerListener)))
    None)
  (defn _addPlayerListener_unlocked [self playerListener]
    (import javax.microedition.media.PlayerListener [PlayerListener])
    (self.player.addPlayerListener playerListener)
    None)
  (defn removePlayerListener [self playerListener]
    (import javax.microedition.media.PlayerListener [PlayerListener])
    (self.player.removePlayerListener playerListener)
    None)
  (defn close [self]
    (self.player.close)
    None)
  (defn deallocate [self]
    (self.player.deallocate)
    None)
  (defn getContentType [self]
    (return (self.player.getContentType)))
  (defn getDuration [self]
    (return (self.player.getDuration)))
  (defn getMediaTime [self]
    (return (self.player.getMediaTime)))
  (defn getTimeBase [self]
    (import javax.microedition.media.TimeBase [TimeBase])
    (return (self.player.getTimeBase)))
  (defn setTimeBase [self timeBase]
    (with [self._lock]
      (return ((. (get __class__.__dict__ "_setTimeBase_unlocked") (__get__ self __class__)) timeBase)))
    None)
  (defn _setTimeBase_unlocked [self timeBase]
    (import javax.microedition.media.MediaException [MediaException])
    (import javax.microedition.media.TimeBase [TimeBase])
    (self.player.setTimeBase timeBase)
    None)
  (defn prefetch [self]
    (try
      (self.player.prefetch)
      (except [e Exception]
        (self.logUtil.put self.commonStrings.EXCEPTION self "prefetch" e)))
    None)
  (defn realize [self]
    (try
      (self.player.realize)
      (except [e Exception]
        (self.logUtil.put self.commonStrings.EXCEPTION self "realize" e)))
    None)
  (defn getState [self]
    (return (self.player.getState)))
  (defn setLoopCount [self count]
    (self.player.setLoopCount count)
    None)
  (defn setMediaTime [self now]
    (try
      (return (self.player.setMediaTime now))
      (except [e Exception]
        (self.logUtil.put self.commonStrings.EXCEPTION self "setMediaTime" e)
        (return (- 1))))
    None)
  (defn start [self]
    (try
      (when (self.timeElapsedHelper.isTime self.gameTickTimeDelayHelper.startTime)
        (self.player.start))
      (except [e Exception]
        (self.logUtil.put self.commonStrings.EXCEPTION self self.commonStrings.START_METHOD_NAME e)))
    None)
  (defn stop [self]
    (try
      (self.player.stop)
      (except [e Exception]
        (self.logUtil.put self.commonStrings.EXCEPTION self "stop" e)))
    None)
  (defn getControl [self controlType]
    (import javax.microedition.media.Control [Control])
    (return (self.player.getControl controlType)))
  (defn getControls [self]
    (import javax.microedition.media.Control [Control])
    (raise (RuntimeError)))
  (defn setVolume [self leftVolume rightVolume]
    (setv controllable2 self.player)
    (controllable2.setVolume leftVolume rightVolume)
    None)
  (defn getPlayerP [self]
    (return self.player)))

; from javax.microedition.media.Control import Control
; from javax.microedition.media.MediaException import MediaException
; from javax.microedition.media.PlayerListener import PlayerListener
; from javax.microedition.media.TimeBase import TimeBase
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.string.CommonStrings import CommonStrings
; from org.allbinary.time.GameTickTimeDelayHelper import GameTickTimeDelayHelper
; from org.allbinary.time.GameTickTimeDelayHelperFactory import GameTickTimeDelayHelperFactory
; from org.allbinary.time.TimeDelayHelper import TimeDelayHelper

