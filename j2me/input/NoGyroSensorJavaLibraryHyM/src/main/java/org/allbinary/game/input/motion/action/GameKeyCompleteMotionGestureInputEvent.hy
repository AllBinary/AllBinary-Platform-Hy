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
    (. (vars self) (setdefault "gameKey" None))
    (. (vars self) (setdefault "gameKeyEvent" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.game.input.GameKey [GameKey])
    (import org.allbinary.game.input.event.GameKeyEvent [GameKeyEvent])
    (setv self.gameKey GameKey.NULL_GAME_KEY)
    (setv self.gameKeyEvent GameKeyEvent.NONE)
    None)
  (defn __init__ [self #^ str name #^ MotionGestureInput motionGestureInput #^ InputToGameKeyMapping inputToGameKeyMapping]
    (__class__._java_defaults self)
    (import org.allbinary.game.input.mapping.InputToGameKeyMapping [InputToGameKeyMapping])
    (import org.allbinary.input.motion.gesture.MotionGestureInput [MotionGestureInput])
    (. (super) (__init__ name motionGestureInput))
    (__class__._init_fields self)
    None)
  (defn getSourceId [self]
    (return 0))
  (defn update [self]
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
; from org.allbinary.game.input.mapping.InputToGameKeyMapping import InputToGameKeyMapping
; from org.allbinary.input.motion.gesture.MotionGestureInput import MotionGestureInput

