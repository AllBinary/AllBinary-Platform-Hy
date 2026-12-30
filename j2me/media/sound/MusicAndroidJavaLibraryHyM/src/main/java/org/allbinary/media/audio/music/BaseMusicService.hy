; Generated Code Do Not Modify
; package org.allbinary.media.audio.music
(import __future__ [annotations])
(import time)
(import java.lang.JavaThread [JavaThread])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_predicate])
(import java.lang.JavaRuntimeStatic [java_divide])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import gc)
(import threading)
(import android.app.Service [Service])
(import org.allbinary.thread.ARunnable [ARunnable])
(defclass [java_inherited_overloads] BaseMusicService [Service]
  (defclass [java_inherited_overloads] MusicRunnable [ARunnable]
    (defn _java_defaults [self]
      (. (vars self) (setdefault "baseMusicService" None))
      (. (vars self) (setdefault "player" None))
      (. (vars self) (setdefault "intent" None))
      None)
    (defn _init_fields [self]
      (when (not-in "baseMusicService" (vars self))
        (setv self.baseMusicService None))
      (when (not-in "player" (vars self))
        (setv self.player None))
      (when (not-in "intent" (vars self))
        (setv self.intent None))
      None)
    (defn __init__ [self #^ BaseMusicService baseMusicService #^ MediaPlayer player #^ Intent intent]
      (__class__._java_defaults self)
      (import android.content.Intent [Intent])
      (import android.media.MediaPlayer [MediaPlayer])
      (. (super) (__init__))
      (__class__._init_fields self)
      (setv self.baseMusicService baseMusicService)
      (setv self.player player)
      (setv self.intent intent)
      None)
    (defn run [self]
      (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
      (import org.allbinary.string.CommonStateStrings [CommonStateStrings])
      (import org.allbinary.string.CommonStrings [CommonStrings])
      (setv logUtil (LogUtil.getInstance))
      (setv commonStrings (CommonStrings.getInstance))
      (setv commonStateStrings (CommonStateStrings.getInstance))
      (try
        (while (java_predicate self.player "isPlaying")
          (logUtil.putF self.baseMusicService.WAITING_FOR_MUSIC_TO_END self commonStateStrings.ON_START_COMMAND)
          (time.sleep (/ 1200 1000)))
        (self.baseMusicService.onStartCommandIntent self.intent)
        (except [e Exception]
          (logUtil.put commonStrings.EXCEPTION self commonStateStrings.ON_START_COMMAND e)))
      None))
  (defn _java_defaults [self]
    (. (vars self) (setdefault "logUtil" None))
    (. (vars self) (setdefault "commonStrings" None))
    (. (vars self) (setdefault "commonStateStrings" None))
    (. (vars self) (setdefault "ALREADY_PLAYING" None))
    (. (vars self) (setdefault "WAITING_FOR_MUSIC_TO_END" None))
    (. (vars self) (setdefault "player" None))
    (. (vars self) (setdefault "songId" 0))
    (. (vars self) (setdefault "leftVolume" 0))
    (. (vars self) (setdefault "rightVolume" 0))
    None)
  (defn _init_fields [self]
    (import org.allbinary.android.NullAndroidCanvas [NullAndroidCanvas])
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.string.CommonStateStrings [CommonStateStrings])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.commonStrings (CommonStrings.getInstance))
    (setv self.commonStateStrings (CommonStateStrings.getInstance))
    (setv self.ALREADY_PLAYING "This is one song per music service")
    (setv self.WAITING_FOR_MUSIC_TO_END "Waiting for music to end")
    (setv self.player NullAndroidCanvas.NULL_MEDIA_PLAYER)
    (setv self.songId (- 1))
    (setv self.leftVolume (- 1))
    (setv self.rightVolume (- 1))
    None)
  (defn __init__ [self]
    (__class__._java_defaults self)
    (. (super) (__init__))
    (__class__._init_fields self)
    None)
  (defn onBind [self #^ Intent intent]
    (import android.content.Intent [Intent])
    (import android.os.IBinder [IBinder])
    (self.logUtil.putF self.commonStrings.START self self.commonStateStrings.BIND)
    (return None))
  (defn onCreate [self]
    (self.logUtil.putF self.commonStrings.START self self.commonStateStrings.CREATE)
    None)
  (defn onDestroy [self]
    (import org.allbinary.android.NullAndroidCanvas [NullAndroidCanvas])
    (self.logUtil.putF self.commonStrings.START self self.commonStateStrings.DESTROY)
    (when (is-not self.player NullAndroidCanvas.NULL_MEDIA_PLAYER)
      (self.logUtil.putF self.commonStrings.START self self.commonStateStrings.PAUSE)
      (self.player.stop)
      (self.player.reset)
      (self.player.release))
    None)
  (defn pause [self]
    (import org.allbinary.android.NullAndroidCanvas [NullAndroidCanvas])
    (when (is-not self.player NullAndroidCanvas.NULL_MEDIA_PLAYER)
      (self.logUtil.putF self.commonStrings.START self self.commonStateStrings.PAUSE)
      (self.player.pause))
    None)
  (defn resume [self]
    (import org.allbinary.android.NullAndroidCanvas [NullAndroidCanvas])
    (when (and (is-not self.player NullAndroidCanvas.NULL_MEDIA_PLAYER) (not (java_predicate self.player "isPlaying")))
      (self.logUtil.putF self.commonStrings.START self self.commonStateStrings.RESUME)
      (self.player.start))
    None)
  (defn start [self]
    (import android.media.MediaPlayer [MediaPlayer])
    (setv self.player (MediaPlayer.create self self.songId))
    (self.player.setVolume (/ (float self.leftVolume) 100.0) (/ (float self.rightVolume) 100.0))
    (self.player.setLooping False)
    (self.player.start)
    None)
  (defn onStart [self #^ Intent intent #^ int startid]
    (import android.content.Intent [Intent])
    (self.onStartCommandIntent intent)
    (self.logUtil.putF self.commonStrings.START self self.commonStateStrings.START)
    None)
  (defn onStartCommand [self #^ Intent intent #^ int flags #^ int startId]
    (import android.content.Intent [Intent])
    (self.onStartCommandIntent intent)
    (return Service.START_STICKY))
  (defn onStartCommandIntent [self #^ Intent intent]
    (import org.allbinary.media.audio.music.MusicStrings [MusicStrings])
    (import android.content.Intent [Intent])
    (import android.media.MediaPlayer [MediaPlayer])
    (import org.allbinary.android.NullAndroidCanvas [NullAndroidCanvas])
    (import org.allbinary.string.CommonLabels [CommonLabels])
    (self.logUtil.putF self.commonStrings.START self self.commonStateStrings.ON_START_COMMAND)
    (setv musicStrings (MusicStrings.getInstance))
    (if (is-not intent None)
      (do
        (setv command (intent.getIntExtra self.commonStateStrings.ON_START_COMMAND (- 1)))
        (self.logUtil.putF (+ (if (is-not (setx _js (. (CommonLabels.getInstance) COMMAND_LABEL)) None) _js "null") (str command)) self self.commonStateStrings.ON_START_COMMAND)
        (cond
          (= command 1)
            (do
              (self.pause)
              (return))
          (= command 2)
            (do
              (self.resume)
              (return))
          True
            (do
              (setv self.songId (intent.getIntExtra musicStrings.SONG_EXTRA (- 1)))
              (setv self.leftVolume (intent.getIntExtra musicStrings.LEFT_VOLUME (- 1)))
              (setv self.rightVolume (intent.getIntExtra musicStrings.RIGHT_VOLUME (- 1))))))
      (raise (RuntimeError "Started service without intent")))
    (when (!= self.songId (- 1))
      (. (__import__ "java.lang.System" :fromlist ["System"]) System (gc))
      (when (and (is-not self.player NullAndroidCanvas.NULL_MEDIA_PLAYER) (java_predicate self.player "isPlaying"))
        (setv player self.player)
        (self.logUtil.putF self.ALREADY_PLAYING self self.commonStateStrings.ON_START_COMMAND)
        (setv runnable (BaseMusicService.MusicRunnable self player intent))
        (setv thread (JavaThread :target runnable.run))
        (thread.start)
        (return))
      (self.start))
    None))

; from android.content.Intent import Intent
; from android.media.MediaPlayer import MediaPlayer
; from android.os.IBinder import IBinder
; from org.allbinary.android.NullAndroidCanvas import NullAndroidCanvas
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.string.CommonLabels import CommonLabels
; from org.allbinary.string.CommonStateStrings import CommonStateStrings
; from org.allbinary.string.CommonStrings import CommonStrings

