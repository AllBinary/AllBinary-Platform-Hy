; 
; AllBinary Open License Version 1 
; Copyright (c) 2025 AllBinary 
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
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(import javax.sound.sampled.Clip [Clip])
(defclass NullClip [Clip]
  (setv #^ NullJ2SEControl NULL_CONTROL None)
  (defn open_j4 [self #^ AudioFormat format #^ (get list int) data #^ int offset #^ int bufferSize]
    (import javax.sound.sampled.AudioFormat [AudioFormat])
    (import javax.sound.sampled.LineUnavailableException [LineUnavailableException])
    None)
  (defn open_j1 [self #^ AudioInputStream stream]
    (import javax.sound.sampled.AudioInputStream [AudioInputStream])
    (import javax.sound.sampled.LineUnavailableException [LineUnavailableException])
    None)
  (defn getFrameLength [self]
    (return 0))
  (defn getMicrosecondLength [self]
    (return 0))
  (defn setFramePosition [self #^ int frames]
    None)
  (defn setMicrosecondPosition [self #^ long microseconds]
    None)
  (defn setLoopPoints [self #^ int start #^ int end]
    None)
  (defn loop [self #^ int count]
    None)
  (defn drain [self]
    None)
  (defn flush [self]
    None)
  (defn start [self]
    None)
  (defn stop [self]
    None)
  (defn isRunning [self]
    (return False))
  (defn isActive [self]
    (return False))
  (defn getFormat [self]
    (import org.allbinary.media.audio.NullAudioFormat [NullAudioFormat])
    (import javax.sound.sampled.AudioFormat [AudioFormat])
    (return NullAudioFormat.NULL_AUDIO_FORMAT))
  (defn getBufferSize [self]
    (return 0))
  (defn available [self]
    (return 0))
  (defn getFramePosition [self]
    (return 0))
  (defn getLongFramePosition [self]
    (return 0))
  (defn getMicrosecondPosition [self]
    (return 0))
  (defn getLevel [self]
    (return 0.0))
  (defn getLineInfo [self]
    (import org.allbinary.media.audio.NullAudioFormat [NullAudioFormat])
    (import javax.sound.sampled.DataLine [DataLine])
    (setv Info DataLine.Info)
    (return (Info (type self) NullAudioFormat.NULL_AUDIO_FORMAT)))
  (defn open_j0 [self]
    (import javax.sound.sampled.LineUnavailableException [LineUnavailableException])
    None)
  (defn open [self #* args]
    (setv implementation (__class__.__dict__.get (+ "open_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (open #* args))))
  (defn close [self]
    None)
  (defn isOpen [self]
    (return False))
  (defn getControls [self]
    (import javax.sound.sampled.Control [Control])
    (return (* [None] 0)))
  (defn isControlSupported [self #^ Type control]
    (return False))
  (defn getControl [self #^ Type control]
    (import javax.sound.sampled.Control [Control])
    (return NullClip.NULL_CONTROL))
  (defn addLineListener [self #^ LineListener listener]
    (import javax.sound.sampled.LineListener [LineListener])
    None)
  (defn removeLineListener [self #^ LineListener listener]
    (import javax.sound.sampled.LineListener [LineListener])
    None))

; from java.io.IOException import IOException
; from javax.sound.sampled.AudioFormat import AudioFormat
; from javax.sound.sampled.AudioInputStream import AudioInputStream
; from javax.sound.sampled.BooleanControl import BooleanControl
; from javax.sound.sampled.Control import Control
; from javax.sound.sampled.Control.Type import Type
; from javax.sound.sampled.DataLine.Info import Info
; from javax.sound.sampled.LineListener import LineListener
; from javax.sound.sampled.LineUnavailableException import LineUnavailableException
(defn _NullClip_NULL_CONTROL []
  (import org.allbinary.media.audio.NullJ2SEControl [NullJ2SEControl])
  (import javax.sound.sampled.BooleanControl [BooleanControl])
  (return (NullJ2SEControl BooleanControl.Type.MUTE)))

(lazy_static NullClip "NULL_CONTROL" _NullClip_NULL_CONTROL)

