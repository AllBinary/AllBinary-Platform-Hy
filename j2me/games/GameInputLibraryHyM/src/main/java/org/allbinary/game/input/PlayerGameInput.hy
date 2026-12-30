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
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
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
  (defn __init__ [self #^ BasicArrayList gameKeyEventList #^ BasicArrayList removalGameKeyEventList #^ int playerInputId]
    (__class__._java_defaults self)
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (. (super) (__init__ gameKeyEventList removalGameKeyEventList))
    (__class__._init_fields self)
    (setv self.playerInputId playerInputId)
    None)
  (defn onPressGameKeyEvent [self #^ GameKeyEvent gameKeyEvent]
    (import org.allbinary.game.input.event.GameKeyEvent [GameKeyEvent])
    (with [(java_monitor self.lockObject)]
      (self.add gameKeyEvent)
      (self.addForRemoval gameKeyEvent))
    None)
  (defn onDownGameKeyEvent [self #^ GameKeyEvent gameKeyEvent]
    (import org.allbinary.game.input.event.GameKeyEvent [GameKeyEvent])
    (with [(java_monitor self.lockObject)]
      (self.add gameKeyEvent))
    None)
  (defn onDownKeyEvent [self #^ GameKeyEvent gameKeyEvent]
    (import org.allbinary.game.input.event.GameKeyEvent [GameKeyEvent])
    (with [(java_monitor self.lockObject)]
      (self.add gameKeyEvent)
      (self.addForRemoval gameKeyEvent))
    None)
  (defn onDownKey [self #^ int gameKeyEvent]
    (import org.allbinary.logic.communication.log.PreLogUtil [PreLogUtil])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.string.CommonLabels [CommonLabels])
    (with [(java_monitor self.lockObject)]
      (PreLogUtil.put (str (. (StringMaker) (append (. (CommonLabels.getInstance) START_LABEL)) (append (str gameKeyEvent)))) self self.gameInputStrings.ON_DOWN_GAME_KEY))
    None)
  (defn onUpGameKeyEvent [self #^ GameKeyEvent gameKeyEvent]
    (import org.allbinary.game.input.event.GameKeyEvent [GameKeyEvent])
    (with [(java_monitor self.lockObject)]
      (self.addForRemoval gameKeyEvent))
    None)
  (defn onUpKeyEvent [self #^ int gameKeyEvent]
    (with [(java_monitor self.lockObject)]
      None)
    None)
  (defn onEvent [self #^ AllBinaryEventObject eventObject]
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

