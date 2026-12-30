; Generated Code Do Not Modify
; package org.allbinary.media.audio.music
(import __future__ [annotations])
(import time)
(import java.lang.JavaRuntimeStatic [java_new_inner])
(import java.lang.JavaRuntimeStatic [java_predicate])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import threading)
(import javax.microedition.media.PlayerListener [PlayerListener])
(defclass MusicManager []
  (defclass MusicManagerPlayerListener [PlayerListener]
    (defn _init_fields [self]
      (when (not-in "musicManager" (vars self))
        (setv self.musicManager None))
      None)
    (defn __init__ [self #^ MusicManager musicManager]
      (__class__._init_fields self)
      (setv self.musicManager musicManager)
      None)
    (defn playerUpdate [self #^ Player player #^ str event #^ object eventData]
      (import javax.microedition.media.Player [Player])
      (import org.allbinary.logic.communication.log.PreLogUtil [PreLogUtil])
      (PreLogUtil.put event self self.musicManager.commonStrings.PROCESS)
      (when (or (= event PlayerListener.END_OF_MEDIA) (= event PlayerListener.STOPPED) (= event PlayerListener.CLOSED))
        (self.musicManager.reset))
      None))
  (defn _init_fields [self]
    (import org.allbinary.media.audio.NoSound [NoSound])
    (import org.allbinary.media.audio.PlayerStateUtil [PlayerStateUtil])
    (import org.allbinary.string.CommonLabels [CommonLabels])
    (import org.allbinary.string.CommonSeps [CommonSeps])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (import org.allbinary.time.GameTickTimeDelayHelperFactory [GameTickTimeDelayHelperFactory])
    (import org.allbinary.time.TimeDelayHelper [TimeDelayHelper])
    (import org.allbinary.util.BasicArrayListUtil [BasicArrayListUtil])
    (setv self.commonStrings (CommonStrings.getInstance))
    (setv self.commonSeps (CommonSeps.getInstance))
    (setv self.basicArrayListUtil (BasicArrayListUtil.getInstance))
    (setv self.gameTickTimeDelayHelper (GameTickTimeDelayHelperFactory.getInstance))
    (setv self.playerStateUtil (PlayerStateUtil.getInstance))
    (setv self.timeDelayHelper (TimeDelayHelper 0))
    (setv self.playerListener (java_new_inner self MusicManager.MusicManagerPlayerListener self))
    (setv self.PLAY "Play ")
    (setv self.SONG " for: ")
    (setv self.NEXT_SONG (+ (java_str (. (CommonLabels.getInstance) NEXT)) " Song: "))
    (setv self.STOPPING "Stopping Current Song: ")
    (setv self.ENDING "Ending Current Song: ")
    (setv self.WAITING_FOR_MEDIA_TO_END "Waiting for media to end")
    (setv self.ALREADY_PLAYING "Already Playing: ")
    (setv self.ALREADY_ENDED "Last Song already ended: ")
    (when (not-in "songList" (vars self))
      (setv self.songList None))
    (setv self.currentSongSound (NoSound.getInstance))
    (setv self.nextSongSound (NoSound.getInstance))
    (when (not-in "reset_field" (vars self))
      (setv self.reset_field False))
    (when (not-in "noDuration" (vars self))
      (setv self.noDuration False))
    (setv self.stopped True)
    None)
  (defn __init__ [self #^ type musicServiceClass #^ BasicArrayList songList]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (__class__._init_fields self)
    (setv self.songList songList)
    None)
  (defn startNewSong [self]
    (import org.allbinary.media.audio.NoSound [NoSound])
    (import org.allbinary.media.audio.Sound [Sound])
    (when (is self.nextSongSound (NoSound.getInstance))
      (setv randomSongSound (self.basicArrayListUtil.getRandom self.songList))
      (self.nextSong randomSongSound 0 0))
    (self.process)
    None)
  (defn nextSong [self #^ Sound nextSongSound #^ int leftVolume #^ int rightVolume]
    (import org.allbinary.logic.communication.log.PreLogUtil [PreLogUtil])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.media.audio.Sound [Sound])
    (PreLogUtil.put (str (. (StringMaker) (append self.NEXT_SONG) (append (nextSongSound.getResource)))) self self.commonStrings.PROCESS)
    (setv self.nextSongSound nextSongSound)
    (self.reset)
    (setv self.stopped False)
    None)
  (defn reset [self]
    (setv self.reset_field True)
    None)
  (defn process [self]
    (import javax.microedition.media.Player [Player])
    (import org.allbinary.AvianUtil [AvianUtil])
    (import org.allbinary.logic.communication.log.PreLogUtil [PreLogUtil])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (import org.allbinary.media.audio.NoSound [NoSound])
    (import org.allbinary.media.audio.Sound [Sound])
    (import org.allbinary.util.BasicArrayListUtil [BasicArrayListUtil])
    (try
      (when self.stopped
        (return))
      (when (= (self.songList.size) 0)
        (return))
      (when (or (and (self.timeDelayHelper.isTime self.gameTickTimeDelayHelper.startTime) (not self.noDuration)) self.reset_field)
        (setv self.reset_field False)
        (setv self.noDuration False)
        (setv endingCurrentSongSound self.currentSongSound)
        (setv nextSongSound self.nextSongSound)
        (setv self.nextSongSound (NoSound.getInstance))
        (if (is nextSongSound (NoSound.getInstance))
          (setv self.currentSongSound (. (BasicArrayListUtil.getInstance) (getRandom self.songList)))
          (setv self.currentSongSound nextSongSound))
        (setv startingCurrentSongSound self.currentSongSound)
        (setv duration (int (self.currentSongSound.getDuration)))
        (setv self.timeDelayHelper.delay (if (and (<= (setx _jw duration) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))
        (when (<= duration 0)
          (setv NO_DURATION_FOR "No Duration for: ")
          (PreLogUtil.put (str (. (StringMaker) (append NO_DURATION_FOR) (append (self.currentSongSound.getResource)))) self self.commonStrings.PROCESS)
          (. (self.currentSongSound.getPlayerP) (addPlayerListener self.playerListener))
          (setv self.noDuration True))
        (if (is-not endingCurrentSongSound (NoSound.getInstance))
          (if (and (is endingCurrentSongSound startingCurrentSongSound) (= (. (endingCurrentSongSound.getPlayerP) (getState)) Player.STARTED))
            (do
              (PreLogUtil.put (str (. (StringMaker) (append self.ALREADY_PLAYING) (append (endingCurrentSongSound.getResource)))) self self.commonStrings.PROCESS)
              (PreLogUtil.put (str (. (StringMaker) (append self.STOPPING) (append (endingCurrentSongSound.getResource)) (append self.SONG) (appendlong duration))) self self.commonStrings.PROCESS)
              (. (endingCurrentSongSound.getPlayerP) (stop))
              (self.waitForStateChange endingCurrentSongSound startingCurrentSongSound))
            (if (= (. (endingCurrentSongSound.getPlayerP) (getState)) Player.STARTED)
              (do
                (PreLogUtil.put (str (. (StringMaker) (append self.STOPPING) (append (endingCurrentSongSound.getResource)) (append self.SONG) (appendlong duration))) self self.commonStrings.PROCESS)
                (. (endingCurrentSongSound.getPlayerP) (stop))
                (self.waitForStateChange endingCurrentSongSound startingCurrentSongSound))
              (do
                (PreLogUtil.put (str (. (StringMaker) (append self.ALREADY_ENDED) (append self.PLAY) (append (startingCurrentSongSound.getResource)))) self self.commonStrings.PROCESS)
                (when (java_predicate AvianUtil "isAvian")
                  (. (endingCurrentSongSound.getPlayerP) (stop))
                  (. (startingCurrentSongSound.getPlayerP) (stop)))
                (. (startingCurrentSongSound.getPlayerP) (start)))))
          (do
            (PreLogUtil.put (str (. (StringMaker) (append self.PLAY) (append (self.currentSongSound.getResource)) (append self.SONG) (appendlong duration))) self self.commonStrings.PROCESS)
            (. (self.currentSongSound.getPlayerP) (start)))))
      (except [e Exception]
        (setv resource (. (StringUtil.getInstance) EMPTY_STRING))
        (when (is-not self.currentSongSound (NoSound.getInstance))
          (setv resource (self.currentSongSound.getResource)))
        (PreLogUtil.putOE (+ (if (is-not self.commonStrings.EXCEPTION_LABEL None) self.commonStrings.EXCEPTION_LABEL "null") (if (is-not resource None) resource "null")) self self.commonStrings.PROCESS e)))
    None)
  (defn waitForStateChange [self #^ Sound endingCurrentSongSound #^ Sound startingCurrentSongSound]
    (import javax.microedition.media.Player [Player])
    (import org.allbinary.logic.communication.log.PreLogUtil [PreLogUtil])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.media.audio.Sound [Sound])
    (while (= (. (endingCurrentSongSound.getPlayerP) (getState)) Player.STARTED)
      (PreLogUtil.put self.WAITING_FOR_MEDIA_TO_END self self.commonStrings.PROCESS)
      (time.sleep (/ 100 1000)))
    (PreLogUtil.put (str (. (StringMaker) (append (self.playerStateUtil.convert (. (endingCurrentSongSound.getPlayerP) (getState)))) (append self.commonSeps.SPACE) (append self.PLAY) (append (startingCurrentSongSound.getResource)))) self self.commonStrings.PROCESS)
    (. (startingCurrentSongSound.getPlayerP) (start))
    None)
  (defn stop [self]
    (import org.allbinary.logic.communication.log.PreLogUtil [PreLogUtil])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (import org.allbinary.media.audio.NoSound [NoSound])
    (import org.allbinary.media.audio.Sound [Sound])
    (try
      (setv currentSongSound self.currentSongSound)
      (when (is-not currentSongSound (NoSound.getInstance))
        (setv self.stopped True)
        (PreLogUtil.put (str (. (StringMaker) (append self.ENDING) (append (currentSongSound.getResource)))) self self.commonStrings.PROCESS)
        (. (currentSongSound.getPlayerP) (stop)))
      (self.timeDelayHelper.setStartTime 0)
      (PreLogUtil.put (str (. (StringMaker) (append self.commonStrings.END) (append (. (StringUtil.getInstance) (toString currentSongSound))))) self self.commonStrings.END)
      (except [e Exception]
        (setv resource (. (StringUtil.getInstance) EMPTY_STRING))
        (when (is-not self.currentSongSound (NoSound.getInstance))
          (setv resource (self.currentSongSound.getResource)))
        (PreLogUtil.putOE (+ (if (is-not self.commonStrings.EXCEPTION_LABEL None) self.commonStrings.EXCEPTION_LABEL "null") (if (is-not resource None) resource "null")) self self.commonStrings.END e)))
    None))

; from org.allbinary.thread.ARunnable import ARunnable
; from javax.microedition.media.Player import Player
; from org.allbinary.AvianUtil import AvianUtil
; from org.allbinary.logic.communication.log.PreLogUtil import PreLogUtil
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.logic.string.StringUtil import StringUtil
; from org.allbinary.media.audio.NoSound import NoSound
; from org.allbinary.media.audio.PlayerStateUtil import PlayerStateUtil
; from org.allbinary.media.audio.Sound import Sound
; from org.allbinary.string.CommonLabels import CommonLabels
; from org.allbinary.string.CommonSeps import CommonSeps
; from org.allbinary.string.CommonStrings import CommonStrings
; from org.allbinary.time.GameTickTimeDelayHelper import GameTickTimeDelayHelper
; from org.allbinary.time.GameTickTimeDelayHelperFactory import GameTickTimeDelayHelperFactory
; from org.allbinary.time.TimeDelayHelper import TimeDelayHelper
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListUtil import BasicArrayListUtil

