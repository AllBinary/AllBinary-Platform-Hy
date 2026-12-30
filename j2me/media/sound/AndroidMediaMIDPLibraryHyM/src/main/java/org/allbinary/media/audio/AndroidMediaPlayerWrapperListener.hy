; Generated Code Do Not Modify
; package org.allbinary.media.audio
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_new_inner])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(defclass AndroidMediaPlayerWrapperListener []
  (defclass MediaPlayerOnBufferingUpdateListener [MediaPlayer.OnBufferingUpdateListener]
    (defn onBufferingUpdate [self #^ MediaPlayer mediaPlayer #^ int i]
      (import android.media.MediaPlayer [MediaPlayer])
      None))
  (defclass MediaPlayerOnPreparedListener [MediaPlayer.OnPreparedListener]
    (defn onPrepared [self #^ MediaPlayer mp]
      (import android.media.MediaPlayer [MediaPlayer])
      None))
  (defclass MediaPlayerOnErrorListener [MediaPlayer.OnErrorListener]
    (defn onError [self #^ MediaPlayer mp #^ int what #^ int extra]
      (import android.media.MediaPlayer [MediaPlayer])
      (return False)))
  (defclass MediaPlayerOnCompletionListener [MediaPlayer.OnCompletionListener]
    (defn onCompletion [self #^ MediaPlayer mp]
      (import android.media.MediaPlayer [MediaPlayer])
      None))
  (defclass [java_inherited_overloads] AndroidMediaPlayerOnBufferingUpdateListener [MediaPlayerOnBufferingUpdateListener]
    (defn _java_defaults [self]
      (. (vars self) (setdefault "ON_BUFFERING_UPDATE" None))
      (. (vars self) (setdefault "androidMediaPlayerWrapperListener" None))
      None)
    (defn _init_fields [self]
      (setv self.ON_BUFFERING_UPDATE "onBufferingUpdate()")
      (when (not-in "androidMediaPlayerWrapperListener" (vars self))
        (setv self.androidMediaPlayerWrapperListener None))
      None)
    (defn __init__ [self #^ AndroidMediaPlayerWrapperListener androidMediaPlayerWrapperListener]
      (__class__._java_defaults self)
      (. (super) (__init__))
      (__class__._init_fields self)
      (setv self.androidMediaPlayerWrapperListener androidMediaPlayerWrapperListener)
      None)
    (defn onBufferingUpdate [self #^ MediaPlayer mediaPlayer #^ int i]
      (import javax.microedition.media.PlayerListener [PlayerListener])
      (import android.media.MediaPlayer [MediaPlayer])
      (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
      (import org.allbinary.logic.string.StringMaker [StringMaker])
      (setv logUtil (LogUtil.getInstance))
      (logUtil.putF (str (. (StringMaker) (append "Update buffer: ") (appendint i) (append "%"))) self self.ON_BUFFERING_UPDATE)
      (self.androidMediaPlayerWrapperListener.androidMediaPlayerWrapper.update PlayerListener.DEVICE_UNAVAILABLE)
      None))
  (defclass [java_inherited_overloads] AndroidMediaPlayerOnPreparedListener [MediaPlayerOnPreparedListener]
    (defn _java_defaults [self]
      (. (vars self) (setdefault "ON_PREPARE" None))
      (. (vars self) (setdefault "androidMediaPlayerWrapperListener" None))
      None)
    (defn _init_fields [self]
      (setv self.ON_PREPARE "onPrepare()")
      (when (not-in "androidMediaPlayerWrapperListener" (vars self))
        (setv self.androidMediaPlayerWrapperListener None))
      None)
    (defn __init__ [self #^ AndroidMediaPlayerWrapperListener androidMediaPlayerWrapperListener]
      (__class__._java_defaults self)
      (. (super) (__init__))
      (__class__._init_fields self)
      (setv self.androidMediaPlayerWrapperListener androidMediaPlayerWrapperListener)
      None)
    (defn onPrepared [self #^ MediaPlayer mp]
      (import javax.microedition.media.PlayerListener [PlayerListener])
      (import android.media.MediaPlayer [MediaPlayer])
      (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
      (import org.allbinary.string.CommonStrings [CommonStrings])
      (setv logUtil (LogUtil.getInstance))
      (setv commonStrings (CommonStrings.getInstance))
      (logUtil.putF commonStrings.START self self.ON_PREPARE)
      (self.androidMediaPlayerWrapperListener.androidMediaPlayerWrapper.update PlayerListener.DEVICE_AVAILABLE)
      None))
  (defclass [java_inherited_overloads] AndroidMediaPlayerOnErrorListener [MediaPlayerOnErrorListener]
    (defn _java_defaults [self]
      (. (vars self) (setdefault "ON_ERROR" None))
      (. (vars self) (setdefault "androidMediaPlayerWrapperListener" None))
      None)
    (defn _init_fields [self]
      (setv self.ON_ERROR "onError()")
      (when (not-in "androidMediaPlayerWrapperListener" (vars self))
        (setv self.androidMediaPlayerWrapperListener None))
      None)
    (defn __init__ [self #^ AndroidMediaPlayerWrapperListener androidMediaPlayerWrapperListener]
      (__class__._java_defaults self)
      (. (super) (__init__))
      (__class__._init_fields self)
      (setv self.androidMediaPlayerWrapperListener androidMediaPlayerWrapperListener)
      None)
    (defn onError [self #^ MediaPlayer mp #^ int what #^ int extra]
      (import javax.microedition.media.PlayerListener [PlayerListener])
      (import android.media.MediaPlayer [MediaPlayer])
      (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
      (import org.allbinary.logic.string.StringMaker [StringMaker])
      (import org.allbinary.string.CommonLabels [CommonLabels])
      (setv logUtil (LogUtil.getInstance))
      (logUtil.putF (str (. (StringMaker) (append (. (CommonLabels.getInstance) START_LABEL)) (append "What: ") (appendint what) (append " Extra: ") (appendint extra))) self self.ON_ERROR)
      (self.androidMediaPlayerWrapperListener.androidMediaPlayerWrapper.update PlayerListener.ERROR)
      (return True)))
  (defclass [java_inherited_overloads] AndroidMediaPlayerOnCompletionListener [MediaPlayerOnCompletionListener]
    (defn _java_defaults [self]
      (. (vars self) (setdefault "ON_COMPLETE" None))
      (. (vars self) (setdefault "androidMediaPlayerWrapperListener" None))
      None)
    (defn _init_fields [self]
      (setv self.ON_COMPLETE "onComplete()")
      (when (not-in "androidMediaPlayerWrapperListener" (vars self))
        (setv self.androidMediaPlayerWrapperListener None))
      None)
    (defn __init__ [self #^ AndroidMediaPlayerWrapperListener androidMediaPlayerWrapperListener]
      (__class__._java_defaults self)
      (. (super) (__init__))
      (__class__._init_fields self)
      (setv self.androidMediaPlayerWrapperListener androidMediaPlayerWrapperListener)
      None)
    (defn onCompletion [self #^ MediaPlayer mp]
      (import javax.microedition.media.PlayerListener [PlayerListener])
      (import android.media.MediaPlayer [MediaPlayer])
      (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
      (import org.allbinary.string.CommonStrings [CommonStrings])
      (setv logUtil (LogUtil.getInstance))
      (setv commonStrings (CommonStrings.getInstance))
      (logUtil.putF commonStrings.START self self.ON_COMPLETE)
      (self.androidMediaPlayerWrapperListener.androidMediaPlayerWrapper.update PlayerListener.END_OF_MEDIA)
      None))
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.commonStrings (CommonStrings.getInstance))
    (setv self.androidMediaPlayerWrapper AndroidMediaPlayerWrapper.NULL_ANDROID_MEDIA_PLAYER_WRAPPER)
    (setv self.mOnBufferingUpdateListener (java_new_inner self AndroidMediaPlayerWrapperListener.AndroidMediaPlayerOnBufferingUpdateListener self))
    (setv self.mOnPreparedListener (java_new_inner self AndroidMediaPlayerWrapperListener.AndroidMediaPlayerOnPreparedListener self))
    (setv self.mOnErrorListener (java_new_inner self AndroidMediaPlayerWrapperListener.AndroidMediaPlayerOnErrorListener self))
    (setv self.mOnCompletionListener (java_new_inner self AndroidMediaPlayerWrapperListener.AndroidMediaPlayerOnCompletionListener self))
    None)
  (defn __init__ [self #^ AndroidMediaPlayerWrapper androidMediaPlayerWrapper]
    (import android.media.MediaPlayer [MediaPlayer])
    (__class__._init_fields self)
    (try
      (self.logUtil.putF self.commonStrings.START self self.commonStrings.CONSTRUCTOR)
      (setv self.androidMediaPlayerWrapper androidMediaPlayerWrapper)
      (setv mediaPlayer (androidMediaPlayerWrapper.getMediaPlayer))
      (mediaPlayer.setOnCompletionListener self.mOnCompletionListener)
      (mediaPlayer.setOnBufferingUpdateListener self.mOnBufferingUpdateListener)
      (mediaPlayer.setOnPreparedListener self.mOnPreparedListener)
      (mediaPlayer.setOnErrorListener self.mOnErrorListener)
      (except [e Exception]
        (self.logUtil.put self.commonStrings.EXCEPTION self self.commonStrings.CONSTRUCTOR e)))
    None))

; from javax.microedition.media.PlayerListener import PlayerListener
; from android.media.MediaPlayer import MediaPlayer
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.string.CommonLabels import CommonLabels
; from org.allbinary.string.CommonStrings import CommonStrings
(import org.allbinary.media.audio.AndroidMediaPlayerWrapper [AndroidMediaPlayerWrapper])

