; Generated Code Do Not Modify
; package org.allbinary.media.audio.music
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(defclass MusicManager []
  (defn _init_fields [self]
    (import org.allbinary.android.AndroidServicesUtil [AndroidServicesUtil])
    (import org.allbinary.data.resource.ResourceUtil [ResourceUtil])
    (import org.allbinary.media.audio.NoSound [NoSound])
    (import org.allbinary.string.CommonStateStrings [CommonStateStrings])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (import org.allbinary.time.GameTickTimeDelayHelperFactory [GameTickTimeDelayHelperFactory])
    (import org.allbinary.time.TimeDelayHelper [TimeDelayHelper])
    (import org.allbinary.util.BasicArrayListUtil [BasicArrayListUtil])
    (setv self.PLAY "Play ")
    (setv self.FOR " for: ")
    (setv self.commonStrings (CommonStrings.getInstance))
    (setv self.musicStrings (MusicStrings.getInstance))
    (setv self.commonStateStrings (CommonStateStrings.getInstance))
    (setv self.basicArrayListUtil (BasicArrayListUtil.getInstance))
    (setv self.resourceUtil (ResourceUtil.getInstance))
    (setv self.androidServicesUtil (AndroidServicesUtil.getInstance))
    (setv self.gameTickTimeDelayHelper (GameTickTimeDelayHelperFactory.getInstance))
    (setv self.timeDelayHelper (TimeDelayHelper 0))
    (setv self.timeDelayHelper2 (TimeDelayHelper 1200))
    (when (not-in "songList" (vars self))
      (setv self.songList None))
    (setv self.currentSongSound (NoSound.getInstance))
    (setv self.nextSongSound (NoSound.getInstance))
    (setv self.leftVolume 100)
    (setv self.rightVolume 100)
    (when (not-in "musicServiceClass" (vars self))
      (setv self.musicServiceClass None))
    (when (not-in "currentIntent" (vars self))
      (setv self.currentIntent None))
    None)
  (defn __init__ [self #^ type musicServiceClass #^ BasicArrayList songList]
    (import android.content.Intent [Intent])
    (import org.allbinary.logic.communication.log.PreLogUtil [PreLogUtil])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (__class__._init_fields self)
    (PreLogUtil.put (+ (if (is-not self.commonStateStrings.CONTEXT None) self.commonStateStrings.CONTEXT "null") (java_str (self.resourceUtil.getContext))) self self.commonStrings.CONSTRUCTOR)
    (setv self.musicServiceClass musicServiceClass)
    (setv self.currentIntent (Intent (self.resourceUtil.getContext) musicServiceClass))
    (setv self.songList songList)
    None)
  (defn nextSong [self #^ Sound nextSongSound #^ int leftVolume #^ int rightVolume]
    (import org.allbinary.media.audio.NoSound [NoSound])
    (import org.allbinary.media.audio.Sound [Sound])
    (when (is nextSongSound None)
      (setv nextSongSound (NoSound.getInstance)))
    (setv self.nextSongSound nextSongSound)
    (setv self.leftVolume leftVolume)
    (setv self.rightVolume rightVolume)
    (self.reset)
    None)
  (defn reset [self]
    (setv self.timeDelayHelper.delay 0)
    None)
  (defn process [self]
    (when (= (self.songList.size) 0)
      (return))
    (when (self.timeDelayHelper.isTime self.gameTickTimeDelayHelper.startTime)
      (self.startNewSong)
      (return))
    (when (self.timeDelayHelper2.isTime self.gameTickTimeDelayHelper.startTime)
      (if (self.androidServicesUtil.isServiceRunning (. (__import__ "java.lang.JavaRuntimeStatic" :fromlist ["java_class_name"]) (java_class_name self.musicServiceClass)))
        None
        (self.startNewSong)))
    None)
  (defn show [self]
    (import org.allbinary.logic.communication.log.PreLogUtil [PreLogUtil])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.media.audio.Sound [Sound])
    (setv index (self.songList.size))
    (while (>= (setx index (if (> index (- 1073741823)) (- index 1) (if (!= index (- 2147483648)) (- index 1) 2147483647))) 0)
      (setv sound (self.songList.get index))
      (setv duration (int (sound.getDuration)))
      (PreLogUtil.put (str (. (StringMaker) (append self.PLAY) (append (sound.getResource)) (append self.FOR) (appendlong duration))) self self.commonStrings.PROCESS))
    None)
  (defn startNewSong [self]
    (import org.allbinary.logic.communication.log.PreLogUtil [PreLogUtil])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (import org.allbinary.media.audio.NoSound [NoSound])
    (import org.allbinary.media.audio.Sound [Sound])
    (try
      (. (self.resourceUtil.getContext) (stopService self.currentIntent))
      (if (is self.nextSongSound (NoSound.getInstance))
        (setv self.currentSongSound (self.basicArrayListUtil.getRandom self.songList))
        (do
          (setv self.currentSongSound self.nextSongSound)
          (setv self.nextSongSound (NoSound.getInstance))))
      (setv duration (int (self.currentSongSound.getDuration)))
      (PreLogUtil.put (str (. (StringMaker) (append self.PLAY) (append (self.currentSongSound.getResource)) (append self.FOR) (appendlong duration))) self self.commonStrings.PROCESS)
      (setv self.timeDelayHelper.delay (if (and (<= (setx _jw duration) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))
      (self.currentIntent.putExtra self.musicStrings.SONG_EXTRA (int (self.resourceUtil.getResourceId (self.currentSongSound.getResource))))
      (self.currentIntent.putExtra self.musicStrings.LEFT_VOLUME self.leftVolume)
      (self.currentIntent.putExtra self.musicStrings.RIGHT_VOLUME self.rightVolume)
      (. (self.resourceUtil.getContext) (startService self.currentIntent))
      (except [e Exception]
        (setv resource (. (StringUtil.getInstance) EMPTY_STRING))
        (when (is-not self.currentSongSound None)
          (setv resource (self.currentSongSound.getResource)))
        (PreLogUtil.putOE (+ (if (is-not self.commonStrings.EXCEPTION_LABEL None) self.commonStrings.EXCEPTION_LABEL "null") (if (is-not resource None) resource "null")) self self.commonStrings.PROCESS e)))
    None)
  (defn stop [self]
    (. (self.resourceUtil.getContext) (stopService self.currentIntent))
    None)
  (defn [staticmethod] pause [#^ Activity activity #^ type musicServiceClass]
    (import android.app.Activity [Activity])
    (import android.content.Context [Context])
    (import android.content.Intent [Intent])
    (import org.allbinary.string.CommonStateStrings [CommonStateStrings])
    (setv commonStateStrings (CommonStateStrings.getInstance))
    (setv musicPauseIntent (Intent activity musicServiceClass))
    (musicPauseIntent.putExtra commonStateStrings.ON_START_COMMAND 1)
    (activity.startService musicPauseIntent)
    None)
  (defn [staticmethod] resume [#^ Activity activity #^ type musicServiceClass]
    (import android.app.Activity [Activity])
    (import android.content.Intent [Intent])
    (import org.allbinary.android.AndroidServicesUtil [AndroidServicesUtil])
    (import org.allbinary.string.CommonStateStrings [CommonStateStrings])
    (when (. (AndroidServicesUtil.getInstance) (isServiceRunning (. (__import__ "java.lang.JavaRuntimeStatic" :fromlist ["java_class_name"]) (java_class_name musicServiceClass))))
      (setv commonStateStrings (CommonStateStrings.getInstance))
      (setv musicResumeIntent (Intent activity musicServiceClass))
      (musicResumeIntent.putExtra commonStateStrings.ON_START_COMMAND 2)
      (activity.startService musicResumeIntent))
    None))

; from android.app.Activity import Activity
; from android.content.Context import Context
; from android.content.Intent import Intent
; from org.allbinary.android.AndroidServicesUtil import AndroidServicesUtil
; from org.allbinary.data.resource.ResourceUtil import ResourceUtil
; from org.allbinary.logic.communication.log.PreLogUtil import PreLogUtil
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.logic.string.StringUtil import StringUtil
; from org.allbinary.media.audio.NoSound import NoSound
; from org.allbinary.media.audio.Sound import Sound
; from org.allbinary.string.CommonStateStrings import CommonStateStrings
; from org.allbinary.string.CommonStrings import CommonStrings
; from org.allbinary.time.GameTickTimeDelayHelper import GameTickTimeDelayHelper
; from org.allbinary.time.GameTickTimeDelayHelperFactory import GameTickTimeDelayHelperFactory
; from org.allbinary.time.TimeDelayHelper import TimeDelayHelper
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListUtil import BasicArrayListUtil
(import org.allbinary.media.audio.music.MusicStrings [MusicStrings])

