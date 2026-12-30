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
; package org.allbinary.game.input.motion.action
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_bases])
(import org.allbinary.game.input.CompleteMotionGestureInputEvent [CompleteMotionGestureInputEvent])
(import org.allbinary.game.input.GameKeyEventSourceInterface [GameKeyEventSourceInterface])
(defclass [java_inherited_overloads] GameKeyCompleteMotionGestureInputEvent [#* (java_bases CompleteMotionGestureInputEvent GameKeyEventSourceInterface)]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "gameKeyEventFactory" None))
    (. (vars self) (setdefault "SOURCE_ID" 0))
    (. (vars self) (setdefault "gameKey" None))
    (. (vars self) (setdefault "gameKeyEvent" None))
    (. (vars self) (setdefault "inputToGameKeyMapping" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.game.input.GameKey [GameKey])
    (import org.allbinary.game.input.event.GameKeyEvent [GameKeyEvent])
    (import org.allbinary.game.input.event.GameKeyEventFactory [GameKeyEventFactory])
    (setv self.gameKeyEventFactory (GameKeyEventFactory.getInstance))
    (setv self.SOURCE_ID self.gameKeyEventFactory.MOTION_GESTURE_SOURCE_ID)
    (setv self.gameKey GameKey.NULL_GAME_KEY)
    (setv self.gameKeyEvent GameKeyEvent.NONE)
    (when (not-in "inputToGameKeyMapping" (vars self))
      (setv self.inputToGameKeyMapping None))
    None)
  (defn __init__ [self #^ str name #^ MotionGestureInput motionGestureInput #^ InputToGameKeyMapping inputToGameKeyMapping]
    (__class__._java_defaults self)
    (import org.allbinary.game.input.motion.action.GameKeyCompleteMotionGestureInputEventFactory [GameKeyCompleteMotionGestureInputEventFactory])
    (import org.allbinary.game.input.mapping.InputToGameKeyMapping [InputToGameKeyMapping])
    (import org.allbinary.input.motion.gesture.MotionGestureInput [MotionGestureInput])
    (. (super) (__init__ name motionGestureInput))
    (__class__._init_fields self)
    (setv self.inputToGameKeyMapping inputToGameKeyMapping)
    (. (GameKeyCompleteMotionGestureInputEventFactory.getInstance) (add self))
    (self.update)
    None)
  (defn getSourceId [self]
    (return self.SOURCE_ID))
  (defn update [self]
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (try
      (self.setGameKey (self.inputToGameKeyMapping.getInstance (. (self.getMotionGestureInput) (getId))))
      (self.setGameKeyEvent (self.gameKeyEventFactory.getInstanceForInput self (self.getGameKey)))
      (except [e Exception]
        (setv commonStrings (CommonStrings.getInstance))
        (self.logUtil.put commonStrings.EXCEPTION self commonStrings.UPDATE e)))
    None)
  (defn setGameKeyEvent [self #^ GameKeyEvent gameKeyEvent]
    (import org.allbinary.game.input.event.GameKeyEvent [GameKeyEvent])
    (setv self.gameKeyEvent gameKeyEvent)
    None)
  (defn getGameKeyEvent [self]
    (import org.allbinary.game.input.event.GameKeyEvent [GameKeyEvent])
    (return self.gameKeyEvent))
  (defn setGameKey [self #^ GameKey gameKey]
    (import org.allbinary.game.input.GameKey [GameKey])
    (setv self.gameKey gameKey)
    None)
  (defn getGameKey [self]
    (import org.allbinary.game.input.GameKey [GameKey])
    (return self.gameKey)))

; from org.allbinary.game.input.GameKey import GameKey
; from org.allbinary.game.input.event.GameKeyEvent import GameKeyEvent
; from org.allbinary.game.input.event.GameKeyEventFactory import GameKeyEventFactory
; from org.allbinary.game.input.mapping.InputToGameKeyMapping import InputToGameKeyMapping
; from org.allbinary.input.motion.gesture.MotionGestureInput import MotionGestureInput
; from org.allbinary.string.CommonStrings import CommonStrings

