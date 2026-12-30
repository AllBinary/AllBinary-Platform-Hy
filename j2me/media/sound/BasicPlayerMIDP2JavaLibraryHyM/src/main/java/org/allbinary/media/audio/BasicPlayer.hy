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
(import java.lang.JavaRuntimeStatic [java_bases])
(import javax.microedition.media.Player [Player])
(import org.allbinary.media.audio.TimeBaseInterface [TimeBaseInterface])
(import org.allbinary.media.audio.Controllable2 [Controllable2])
;BasicPlayerMIDP2JavaLibrary
(defclass BasicPlayer [#* (java_bases Player TimeBaseInterface Controllable2)]
  (setv #^ str CONTROL_TYPE "ToneControl")
  (setv _lock (threading.RLock))
  (defn _init_fields [self]
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (setv self.lockObject (object))
    (setv self.listenersList (BasicArrayListD))
    (when (not-in "timeBase" (vars self))
      (setv self.timeBase None))
    (when (not-in "stateP" (vars self))
      (setv self.stateP 0))
    (when (not-in "loopCountP" (vars self))
      (setv self.loopCountP 0))
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    (self.setLoopCount 0)
    (self.setState Player.UNREALIZED)
    None)
  (defn getContentType [self]
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (return (. (StringUtil.getInstance) EMPTY_STRING)))
  (defn getControl [self #^ str controlType]
    (import org.allbinary.media.audio.NullControl [NullControl])
    (import javax.microedition.media.Control [Control])
    (return (NullControl)))
  (defn getControls [self]
    (import javax.microedition.media.Control [Control])
    (return (* [None] 0)))
  (defn close [self]
    None)
  (defn addPlayerListener [self #^ PlayerListener playerListener]
    (import javax.microedition.media.PlayerListener [PlayerListener])
    (with [(java_monitor self.lockObject)]
      (when (not (self.listenersList.contains playerListener))
        (self.listenersList.add playerListener)))
    None)
  (defn removePlayerListener [self #^ PlayerListener playerListener]
    (import javax.microedition.media.PlayerListener [PlayerListener])
    (self.listenersList.remove playerListener)
    None)
  (defn getState [self]
    (return self.stateP))
  (defn setState [self #^ int state]
    (with [(java_monitor self.lockObject)]
      (setv self.stateP state))
    None)
  (defn getDuration [self]
    (return 0))
  (defn getMediaTime [self]
    (return 0))
  (defn getTimeBase [self]
    (import javax.microedition.media.TimeBase [TimeBase])
    (return self.timeBase))
  (defn setTimeBase [self #^ TimeBase timeBase]
    (import javax.microedition.media.TimeBase [TimeBase])
    (with [(java_monitor self.lockObject)]
      (setv self.timeBase timeBase))
    None)
  (defn deallocate [self]
    None)
  (defn prefetch [self]
    (import javax.microedition.media.MediaException [MediaException])
    None)
  (defn realize [self]
    (import javax.microedition.media.MediaException [MediaException])
    None)
  (defn setLoopCount [self #^ int count]
    (with [(java_monitor self.lockObject)]
      (setv self.loopCountP count))
    None)
  (defn getLoopCount [self]
    (return self.loopCountP))
  (defn setMediaTime [self #^ long now]
    (import javax.microedition.media.MediaException [MediaException])
    (with [(java_monitor self.lockObject)]
      (return 0))
    None)
  (defn start [self]
    (import javax.microedition.media.MediaException [MediaException])
    (with [(java_monitor self.lockObject)]
      (self.setState Player.STARTED))
    None)
  (defn stop [self]
    (import javax.microedition.media.MediaException [MediaException])
    (with [(java_monitor self.lockObject)]
      (self.setState Player.PREFETCHED))
    None)
  (defn setVolume [self #^ int leftVolume #^ int rightVolume]
    None))

; from javax.microedition.media.Control import Control
; from javax.microedition.media.MediaException import MediaException
; from javax.microedition.media.PlayerListener import PlayerListener
; from javax.microedition.media.TimeBase import TimeBase
; from org.allbinary.logic.string.StringUtil import StringUtil
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD

