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
(import math)
(import java.lang.JavaRuntimeStatic [java_equals])
(import java.lang.JavaRuntimeStatic [java_super_call])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_divide])
(import threading)
(import java.lang.JavaRuntimeStatic [java_bases])
(import javax.sound.sampled.LineListener [LineListener])
(import org.allbinary.media.audio.BasicPlayer [BasicPlayer])
(defclass [java_inherited_overloads] PCClipWavPlayer [#* (java_bases BasicPlayer LineListener)]
  (setv _lock (threading.RLock))
  (defn _java_defaults [self]
    (. (vars self) (setdefault "logUtil" None))
    (. (vars self) (setdefault "audioInputStream" None))
    (. (vars self) (setdefault "clip" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    (when (not-in "audioInputStream" (vars self))
      (setv self.audioInputStream None))
    (when (not-in "clip" (vars self))
      (setv self.clip None))
    None)
  (defn __init__ [self inputStream]
    (__class__._java_defaults self)
    (import org.allbinary.media.audio.NullAudioFormat [NullAudioFormat])
    (import org.allbinary.media.audio.NullClip [NullClip])
    (import java.io.ByteArrayInputStream [ByteArrayInputStream])
    (import java.io.InputStream [InputStream])
    (import javax.sound.sampled.AudioInputStream [AudioInputStream])
    (import javax.sound.sampled.AudioSystem [AudioSystem])
    (import javax.sound.sampled.Clip [Clip])
    (import org.allbinary.logic.NullUtil [NullUtil])
    (. (super) (__init__))
    (__class__._init_fields self)
    (setv audioInputStream (AudioInputStream (ByteArrayInputStream (. (NullUtil.getInstance) NULL_BYTE_ARRAY)) NullAudioFormat.NULL_AUDIO_FORMAT 0))
    (setv clip (NullClip))
    (try
      (setv audioInputStream (AudioSystem.getAudioInputStream inputStream))
      (setv clip (self.create audioInputStream))
      (when (is clip None)
        (self.logUtil.put "Clip was null" self self.commonStrings.CONSTRUCTOR (Exception))
        (raise (RuntimeError)))
      (except [e Exception]
        (self.logUtil.put self.commonStrings.EXCEPTION self self.commonStrings.CONSTRUCTOR e)))
    (setv self.audioInputStream audioInputStream)
    (setv self.clip clip)
    None)
  (defn close [self]
    (import org.allbinary.thread.ARunnable [ARunnable])
    (import org.allbinary.logic.communication.log.PreLogUtil [PreLogUtil])
    (import org.allbinary.thread.MusicThreadPool [MusicThreadPool])
    (setv _java_listener_owner self)
    (defclass _JavaListenerN66744 [ARunnable]
      (defn run [self]
        (import org.allbinary.logic.communication.log.PreLogUtil [PreLogUtil])
        (try
          (. (if (hasattr self "close2") self _java_listener_owner) (close2))
          (except [e Exception]
            (PreLogUtil.putOE (. (if (hasattr self "commonStrings") self _java_listener_owner) commonStrings EXCEPTION) self (. (if (hasattr self "commonStrings") self _java_listener_owner) commonStrings PROCESS) e)))
        None))
    (. (MusicThreadPool.getInstance) (runTask (_JavaListenerN66744)))
    None)
  (defn close2 [self]
    (self.clip.drain)
    (self.clip.flush)
    (self.clip.close)
    None)
  (defn getContentType [self]
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (return (. (StringUtil.getInstance) EMPTY_STRING)))
  (defn start [self]
    (with [self._lock]
      (return ((. (get __class__.__dict__ "_start_unlocked") (__get__ self __class__)))))
    None)
  (defn _start_unlocked [self]
    (import org.allbinary.thread.ARunnable [ARunnable])
    (import javax.microedition.media.MediaException [MediaException])
    (import org.allbinary.logic.communication.log.PreLogUtil [PreLogUtil])
    (import org.allbinary.thread.MusicThreadPool [MusicThreadPool])
    (setv _java_listener_owner self)
    (defclass _JavaListenerN67156 [ARunnable]
      (defn run [self]
        (import org.allbinary.logic.communication.log.PreLogUtil [PreLogUtil])
        (try
          (. (if (hasattr self "start2") self _java_listener_owner) (start2))
          (except [e Exception]
            (PreLogUtil.putOE (. (if (hasattr self "commonStrings") self _java_listener_owner) commonStrings EXCEPTION) self (. (if (hasattr self "commonStrings") self _java_listener_owner) commonStrings PROCESS) e)))
        None))
    (. (MusicThreadPool.getInstance) (runTask (_JavaListenerN67156)))
    None)
  (defn start2 [self]
    (self.clip.setFramePosition 0)
    (self.clip.loop (self.getLoopCount))
    (self.clip.start)
    (java_super_call (super) "start")
    None)
  (defn create [self audioInputStream]
    (import javax.sound.sampled.AudioInputStream [AudioInputStream])
    (import javax.sound.sampled.AudioSystem [AudioSystem])
    (import javax.sound.sampled.Clip [Clip])
    (setv clip (AudioSystem.getClip))
    (clip.addLineListener self)
    (clip.open audioInputStream)
    (return clip))
  (defn stop [self]
    (with [self._lock]
      (return ((. (get __class__.__dict__ "_stop_unlocked") (__get__ self __class__)))))
    None)
  (defn _stop_unlocked [self]
    (import org.allbinary.thread.ARunnable [ARunnable])
    (import javax.microedition.media.MediaException [MediaException])
    (import org.allbinary.logic.communication.log.PreLogUtil [PreLogUtil])
    (import org.allbinary.thread.MusicThreadPool [MusicThreadPool])
    (setv _java_listener_owner self)
    (defclass _JavaListenerN67738 [ARunnable]
      (defn run [self]
        (import org.allbinary.logic.communication.log.PreLogUtil [PreLogUtil])
        (try
          (. (if (hasattr self "stop2") self _java_listener_owner) (stop2))
          (except [e Exception]
            (PreLogUtil.putOE (. (if (hasattr self "commonStrings") self _java_listener_owner) commonStrings EXCEPTION) self (. (if (hasattr self "commonStrings") self _java_listener_owner) commonStrings PROCESS) e)))
        None))
    (. (MusicThreadPool.getInstance) (runTask (_JavaListenerN67738)))
    None)
  (defn stop2 [self]
    (self.clip.stop)
    (java_super_call (super) "stop")
    None)
  (defn getControl [self controlType]
    (import org.allbinary.media.audio.NullControl [NullControl])
    (import javax.microedition.media.Control [Control])
    (return (NullControl)))
  (defn getControls [self]
    (import javax.microedition.media.Control [Control])
    (return (* [None] 0)))
  (defn setVolume [self leftVolume rightVolume]
    (self.setVolumeF (/ (float leftVolume) 100.0))
    None)
  (defn getVolume [self]
    (import javax.sound.sampled.FloatControl [FloatControl])
    (setv masterGainFloatControl (self.clip.getControl FloatControl.Type.MASTER_GAIN))
    (return (float (math.pow 10.0 (/ (masterGainFloatControl.getValue) 20.0)))))
  (defn setVolumeF [self volume]
    (import javax.sound.sampled.FloatControl [FloatControl])
    (when (or (< volume 0.0) (> volume 1.0))
      (raise (ValueError (+ "Volume: " (str volume)))))
    (setv masterGainFloatControl (self.clip.getControl FloatControl.Type.MASTER_GAIN))
    (masterGainFloatControl.setValue (* 20.0 (float (math.log10 volume))))
    None)
  (defn getDuration [self]
    (return (java_divide (self.clip.getMicrosecondLength) 1000)))
  (defn update [self event]
    (import javax.microedition.media.PlayerListener [PlayerListener])
    (import javax.sound.sampled.LineEvent [LineEvent])
    (when (java_equals (event.getType) LineEvent.Type.STOP)
      (setv size (self.listenersList.size))
      (for [index (range 0 size)]
        (setv listener (self.listenersList.get size))
        (listener.playerUpdate self PlayerListener.END_OF_MEDIA None)))
    None))

; from org.allbinary.thread.ARunnable import ARunnable
; from java.io.ByteArrayInputStream import ByteArrayInputStream
; from java.io.InputStream import InputStream
; from javax.microedition.media.Control import Control
; from javax.microedition.media.MediaException import MediaException
; from javax.microedition.media.PlayerListener import PlayerListener
; from javax.sound.sampled.AudioInputStream import AudioInputStream
; from javax.sound.sampled.AudioSystem import AudioSystem
; from javax.sound.sampled.Clip import Clip
; from javax.sound.sampled.FloatControl import FloatControl
; from javax.sound.sampled.LineEvent import LineEvent
; from org.allbinary.logic.NullUtil import NullUtil
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.communication.log.PreLogUtil import PreLogUtil
; from org.allbinary.logic.string.StringUtil import StringUtil
; from org.allbinary.thread.MusicThreadPool import MusicThreadPool

