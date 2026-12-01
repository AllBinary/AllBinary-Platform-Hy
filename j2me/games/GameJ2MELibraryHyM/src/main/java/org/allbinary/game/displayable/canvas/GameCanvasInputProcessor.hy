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
; package org.allbinary.game.displayable.canvas
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import org.allbinary.game.input.InputProcessor [InputProcessor])
(defclass [java_inherited_overloads] GameCanvasInputProcessor [InputProcessor]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "logUtil" None))
    (. (vars self) (setdefault "allBinaryGameCanvas" None))
    (. (vars self) (setdefault "downGameKeyEventHandler" None))
    (. (vars self) (setdefault "upGameKeyEventHandler" None))
    (. (vars self) (setdefault "downKeyEventHandler" None))
    (. (vars self) (setdefault "smallIntegerSingletonFactory" None))
    (. (vars self) (setdefault "inputToGameKeyMapping" None))
    (. (vars self) (setdefault "NONE" None))
    (. (vars self) (setdefault "gameKeyEventFactory" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.game.input.GameKeyFactory [GameKeyFactory])
    (import org.allbinary.game.input.PlatformInputMappingFactory [PlatformInputMappingFactory])
    (import org.allbinary.game.input.event.DownGameKeyEventHandler [DownGameKeyEventHandler])
    (import org.allbinary.game.input.event.DownKeyEventHandler [DownKeyEventHandler])
    (import org.allbinary.game.input.event.GameKeyEventFactory [GameKeyEventFactory])
    (import org.allbinary.game.input.event.UpGameKeyEventHandler [UpGameKeyEventHandler])
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.logic.math.SmallIntegerSingletonFactory [SmallIntegerSingletonFactory])
    (setv self.logUtil (LogUtil.getInstance))
    (when (not-in "allBinaryGameCanvas" (vars self))
      (setv self.allBinaryGameCanvas None))
    (setv self.downGameKeyEventHandler (DownGameKeyEventHandler.getInstance))
    (setv self.upGameKeyEventHandler (UpGameKeyEventHandler.getInstance))
    (setv self.downKeyEventHandler (DownKeyEventHandler.getInstance))
    (setv self.smallIntegerSingletonFactory (SmallIntegerSingletonFactory.getInstance))
    (setv self.inputToGameKeyMapping (. (PlatformInputMappingFactory.getInstance) (getPersistentInputMappingInstance) (getInputMapping)))
    (setv self.NONE (. (GameKeyFactory.getInstance) NONE))
    (setv self.gameKeyEventFactory (GameKeyEventFactory.getInstance))
    None)
  (defn __init__ [self allBinaryGameCanvas]
    (__class__._java_defaults self)
    (. (super) (__init__))
    (__class__._init_fields self)
    (setv self.allBinaryGameCanvas allBinaryGameCanvas)
    (self.inputToGameKeyMapping.init self.allBinaryGameCanvas)
    None)
  (defn keyPressedByDevice [self keyCode deviceId]
    (import org.allbinary.game.input.GameKey [GameKey])
    (import org.allbinary.game.input.event.GameKeyEvent [GameKeyEvent])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (try
      (setv gameKey (self.inputToGameKeyMapping.getInstanceForCanvas self.allBinaryGameCanvas keyCode))
      (if (!= gameKey self.NONE)
        (do
          (setv gameKeyEvent (self.gameKeyEventFactory.getInstanceForInput self.allBinaryGameCanvas gameKey))
          (self.downGameKeyEventHandler.fireEvent gameKeyEvent)
          (. (self.downGameKeyEventHandler.getInstanceForDevice deviceId) (fireEvent gameKeyEvent)))
        (self.logUtil.putF (str (. (StringMaker) (append self.gameInputStrings.NO_KEY) (appendint keyCode))) self self.gameInputStrings.ADD_KEY_EVENT))
      (setv keyCodeAsInteger (self.smallIntegerSingletonFactory.getAtNoThrow keyCode))
      (self.downKeyEventHandler.fireEventI keyCodeAsInteger)
      (. (self.downKeyEventHandler.getInstanceForDevice deviceId) (fireEventI keyCodeAsInteger))
      (except [e Exception]
        (self.logUtil.put "Key Event Error" self self.gameInputStrings.ADD_KEY_EVENT e)))
    None)
  (defn keyReleasedByDevice [self canvas keyCode deviceId]
    (import javax.microedition.lcdui.Canvas [Canvas])
    (self.removeGameKeyEvent canvas keyCode deviceId False)
    None)
  (defn removeGameKeyEvent [self canvas keyCode deviceId repeated]
    (import javax.microedition.lcdui.Canvas [Canvas])
    (import org.allbinary.game.input.GameKey [GameKey])
    (import org.allbinary.game.input.GameKeyEventSourceInterface [GameKeyEventSourceInterface])
    (import org.allbinary.game.input.event.GameKeyEvent [GameKeyEvent])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (try
      (setv gameKey (self.inputToGameKeyMapping.getInstanceForCanvas canvas keyCode))
      (if (!= gameKey self.NONE)
        (do
          (setv gameKeyEventSourceInterface canvas)
          (setv gameKeyEvent (self.gameKeyEventFactory.getInstanceForInput gameKeyEventSourceInterface gameKey))
          (self.upGameKeyEventHandler.fireEvent gameKeyEvent)
          (. (self.upGameKeyEventHandler.getInstanceForDevice deviceId) (fireEvent gameKeyEvent)))
        (self.logUtil.putF (str (. (StringMaker) (append self.gameInputStrings.NO_KEY) (appendint keyCode))) self self.gameInputStrings.REMOVE_KEY_EVENT))
      (except [e Exception]
        (self.logUtil.put "Key Event Error" self self.gameInputStrings.REMOVE_KEY_EVENT e)))
    None))

; from javax.microedition.lcdui.Canvas import Canvas
; from org.allbinary.game.input.GameKey import GameKey
; from org.allbinary.game.input.GameKeyEventSourceInterface import GameKeyEventSourceInterface
; from org.allbinary.game.input.GameKeyFactory import GameKeyFactory
; from org.allbinary.game.input.PlatformInputMappingFactory import PlatformInputMappingFactory
; from org.allbinary.game.input.event.DownGameKeyEventHandler import DownGameKeyEventHandler
; from org.allbinary.game.input.event.DownKeyEventHandler import DownKeyEventHandler
; from org.allbinary.game.input.event.GameKeyEvent import GameKeyEvent
; from org.allbinary.game.input.event.GameKeyEventFactory import GameKeyEventFactory
; from org.allbinary.game.input.event.UpGameKeyEventHandler import UpGameKeyEventHandler
; from org.allbinary.game.input.mapping.InputToGameKeyMapping import InputToGameKeyMapping
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.math.SmallIntegerSingletonFactory import SmallIntegerSingletonFactory
; from org.allbinary.logic.string.StringMaker import StringMaker

