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
(import threading)
(defclass GameInput []
  (setv _lock (threading.RLock))
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.commonStrings (CommonStrings.getInstance))
    (when (not-in "gameKeyEventList" (vars self))
      (setv self.gameKeyEventList None))
    (when (not-in "removalGameKeyEventList" (vars self))
      (setv self.removalGameKeyEventList None))
    (when (not-in "isRemoveDuplicateKeyPresses" (vars self))
      (setv self.isRemoveDuplicateKeyPresses False))
    None)
  (defn __init__ [self gameKeyEventList removalGameKeyEventList]
    (import org.allbinary.game.configuration.feature.Features [Features])
    (import org.allbinary.game.configuration.feature.InputFeatureFactory [InputFeatureFactory])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (__class__._init_fields self)
    (setv self.gameKeyEventList gameKeyEventList)
    (setv self.removalGameKeyEventList removalGameKeyEventList)
    (setv self.isRemoveDuplicateKeyPresses (. (Features.getInstance) (isFeature (. (InputFeatureFactory.getInstance) REMOVE_DUPLICATE_KEY_PRESSES))))
    None)
  (defn add [self gameKeyEvent]
    (with [self._lock]
      (return ((. (get __class__.__dict__ "_add_unlocked") (__get__ self __class__)) gameKeyEvent)))
    None)
  (defn _add_unlocked [self gameKeyEvent]
    (import org.allbinary.game.input.event.GameKeyEvent [GameKeyEvent])
    (when (and self.isRemoveDuplicateKeyPresses (self.gameKeyEventList.contains gameKeyEvent))
      (return))
    (if (is-not gameKeyEvent None)
      (self.gameKeyEventList.add gameKeyEvent)
      (self.logUtil.putF "Danger Passed Null GameKeyEvent" self self.commonStrings.ADD))
    None)
  (defn addForRemoval [self gameKeyEvent]
    (with [self._lock]
      (return ((. (get __class__.__dict__ "_addForRemoval_unlocked") (__get__ self __class__)) gameKeyEvent)))
    None)
  (defn _addForRemoval_unlocked [self gameKeyEvent]
    (import org.allbinary.game.input.event.GameKeyEvent [GameKeyEvent])
    (self.removalGameKeyEventList.add gameKeyEvent)
    None)
  (defn isForRemoval [self gameKeyEvent]
    (with [self._lock]
      (return ((. (get __class__.__dict__ "_isForRemoval_unlocked") (__get__ self __class__)) gameKeyEvent)))
    None)
  (defn _isForRemoval_unlocked [self gameKeyEvent]
    (import org.allbinary.game.input.event.GameKeyEvent [GameKeyEvent])
    (return (self.removalGameKeyEventList.contains gameKeyEvent)))
  (defn clear [self]
    (with [self._lock]
      (return ((. (get __class__.__dict__ "_clear_unlocked") (__get__ self __class__)))))
    None)
  (defn _clear_unlocked [self]
    (self.gameKeyEventList.clear)
    None)
  (defn removeNonAIInputGameKeyEvents [self]
    (with [self._lock]
      (return ((. (get __class__.__dict__ "_removeNonAIInputGameKeyEvents_unlocked") (__get__ self __class__)))))
    None)
  (defn _removeNonAIInputGameKeyEvents_unlocked [self]
    (import org.allbinary.game.input.event.GameKeyEvent [GameKeyEvent])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (setv list_ self.gameKeyEventList)
    (setv gameKeyEvent None)
    (setv index (list_.size))
    (while (>= (setx index (- index 1)) 0)
      (setv gameKeyEvent (get list_.objectArray index))
      (when (!= (gameKeyEvent.getSourceId) 1)
        (list_.removeAt index)))
    None)
  (defn update [self]
    (with [self._lock]
      (return ((. (get __class__.__dict__ "_update_unlocked") (__get__ self __class__)))))
    None)
  (defn _update_unlocked [self]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (setv removeList self.removalGameKeyEventList)
    (setv list_ self.gameKeyEventList)
    (setv size (removeList.size))
    (for [index (range 0 size)]
      (setv anyType (get removeList.objectArray index))
      (setv index2 (list_.size))
      (while (>= (setx index2 (- index2 1)) 0)
        (when (= (get list_.objectArray index2) anyType)
          (list_.removeAt index2))))
    (removeList.clear)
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
; from org.allbinary.util.BasicArrayList import BasicArrayList

