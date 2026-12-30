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
; package org.allbinary.input.motion.button
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_bases])
(import org.allbinary.game.input.GameKeyEventSourceInterface [GameKeyEventSourceInterface])
(import org.allbinary.game.input.Input [Input])
(defclass [java_inherited_overloads] TouchButtonInput [#* (java_bases Input GameKeyEventSourceInterface)]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "logUtil" None))
    (. (vars self) (setdefault "gameKeyEventFactory" None))
    (. (vars self) (setdefault "TOUCH_BUTTON_SOURCE_ID" 0))
    (. (vars self) (setdefault "gameKeyEvent" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.game.input.event.GameKeyEvent [GameKeyEvent])
    (import org.allbinary.game.input.event.GameKeyEventFactory [GameKeyEventFactory])
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.gameKeyEventFactory (GameKeyEventFactory.getInstance))
    (setv self.TOUCH_BUTTON_SOURCE_ID self.gameKeyEventFactory.TOUCH_BUTTON_SOURCE_ID)
    (setv self.gameKeyEvent GameKeyEvent.NONE)
    None)
  (defn __init__ [self #^ int id #^ str name]
    (__class__._java_defaults self)
    (import org.allbinary.game.input.InputFactory [InputFactory])
    (. (super) (__init__ id name))
    (__class__._init_fields self)
    (setv inputFactory (InputFactory.getInstance))
    (inputFactory.add (self.getId) self)
    None)
  (defn update [self #^ InputToGameKeyMapping inputToGameKeyMapping]
    (import org.allbinary.game.input.GameKey [GameKey])
    (import org.allbinary.game.input.mapping.InputToGameKeyMapping [InputToGameKeyMapping])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (try
      (setv gameKey (inputToGameKeyMapping.getInstance (self.getId)))
      (setv self.gameKeyEvent (self.gameKeyEventFactory.getInstanceForInput self gameKey))
      (except [e Exception]
        (setv commonStrings (CommonStrings.getInstance))
        (self.logUtil.put commonStrings.EXCEPTION self commonStrings.UPDATE e)))
    None)
  (defn getSourceId [self]
    (return self.TOUCH_BUTTON_SOURCE_ID))
  (defn getGameKeyEvent [self]
    (import org.allbinary.game.input.event.GameKeyEvent [GameKeyEvent])
    (return self.gameKeyEvent)))

; from org.allbinary.game.input.GameKey import GameKey
; from org.allbinary.game.input.InputFactory import InputFactory
; from org.allbinary.game.input.event.GameKeyEvent import GameKeyEvent
; from org.allbinary.game.input.event.GameKeyEventFactory import GameKeyEventFactory
; from org.allbinary.game.input.mapping.InputToGameKeyMapping import InputToGameKeyMapping
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.string.CommonStrings import CommonStrings

