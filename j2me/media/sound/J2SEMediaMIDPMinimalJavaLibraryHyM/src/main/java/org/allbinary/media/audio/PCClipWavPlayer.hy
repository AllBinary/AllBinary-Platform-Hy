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
(import java.lang.JavaMonitor [java_monitor java_wait])
(import java.lang.JavaRuntimeStatic [java_equals])
(import java.lang.JavaBoxes [Boolean])
(import java.lang.JavaRuntimeStatic [java_super_call])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_predicate])
(import java.lang.JavaRuntimeStatic [java_divide])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_fmax java_fmin])
(import threading)
(import java.lang.JavaRuntimeStatic [java_bases])
(import javax.microedition.media.control.RateControl [RateControl])
(import javax.sound.sampled.LineListener [LineListener])
(import org.allbinary.media.audio.BasicPlayer [BasicPlayer])
(defclass [java_inherited_overloads] PCClipWavPlayer [#* (java_bases BasicPlayer LineListener RateControl)]
  (setv #^ int NORMAL_RATE 100000)
  (setv _lock (threading.RLock))
  (defn _java_defaults [self]
    (. (vars self) (setdefault "logUtil" None))
    (. (vars self) (setdefault "clip" None))
    (. (vars self) (setdefault "sourceFormat" None))
    (. (vars self) (setdefault "samples" None))
    (. (vars self) (setdefault "rate" 0))
    (. (vars self) (setdefault "nextStartMicros" 0))
    (. (vars self) (setdefault "request" 0))
    None)
  (defn _init_fields [self]
    (import org.allbinary.logic.NullUtil [NullUtil])
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.clip (NullClip))
    (setv self.sourceFormat NullAudioFormat.NULL_AUDIO_FORMAT)
    (setv self.samples (. (NullUtil.getInstance) NULL_BYTE_ARRAY))
    (setv self.rate PCClipWavPlayer.NORMAL_RATE)
    (when (not-in "nextStartMicros" (vars self))
      (setv self.nextStartMicros 0))
    (when (not-in "request" (vars self))
      (setv self.request 0))
    None)
  (defn getMediaTime [self]
    (with [(java_monitor self.lockObject)]
      (setv position (self.clip.getMicrosecondPosition))
      (setv duration (self.clip.getMicrosecondLength))
      (setv offset (if (and (< (self.getLoopCount) 0) (> duration 0)) (java_irem position duration) position))
      (return (java_round (java_fdiv (* (float offset) (float self.rate)) (float PCClipWavPlayer.NORMAL_RATE)))))
    None)
  (defn setMediaTime [self #^ long micros]
    (import javax.microedition.media.MediaException [MediaException])
    (with [(java_monitor self.lockObject)]
      (setv position (max 0 (min (java_round (if (float self.rate) (/ (* (float micros) (float PCClipWavPlayer.NORMAL_RATE)) (float self.rate)) (java_fdiv (* (float micros) (float PCClipWavPlayer.NORMAL_RATE)) (float self.rate)))) (self.clip.getMicrosecondLength))))
      (self.clip.setMicrosecondPosition position)
      (when (not (java_predicate self.clip "isRunning"))
        (setv self.nextStartMicros position))
      (return (self.getMediaTime)))
    None)
  (defn __init__ [self #^ InputStream inputStream]
    (__class__._java_defaults self)
    (import java.io.ByteArrayOutputStream [ByteArrayOutputStream])
    (import java.io.InputStream [InputStream])
    (import javax.sound.sampled.AudioInputStream [AudioInputStream])
    (import javax.sound.sampled.AudioSystem [AudioSystem])
    (. (super) (__init__))
    (__class__._init_fields self)
    (setv audio None)
    (try
      (with [_jr (. (__import__ "java.lang.JavaRuntimeStatic" :fromlist ["JavaResources"]) (JavaResources))]
        (setv audio (_jr.add (AudioSystem.getAudioInputStream inputStream)))
        (setv self.sourceFormat (audio.getFormat))
        (setv bytes (ByteArrayOutputStream))
        (setv buffer (* [0] 8192))
        (setv count 0)
        (while (!= (setx count (audio.read buffer)) (- 1))
          (bytes.write buffer 0 count))
        (setv self.samples (bytes.toByteArray))
        (setv self.clip (self.open PCClipWavPlayer.NORMAL_RATE)))
      (except [failure Exception]
        (self.logUtil.put self.commonStrings.EXCEPTION self self.commonStrings.CONSTRUCTOR failure)))
    None)
  (defn open [self #^ int newRate]
    (import java.io.ByteArrayInputStream [ByteArrayInputStream])
    (import javax.sound.sampled.AudioFormat [AudioFormat])
    (import javax.sound.sampled.AudioInputStream [AudioInputStream])
    (import javax.sound.sampled.AudioSystem [AudioSystem])
    (import javax.sound.sampled.Clip [Clip])
    (import javax.sound.sampled.BooleanControl [BooleanControl])
    (setv frequency (java_divide (* (self.sourceFormat.getSampleRate) newRate) PCClipWavPlayer.NORMAL_RATE))
    (setv playback (AudioFormat (self.sourceFormat.getEncoding) frequency (self.sourceFormat.getSampleSizeInBits) (self.sourceFormat.getChannels) (self.sourceFormat.getFrameSize) frequency (java_predicate self.sourceFormat "isBigEndian")))
    (setv raw (AudioInputStream (ByteArrayInputStream self.samples) playback (java_divide (len self.samples) (playback.getFrameSize))))
    (setv output (if (and (= (self.sourceFormat.getChannels) 1) (= (self.sourceFormat.getSampleSizeInBits) 16)) (AudioFormat (self.sourceFormat.getEncoding) (self.sourceFormat.getSampleRate) 16 2 4 (self.sourceFormat.getFrameRate) (java_predicate self.sourceFormat "isBigEndian")) self.sourceFormat))
    (setv opened (AudioSystem.getClip))
    (setv stream None)
    (try
      (with [_jr (. (__import__ "java.lang.JavaRuntimeStatic" :fromlist ["JavaResources"]) (JavaResources))]
        (setv stream (_jr.add (if (and (= newRate PCClipWavPlayer.NORMAL_RATE) (is output self.sourceFormat)) raw (AudioSystem.getAudioInputStream output raw))))
        (opened.open stream)
        (when (Boolean.getBoolean "allbinary.test.mute")
          (when (not (opened.isControlSupported BooleanControl.Type.MUTE))
            (raise (RuntimeError "The test requires a mute-capable mixer")))
          (. (opened.getControl BooleanControl.Type.MUTE) (setValue True)))
        (opened.addLineListener self)
        (return opened))
      (except [failure Exception]
        (opened.close)
        (raise failure)))
    None)
  (defn getRate [self]
    (with [(java_monitor self.lockObject)]
      (return self.rate))
    None)
  (defn getMinRate [self]
    (return (java_idiv PCClipWavPlayer.NORMAL_RATE 2)))
  (defn getMaxRate [self]
    (return (if (and (<= (setx _jw (* PCClipWavPlayer.NORMAL_RATE 4)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000))))
  (defn setRate [self #^ int requested]
    (import javax.sound.sampled.Clip [Clip])
    (with [(java_monitor self.lockObject)]
      (setv next (min (self.getMaxRate) (max (self.getMinRate) requested)))
      (when (or (= next self.rate) (not (java_predicate self.clip "isOpen")))
        (return self.rate))
      (try
        (setv replacement (self.open next))
        (setv previous self.clip)
        (setv volume (self.getVolume))
        (setv active (java_predicate previous "isRunning"))
        (setv position (self.getMediaTime))
        (previous.removeLineListener self)
        (previous.stop)
        (setv self.clip replacement)
        (setv self.rate next)
        (previous.close)
        (self.setVolumeF (java_fmin 1.0 volume))
        (self.setMediaTime position)
        (when active
          (setv self.nextStartMicros 0)
          (replacement.loop (self.clipRepeatCount))
          (replacement.start))
        (except [failure Exception]
          (self.logUtil.put self.commonStrings.EXCEPTION self self.commonStrings.PROCESS failure)))
      (return self.rate))
    None)
  (defn close [self]
    (import javax.microedition.media.Player [Player])
    (import org.allbinary.logic.NullUtil [NullUtil])
    (with [(java_monitor self.lockObject)]
      (setv self.request (if (!= self.request 9223372036854775807) (+ self.request 1) (- 9223372036854775808)))
      (self.clip.removeLineListener self)
      (self.clip.stop)
      (self.clip.close)
      (setv self.samples (. (NullUtil.getInstance) NULL_BYTE_ARRAY))
      (self.setState Player.CLOSED))
    None)
  (defn getContentType [self]
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (return (. (StringUtil.getInstance) EMPTY_STRING)))
  (defn start [self]
    (import org.allbinary.thread.ARunnable [ARunnable])
    (import javax.microedition.media.MediaException [MediaException])
    (import javax.microedition.media.Player [Player])
    (import org.allbinary.logic.communication.log.PreLogUtil [PreLogUtil])
    (import org.allbinary.thread.MusicThreadPool [MusicThreadPool])
    (with [(java_monitor self.lockObject)]
      (self.setState Player.STARTED)
      (setv token (or (setattr self "request" (setx _jv0 (if (< self.request 1073741823) (+ self.request 1) (if (!= self.request 9223372036854775807) (+ self.request 1) (- 9223372036854775808))))) _jv0))
      (setv _java_listener_owner self)
      (defclass _JavaListenerN70545 [ARunnable]
        (defn run [self]
          (import org.allbinary.logic.communication.log.PreLogUtil [PreLogUtil])
          (try
            (_java_listener_owner.start2 token)
            (except [e Exception]
              (PreLogUtil.putOE (. (if (hasattr self "commonStrings") self _java_listener_owner) commonStrings EXCEPTION) self (. (if (hasattr self "commonStrings") self _java_listener_owner) commonStrings PROCESS) e)))
          None))
      (. (MusicThreadPool.getInstance) (runTask (_JavaListenerN70545))))
    None)
  (defn clipRepeatCount [self]
    (import javax.sound.sampled.Clip [Clip])
    (setv count (self.getLoopCount))
    (return (if (< count 0) Clip.LOOP_CONTINUOUSLY (max 0 (if (and (<= (setx _jw (- count 1)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000))))))
  (defn start2 [self #^ long token]
    (import javax.microedition.media.Player [Player])
    (with [(java_monitor self.lockObject)]
      (when (or (!= token self.request) (= (self.getState) Player.CLOSED))
        (return))
      (self.clip.setMicrosecondPosition self.nextStartMicros)
      (setv self.nextStartMicros 0)
      (self.clip.loop (self.clipRepeatCount))
      (self.clip.start)
      (java_super_call (super) "start"))
    None)
  (defn stop [self]
    (import javax.microedition.media.MediaException [MediaException])
    (with [(java_monitor self.lockObject)]
      (setv self.request (if (!= self.request 9223372036854775807) (+ self.request 1) (- 9223372036854775808)))
      (self.clip.stop)
      (java_super_call (super) "stop"))
    None)
  (defn getControl [self #^ str controlType]
    (import org.allbinary.media.audio.NullControl [NullControl])
    (import javax.microedition.media.Control [Control])
    (when (or (java_equals "RateControl" controlType) (java_equals "javax.microedition.media.control.RateControl" controlType))
      (return self))
    (return (NullControl)))
  (defn getControls [self]
    (import javax.microedition.media.Control [Control])
    (return [self]))
  (defn setVolume [self #^ int leftVolume #^ int rightVolume]
    (import javax.sound.sampled.FloatControl [FloatControl])
    (setv louder (max leftVolume rightVolume))
    (self.setVolumeF (/ (float louder) 100.0))
    (when (self.clip.isControlSupported FloatControl.Type.BALANCE)
      (setv balance (self.clip.getControl FloatControl.Type.BALANCE))
      (balance.setValue (if (= louder 0) 0 (java_fdiv (float (if (and (<= (setx _jw (- rightVolume leftVolume)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000))) (float louder)))))
    None)
  (defn getVolume [self]
    (import javax.sound.sampled.FloatControl [FloatControl])
    (setv masterGainFloatControl (self.clip.getControl FloatControl.Type.MASTER_GAIN))
    (return (math.pow 10.0 (java_fdiv (masterGainFloatControl.getValue) 20.0))))
  (defn setVolumeF [self #^ float volume]
    (import javax.sound.sampled.FloatControl [FloatControl])
    (when (or (< volume 0.0) (> volume 1.0))
      (raise (ValueError (+ "Volume: " (java_float_str volume)))))
    (setv masterGainFloatControl (self.clip.getControl FloatControl.Type.MASTER_GAIN))
    (setv gain (if (= volume 0.0) (masterGainFloatControl.getMinimum) (* 20.0 (math.log10 volume))))
    (masterGainFloatControl.setValue (max (masterGainFloatControl.getMinimum) (java_fmin gain (masterGainFloatControl.getMaximum))))
    None)
  (defn getDuration [self]
    (return (java_divide (self.clip.getMicrosecondLength) 1000)))
  (defn update [self #^ LineEvent event]
    (import javax.microedition.media.Player [Player])
    (import javax.microedition.media.PlayerListener [PlayerListener])
    (import javax.sound.sampled.LineEvent [LineEvent])
    (with [(java_monitor self.lockObject)]
      (when (or (!= (event.getLine) self.clip) (= (self.getState) Player.CLOSED))
        (return))
      (when (java_equals (event.getType) LineEvent.Type.STOP)
        (when (or (java_predicate self.clip "isRunning") (< (self.clip.getFramePosition) (self.clip.getFrameLength)))
          (return))
        (self.setState Player.PREFETCHED)
        (setv size (self.listenersList.size))
        (for [index (range 0 size)]
          (setv listener (self.listenersList.get index))
          (listener.playerUpdate self PlayerListener.END_OF_MEDIA None))))
    None))

; from org.allbinary.thread.ARunnable import ARunnable
; from java.io.ByteArrayInputStream import ByteArrayInputStream
; from java.io.ByteArrayOutputStream import ByteArrayOutputStream
; from java.io.InputStream import InputStream
; from javax.sound.sampled.AudioFormat import AudioFormat
; from javax.microedition.media.Control import Control
; from javax.microedition.media.MediaException import MediaException
; from javax.microedition.media.Player import Player
; from javax.microedition.media.PlayerListener import PlayerListener
; from javax.sound.sampled.AudioInputStream import AudioInputStream
; from javax.sound.sampled.AudioSystem import AudioSystem
; from javax.sound.sampled.Clip import Clip
; from javax.sound.sampled.BooleanControl import BooleanControl
; from javax.sound.sampled.FloatControl import FloatControl
; from javax.sound.sampled.LineEvent import LineEvent
; from org.allbinary.logic.NullUtil import NullUtil
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.communication.log.PreLogUtil import PreLogUtil
; from org.allbinary.logic.string.StringUtil import StringUtil
; from org.allbinary.thread.MusicThreadPool import MusicThreadPool
(import org.allbinary.media.audio.NullClip [NullClip])
(import org.allbinary.media.audio.NullAudioFormat [NullAudioFormat])

