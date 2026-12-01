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
(import java.lang.JavaRuntimeStatic [java_super_call])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_predicate])
(import java.lang.JavaRuntimeStatic [java_divide])
(import threading)
(import java.lang.JavaRuntimeStatic [lazy_static])
(import org.allbinary.media.audio.BasicPlayer [BasicPlayer])
(defclass [java_inherited_overloads] AndroidMediaPlayerWrapper [BasicPlayer]
  (setv #^ AndroidMediaPlayerWrapper NULL_ANDROID_MEDIA_PLAYER_WRAPPER None)
  (setv _lock (threading.RLock))
  (defn _java_defaults [self]
    (. (vars self) (setdefault "logUtil" None))
    (. (vars self) (setdefault "mediaPlayer" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.android.NullAndroidCanvas [NullAndroidCanvas])
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.mediaPlayer NullAndroidCanvas.NULL_MEDIA_PLAYER)
    None)
  (defn [staticmethod] createPlayerWrapper []
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (try
      (return (AndroidMediaPlayerWrapper (. (StringUtil.getInstance) EMPTY_STRING)))
      (except [e Exception]
        (raise (RuntimeError))))
    None)
  (defn __init__ [self resource]
    (__class__._java_defaults self)
    (import android.media.MediaPlayer [MediaPlayer])
    (import org.allbinary.data.resource.ResourceUtil [ResourceUtil])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (. (super) (__init__))
    (__class__._init_fields self)
    (try
      (if (= resource (. (StringUtil.getInstance) EMPTY_STRING))
        None
        (do
          (setv resourceUtil (ResourceUtil.getInstance))
          (setv mediaPlayer (MediaPlayer.create (resourceUtil.getContext) (int (resourceUtil.getResourceId resource))))
          (when (is mediaPlayer None)
            (raise (Exception (str (. (StringMaker) (append "Failed to create media player for: ") (append resource) (append " with id: ") (append (str (resourceUtil.getResourceId resource))))))))
          (self.setMediaPlayer mediaPlayer)
          (self.mediaPlayer.setLooping False)))
      (except [e Exception]
        (self.logUtil.put (+ (str self.commonStrings.EXCEPTION_LABEL) resource) self self.commonStrings.CONSTRUCTOR e)
        (raise e)))
    None)
  (defn setLoopCount [self count]
    (import org.allbinary.android.NullAndroidCanvas [NullAndroidCanvas])
    (java_super_call (super) "setLoopCount" count)
    (when (and (!= self.mediaPlayer NullAndroidCanvas.NULL_MEDIA_PLAYER) (is-not self.mediaPlayer None))
      (if (= count 0)
        (self.mediaPlayer.setLooping False)
        None))
    None)
  (defn addPlayerListener [self playerListener]
    (with [self._lock]
      (return ((. (get __class__.__dict__ "_addPlayerListener_unlocked") (__get__ self __class__)) playerListener)))
    None)
  (defn _addPlayerListener_unlocked [self playerListener]
    (import javax.microedition.media.PlayerListener [PlayerListener])
    (java_super_call (super) "addPlayerListener" playerListener)
    None)
  (defn removePlayerListener [self playerListener]
    (import javax.microedition.media.PlayerListener [PlayerListener])
    (java_super_call (super) "removePlayerListener" playerListener)
    None)
  (defn getState [self]
    (import javax.microedition.media.Player [Player])
    (if (java_predicate self.mediaPlayer "isPlaying")
      (return Player.STARTED)
      (return Player.PREFETCHED))
    None)
  (defn close [self]
    (import org.allbinary.android.NullAndroidCanvas [NullAndroidCanvas])
    (try
      (self.mediaPlayer.release)
      (setv self.mediaPlayer NullAndroidCanvas.NULL_MEDIA_PLAYER)
      (except [e Exception]
        (self.logUtil.put self.commonStrings.EXCEPTION self self.commonStrings.CLOSE e)))
    None)
  (defn start [self]
    (with [self._lock]
      (return ((. (get __class__.__dict__ "_start_unlocked") (__get__ self __class__)))))
    None)
  (defn _start_unlocked [self]
    (import javax.microedition.media.MediaException [MediaException])
    (try
      (when (java_predicate self.mediaPlayer "isPlaying")
        (self.mediaPlayer.pause)
        (self.mediaPlayer.seekTo 0))
      (self.mediaPlayer.start)
      (java_super_call (super) "start")
      (except [e Exception]
        (self.logUtil.put self.commonStrings.EXCEPTION self self.commonStrings.START_METHOD_NAME e)))
    None)
  (defn stop [self]
    (with [self._lock]
      (return ((. (get __class__.__dict__ "_stop_unlocked") (__get__ self __class__)))))
    None)
  (defn _stop_unlocked [self]
    (import javax.microedition.media.MediaException [MediaException])
    (try
      (self.mediaPlayer.stop)
      (self.mediaPlayer.prepare)
      (java_super_call (super) "stop")
      (except [e Exception]
        (self.logUtil.put self.commonStrings.EXCEPTION self "stop" e)))
    None)
  (defn update [self event]
    (import javax.microedition.media.PlayerListener [PlayerListener])
    (import org.allbinary.logic.NullUtil [NullUtil])
    (self.logUtil.putF (+ "LineEvent: " event) self self.commonStrings.UPDATE)
    (setv size (self.listenersList.size))
    (for [index (range 0 size)]
      (setv listener (get self.listenersList.objectArray index))
      (listener.playerUpdate self event (. (NullUtil.getInstance) NULL_OBJECT)))
    None)
  (defn setVolume [self leftVolume rightVolume]
    (self.mediaPlayer.setVolume (/ (float leftVolume) 100.0) (/ (float rightVolume) 100.0))
    None)
  (defn getDuration [self]
    (return (int (self.mediaPlayer.getDuration))))
  (defn setMediaPlayer [self mediaPlayer]
    (import android.media.MediaPlayer [MediaPlayer])
    (setv self.mediaPlayer mediaPlayer)
    None)
  (defn getMediaPlayer [self]
    (import android.media.MediaPlayer [MediaPlayer])
    (return self.mediaPlayer)))

; from javax.microedition.media.MediaException import MediaException
; from javax.microedition.media.Player import Player
; from javax.microedition.media.PlayerListener import PlayerListener
; from android.media.MediaPlayer import MediaPlayer
; from org.allbinary.android.NullAndroidCanvas import NullAndroidCanvas
; from org.allbinary.data.resource.ResourceUtil import ResourceUtil
; from org.allbinary.logic.NullUtil import NullUtil
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.logic.string.StringUtil import StringUtil
(defn _AndroidMediaPlayerWrapper_NULL_ANDROID_MEDIA_PLAYER_WRAPPER []
  (return (AndroidMediaPlayerWrapper.createPlayerWrapper)))

(lazy_static AndroidMediaPlayerWrapper "NULL_ANDROID_MEDIA_PLAYER_WRAPPER" _AndroidMediaPlayerWrapper_NULL_ANDROID_MEDIA_PLAYER_WRAPPER)

