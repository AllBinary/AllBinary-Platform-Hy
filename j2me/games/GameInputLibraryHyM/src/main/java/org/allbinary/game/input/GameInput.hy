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
(import java.lang.JavaMonitor [java_monitor java_wait])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import threading)
(defclass GameInput []
  (setv _lock (threading.RLock))
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (import org.allbinary.thread.SynchObject [SynchObject])
    (setv self.lockObject (SynchObject))
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.commonStrings (CommonStrings.getInstance))
    (when (not-in "gameKeyEventList" (vars self))
      (setv self.gameKeyEventList None))
    (when (not-in "removalGameKeyEventList" (vars self))
      (setv self.removalGameKeyEventList None))
    (when (not-in "isRemoveDuplicateKeyPresses" (vars self))
      (setv self.isRemoveDuplicateKeyPresses False))
    None)
  (defn __init__ [self #^ BasicArrayList gameKeyEventList #^ BasicArrayList removalGameKeyEventList]
    (import org.allbinary.game.configuration.feature.Features [Features])
    (import org.allbinary.game.configuration.feature.InputFeatureFactory [InputFeatureFactory])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (__class__._init_fields self)
    (setv self.gameKeyEventList gameKeyEventList)
    (setv self.removalGameKeyEventList removalGameKeyEventList)
    (setv self.isRemoveDuplicateKeyPresses (. (Features.getInstance) (isFeature (. (InputFeatureFactory.getInstance) REMOVE_DUPLICATE_KEY_PRESSES))))
    None)
  (defn add [self #^ GameKeyEvent gameKeyEvent]
    (import org.allbinary.game.input.event.GameKeyEvent [GameKeyEvent])
    (with [(java_monitor self.lockObject)]
      (when (and self.isRemoveDuplicateKeyPresses (self.gameKeyEventList.contains gameKeyEvent))
        (return))
      (if (is-not gameKeyEvent None)
        (self.gameKeyEventList.add gameKeyEvent)
        (self.logUtil.putF "Danger Passed Null GameKeyEvent" self self.commonStrings.ADD)))
    None)
  (defn addForRemoval [self #^ GameKeyEvent gameKeyEvent]
    (import org.allbinary.game.input.event.GameKeyEvent [GameKeyEvent])
    (with [(java_monitor self.lockObject)]
      (self.removalGameKeyEventList.add gameKeyEvent))
    None)
  (defn isForRemoval [self #^ GameKeyEvent gameKeyEvent]
    (import org.allbinary.game.input.event.GameKeyEvent [GameKeyEvent])
    (with [(java_monitor self.lockObject)]
      (return (self.removalGameKeyEventList.contains gameKeyEvent)))
    None)
  (defn clear [self]
    (with [(java_monitor self.lockObject)]
      (self.gameKeyEventList.clear))
    None)
  (defn removeNonAIInputGameKeyEvents [self]
    (import org.allbinary.game.input.event.GameKeyEvent [GameKeyEvent])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (with [(java_monitor self.lockObject)]
      (setv list_ self.gameKeyEventList)
      (setv gameKeyEvent None)
      (setv index (list_.size))
      (while (>= (setx index (if (> index (- 1073741823)) (- index 1) (if (!= index (- 2147483648)) (- index 1) 2147483647))) 0)
        (setv gameKeyEvent (get list_.objectArray index))
        (when (!= (gameKeyEvent.getSourceId) 1)
          (list_.removeAt index))))
    None)
  (defn update [self]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (with [(java_monitor self.lockObject)]
      (setv removeList self.removalGameKeyEventList)
      (setv list_ self.gameKeyEventList)
      (setv size (removeList.size))
      (for [index (range 0 size)]
        (setv anyType (get removeList.objectArray index))
        (setv index2 (list_.size))
        (while (>= (setx index2 (if (> index2 (- 1073741823)) (- index2 1) (if (!= index2 (- 2147483648)) (- index2 1) 2147483647))) 0)
          (when (is (get list_.objectArray index2) anyType)
            (list_.removeAt index2))))
      (removeList.clear))
    None)
  (defn getRemovalGameKeyEventList [self]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (return self.removalGameKeyEventList))
  (defn getGameKeyEventList [self]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (return self.gameKeyEventList)))

; from org.allbinary.game.configuration.feature.Features import Features
; from org.allbinary.game.configuration.feature.InputFeatureFactory import InputFeatureFactory
; from org.allbinary.game.input.event.GameKeyEvent import GameKeyEvent
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.string.CommonStrings import CommonStrings
; from org.allbinary.thread.SynchObject import SynchObject
; from org.allbinary.util.BasicArrayList import BasicArrayList

