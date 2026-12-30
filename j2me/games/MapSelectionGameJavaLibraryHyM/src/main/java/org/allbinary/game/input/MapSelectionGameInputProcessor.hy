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
; package org.allbinary.game.input
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_new_inner])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_predicate])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import java.lang.JavaRuntimeStatic [java_bases])
(import org.allbinary.canvas.Processor [Processor])
(import org.allbinary.thread.ABRunnable [ABRunnable])
(import org.allbinary.game.input.GameInputProcessorInterface [GameInputProcessorInterface])
(import org.allbinary.game.input.PlayerGameInputCompositeInterface [PlayerGameInputCompositeInterface])
(defclass [java_inherited_overloads] MapSelectionGameInputProcessor [#* (java_bases Processor GameInputProcessorInterface PlayerGameInputCompositeInterface)]
  (defclass [java_inherited_overloads] MapSelectionRunnable [ABRunnable]
    (defn _java_defaults [self]
      (. (vars self) (setdefault "inputProcessor" None))
      None)
    (defn _init_fields [self]
      (when (not-in "inputProcessor" (vars self))
        (setv self.inputProcessor None))
      None)
    (defn __init__ [self #^ MapSelectionGameInputProcessor inputProcessor]
      (__class__._java_defaults self)
      (. (super) (__init__))
      (__class__._init_fields self)
      (setv self.inputProcessor inputProcessor)
      None)
    (defn run [self]
      (import org.allbinary.game.input.event.GameKeyEventHandler [GameKeyEventHandler])
      (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
      (import org.allbinary.string.CommonStrings [CommonStrings])
      (import org.allbinary.media.audio.SecondaryPlayerQueueFactory [SecondaryPlayerQueueFactory])
      (import org.allbinary.media.audio.SelectSound [SelectSound])
      (try
        (self.setRunning True)
        (. (SecondaryPlayerQueueFactory.getInstance) (add (SelectSound.getInstance)))
        (setv track (+ (. (self.inputProcessor.preGameSelectorPaintable.getPreGameSelectionForm) (getSelectedIndex)) 1))
        (setv wave (self.inputProcessor.raceTrackGeographicMapInterfaceFactoryInterface.getFirstWaveWithTrack track))
        (. (self.inputProcessor.gameCanvas.getLayerManager) (getGameInfo) (setCurrentLevel wave))
        (self.inputProcessor.gameCanvas.buildGameInit False)
        (. (GameKeyEventHandler.getInstance) (removeListener (self.inputProcessor.getPlayerGameInput)))
        (self.setRunning False)
        (except [e Exception]
          (self.setRunning False)
          (setv logUtil (LogUtil.getInstance))
          (setv commonStrings (CommonStrings.getInstance))
          (logUtil.put commonStrings.EXCEPTION self commonStrings.RUN e)))
      None))
  (defn _java_defaults [self]
    (. (vars self) (setdefault "logUtil" None))
    (. (vars self) (setdefault "gameCanvas" None))
    (. (vars self) (setdefault "raceTrackGeographicMapInterfaceFactoryInterface" None))
    (. (vars self) (setdefault "preGameSelectorPaintable" None))
    (. (vars self) (setdefault "inputTimeHelper" None))
    (. (vars self) (setdefault "playerGameInput" None))
    (. (vars self) (setdefault "lockedIndex" 0))
    (. (vars self) (setdefault "abRunnable" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.time.TimeDelayHelper [TimeDelayHelper])
    (setv self.logUtil (LogUtil.getInstance))
    (when (not-in "gameCanvas" (vars self))
      (setv self.gameCanvas None))
    (when (not-in "raceTrackGeographicMapInterfaceFactoryInterface" (vars self))
      (setv self.raceTrackGeographicMapInterfaceFactoryInterface None))
    (when (not-in "preGameSelectorPaintable" (vars self))
      (setv self.preGameSelectorPaintable None))
    (setv self.inputTimeHelper (TimeDelayHelper 650))
    (when (not-in "playerGameInput" (vars self))
      (setv self.playerGameInput None))
    (when (not-in "lockedIndex" (vars self))
      (setv self.lockedIndex 0))
    (setv self.abRunnable (java_new_inner self MapSelectionGameInputProcessor.MapSelectionRunnable self))
    None)
  (defn __init__ [self #^ AllBinaryGameCanvas gameCanvas #^ MultiLevelRaceTrackGeographicMapInterfaceFactoryInterface raceTrackGeographicMapInterfaceFactoryInterface #^ PreGameSelectorPaintable mapSelectorPaintable #^ int lockedIndex]
    (__class__._java_defaults self)
    (import org.allbinary.game.input.GameInputProcessorComposite [GameInputProcessorComposite])
    (import org.allbinary.game.displayable.canvas.AllBinaryGameCanvas [AllBinaryGameCanvas])
    (import org.allbinary.game.displayable.canvas.PreGameSelectorPaintable [PreGameSelectorPaintable])
    (import org.allbinary.media.graphics.geography.map.racetrack.MultiLevelRaceTrackGeographicMapInterfaceFactoryInterface [MultiLevelRaceTrackGeographicMapInterfaceFactoryInterface])
    (. (super) (__init__))
    (__class__._init_fields self)
    (setv self.gameCanvas gameCanvas)
    (setv self.raceTrackGeographicMapInterfaceFactoryInterface raceTrackGeographicMapInterfaceFactoryInterface)
    (setv self.preGameSelectorPaintable mapSelectorPaintable)
    (setv self.playerGameInput (GameInputProcessorComposite "Map Selection" self))
    (setv self.lockedIndex lockedIndex)
    None)
  (defn process [self]
    (. (self.getPlayerGameInput) (update))
    None)
  (defn onInput [self #^ BasicArrayList list_]
    (import javax.microedition.lcdui.Canvas [Canvas])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.logic.system.security.licensing.LockedFeatureNotificationUtil [LockedFeatureNotificationUtil])
    (import org.allbinary.logic.system.security.licensing.LockedUtil [LockedUtil])
    (import org.allbinary.game.input.event.GameKeyEventUtil [GameKeyEventUtil])
    (import org.allbinary.media.audio.SecondaryPlayerQueueFactory [SecondaryPlayerQueueFactory])
    (import org.allbinary.media.audio.SelectSound [SelectSound])
    (import org.allbinary.thread.ThreadObjectUtil [ThreadObjectUtil])
    (setv size (list_.size))
    (for [index (range 0 size)]
      (setv anyType (list_.get index))
      (setv key (GameKeyEventUtil.getKey anyType))
      (cond
        (or (= key Canvas.LEFT) (= key Canvas.RIGHT) (= key Canvas.UP) (= key Canvas.DOWN))
          (when (java_predicate self.inputTimeHelper "isTimeTNT")
            (. (SecondaryPlayerQueueFactory.getInstance) (add (SelectSound.getInstance)))
            (. (self.preGameSelectorPaintable.getPreGameSelectionForm) (processInputKey key))
            (break))
        (= key Canvas.KEY_NUM0)
          (do
            (setv selectedIndex (. (self.preGameSelectorPaintable.getPreGameSelectionForm) (getSelectedIndex)))
            (if (or (< selectedIndex self.lockedIndex) (not (java_predicate (LockedUtil.getInstance) "isLocked")))
              (do
                (when (not (java_predicate self.abRunnable "isRunning"))
                  (self.abRunnable.setRunning True)
                  (. (ThreadObjectUtil.getInstance) (processThread self.abRunnable)))
                (break))
              (. (LockedFeatureNotificationUtil.getInstance) (fire)))))
      (list_.clear))
    None)
  (defn processInput [self #^ AllBinaryLayerManager layerManager]
    (import org.allbinary.layer.AllBinaryLayerManager [AllBinaryLayerManager])
    None)
  (defn initInputProcessors [self]
    None)
  (defn getName [self]
    (return (str self)))
  (defn getPlayerGameInput [self]
    (return self.playerGameInput)))

; from javax.microedition.lcdui.Canvas import Canvas
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.logic.system.security.licensing.LockedFeatureNotificationUtil import LockedFeatureNotificationUtil
; from org.allbinary.logic.system.security.licensing.LockedUtil import LockedUtil
; from org.allbinary.game.displayable.canvas.AllBinaryGameCanvas import AllBinaryGameCanvas
; from org.allbinary.game.displayable.canvas.PreGameSelectorPaintable import PreGameSelectorPaintable
; from org.allbinary.game.input.event.GameKeyEventHandler import GameKeyEventHandler
; from org.allbinary.game.input.event.GameKeyEventUtil import GameKeyEventUtil
; from org.allbinary.layer.AllBinaryLayerManager import AllBinaryLayerManager
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.string.CommonStrings import CommonStrings
; from org.allbinary.media.audio.SecondaryPlayerQueueFactory import SecondaryPlayerQueueFactory
; from org.allbinary.media.audio.SelectSound import SelectSound
; from org.allbinary.media.graphics.geography.map.racetrack.MultiLevelRaceTrackGeographicMapInterfaceFactoryInterface import MultiLevelRaceTrackGeographicMapInterfaceFactoryInterface
; from org.allbinary.thread.ThreadObjectUtil import ThreadObjectUtil
; from org.allbinary.time.TimeDelayHelper import TimeDelayHelper

