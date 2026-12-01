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
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import threading)
(import java.lang.JavaRuntimeStatic [java_bases])
(import org.allbinary.game.input.event.GameKeyEventListenerInterface [GameKeyEventListenerInterface])
(import org.allbinary.game.input.GameInput [GameInput])
(defclass [java_inherited_overloads] PlayerGameInput [#* (java_bases GameInput GameKeyEventListenerInterface)]
  (setv _lock (threading.RLock))
  (defn _java_defaults [self]
    (. (vars self) (setdefault "gameInputStrings" None))
    (. (vars self) (setdefault "playerInputId" 0))
    None)
  (defn _init_fields [self]
    (setv self.gameInputStrings (GameInputStrings.getInstance))
    (when (not-in "playerInputId" (vars self))
      (setv self.playerInputId 0))
    None)
  (defn __init__ [self gameKeyEventList removalGameKeyEventList playerInputId]
    (__class__._java_defaults self)
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (. (super) (__init__ gameKeyEventList removalGameKeyEventList))
    (__class__._init_fields self)
    (setv self.playerInputId playerInputId)
    None)
  (defn onPressGameKeyEvent [self gameKeyEvent]
    (with [self._lock]
      (return ((. (get __class__.__dict__ "_onPressGameKeyEvent_unlocked") (__get__ self __class__)) gameKeyEvent)))
    None)
  (defn _onPressGameKeyEvent_unlocked [self gameKeyEvent]
    (import org.allbinary.game.input.event.GameKeyEvent [GameKeyEvent])
    (self.add gameKeyEvent)
    (self.addForRemoval gameKeyEvent)
    None)
  (defn onDownGameKeyEvent [self gameKeyEvent]
    (with [self._lock]
      (return ((. (get __class__.__dict__ "_onDownGameKeyEvent_unlocked") (__get__ self __class__)) gameKeyEvent)))
    None)
  (defn _onDownGameKeyEvent_unlocked [self gameKeyEvent]
    (import org.allbinary.game.input.event.GameKeyEvent [GameKeyEvent])
    (self.add gameKeyEvent)
    None)
  (defn onDownKeyEvent [self gameKeyEvent]
    (with [self._lock]
      (return ((. (get __class__.__dict__ "_onDownKeyEvent_unlocked") (__get__ self __class__)) gameKeyEvent)))
    None)
  (defn _onDownKeyEvent_unlocked [self gameKeyEvent]
    (import org.allbinary.game.input.event.GameKeyEvent [GameKeyEvent])
    (self.add gameKeyEvent)
    (self.addForRemoval gameKeyEvent)
    None)
  (defn onDownKey [self gameKeyEvent]
    (with [self._lock]
      (return ((. (get __class__.__dict__ "_onDownKey_unlocked") (__get__ self __class__)) gameKeyEvent)))
    None)
  (defn _onDownKey_unlocked [self gameKeyEvent]
    (import org.allbinary.logic.communication.log.PreLogUtil [PreLogUtil])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.string.CommonLabels [CommonLabels])
    (PreLogUtil.put (str (. (StringMaker) (append (. (CommonLabels.getInstance) START_LABEL)) (append (str gameKeyEvent)))) self self.gameInputStrings.ON_DOWN_GAME_KEY)
    None)
  (defn onUpGameKeyEvent [self gameKeyEvent]
    (with [self._lock]
      (return ((. (get __class__.__dict__ "_onUpGameKeyEvent_unlocked") (__get__ self __class__)) gameKeyEvent)))
    None)
  (defn _onUpGameKeyEvent_unlocked [self gameKeyEvent]
    (import org.allbinary.game.input.event.GameKeyEvent [GameKeyEvent])
    (self.addForRemoval gameKeyEvent)
    None)
  (defn onUpKeyEvent [self gameKeyEvent]
    (with [self._lock]
      (return ((. (get __class__.__dict__ "_onUpKeyEvent_unlocked") (__get__ self __class__)) gameKeyEvent)))
    None)
  (defn _onUpKeyEvent_unlocked [self gameKeyEvent]
    None)
  (defn onEvent [self eventObject]
    (import org.allbinary.logic.communication.log.ForcedLogUtil [ForcedLogUtil])
    (import org.allbinary.logic.util.event.AllBinaryEventObject [AllBinaryEventObject])
    (import org.allbinary.logic.util.event.EventStrings [EventStrings])
    (ForcedLogUtil.log (. (EventStrings.getInstance) PERFORMANCE_MESSAGE) self)
    None)
  (defn getPlayerInputId [self]
    (return self.playerInputId)))

; from org.allbinary.game.input.event.GameKeyEvent import GameKeyEvent
; from org.allbinary.logic.communication.log.ForcedLogUtil import ForcedLogUtil
; from org.allbinary.logic.communication.log.PreLogUtil import PreLogUtil
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.logic.util.event.AllBinaryEventObject import AllBinaryEventObject
; from org.allbinary.logic.util.event.EventStrings import EventStrings
; from org.allbinary.string.CommonLabels import CommonLabels
; from org.allbinary.util.BasicArrayList import BasicArrayList
(import org.allbinary.game.input.GameInputStrings [GameInputStrings])

