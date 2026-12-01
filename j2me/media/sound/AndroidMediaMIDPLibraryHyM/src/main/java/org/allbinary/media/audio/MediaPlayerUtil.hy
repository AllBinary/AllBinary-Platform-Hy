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
(import time)
(import java.lang.JavaRuntimeStatic [java_predicate])
(import threading)
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass MediaPlayerUtil []
  (setv #^ MediaPlayerUtil instance None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn [staticmethod] getInstance []
    (return MediaPlayerUtil.instance))
  (defn waitForMediaPlayer [self mediaPlayer]
    (import android.media.MediaPlayer [MediaPlayer])
    (setv MESSAGE "Not Stopped Waiting")
    (setv METHOD_NAME "wait")
    (setv index 0)
    (while (and (java_predicate mediaPlayer "isPlaying") (< index 50))
      (self.logUtil.putF MESSAGE self METHOD_NAME)
      (time.sleep (/ 100 1000))
      (+= index 1))
    None))

; from android.media.MediaPlayer import MediaPlayer
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
(defn _MediaPlayerUtil_instance []
  (return (MediaPlayerUtil)))

(lazy_static MediaPlayerUtil "instance" _MediaPlayerUtil_instance)

