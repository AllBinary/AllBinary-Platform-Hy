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
(defclass [java_inherited_overloads] FormInputProcessor [InputProcessor]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "logUtil" None))
    (. (vars self) (setdefault "commonStrings" None))
    (. (vars self) (setdefault "gameKeyEventFactory" None))
    (. (vars self) (setdefault "downKeyEventHandler" None))
    (. (vars self) (setdefault "upGameKeyEventHandler" None))
    (. (vars self) (setdefault "inputFactory" None))
    (. (vars self) (setdefault "platformKeyFactory" None))
    (. (vars self) (setdefault "allBinaryGameCanvas" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.game.input.InputFactory [InputFactory])
    (import org.allbinary.game.input.PlatformKeyFactory [PlatformKeyFactory])
    (import org.allbinary.game.input.event.DownKeyEventHandler [DownKeyEventHandler])
    (import org.allbinary.game.input.event.GameKeyEventFactory [GameKeyEventFactory])
    (import org.allbinary.game.input.event.UpGameKeyEventHandler [UpGameKeyEventHandler])
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.commonStrings (CommonStrings.getInstance))
    (setv self.gameKeyEventFactory (GameKeyEventFactory.getInstance))
    (setv self.downKeyEventHandler (DownKeyEventHandler.getInstance))
    (setv self.upGameKeyEventHandler (UpGameKeyEventHandler.getInstance))
    (setv self.inputFactory (InputFactory.getInstance))
    (setv self.platformKeyFactory (PlatformKeyFactory.getInstance))
    (when (not-in "allBinaryGameCanvas" (vars self))
      (setv self.allBinaryGameCanvas None))
    None)
  (defn __init__ [self allBinaryGameCanvas]
    (__class__._java_defaults self)
    (. (super) (__init__))
    (__class__._init_fields self)
    (setv self.allBinaryGameCanvas allBinaryGameCanvas)
    None)
  (defn keyPressedByDevice [self keyCode deviceId]
    (import org.allbinary.game.input.Input [Input])
    (import org.allbinary.game.input.event.GameKeyEvent [GameKeyEvent])
    (import org.allbinary.logic.communication.log.PreLogUtil [PreLogUtil])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.string.CommonSeps [CommonSeps])
    (try
      (PreLogUtil.put (str (. (StringMaker) (append self.inputFactory.KEY_CODE_LABEL) (appendint keyCode) (append (. (CommonSeps.getInstance) SPACE)) (append self.inputFactory.DEVICE_ID_LABEL) (appendint deviceId))) self self.gameInputStrings.KEY_PRESSED)
      (setv input (self.inputFactory.getInstanceById keyCode))
      (setv gameKeyEvent (self.gameKeyEventFactory.getInstanceForInput self.allBinaryGameCanvas input))
      (self.downKeyEventHandler.fireEventForGameKeyEvent gameKeyEvent)
      (except [e Exception]
        (self.logUtil.put self.commonStrings.EXCEPTION self self.gameInputStrings.ADD_KEY_EVENT e)))
    None)
  (defn keyReleasedByDevice [self canvas keyCode deviceId]
    (import javax.microedition.lcdui.Canvas [Canvas])
    (import org.allbinary.game.input.GameKey [GameKey])
    (import org.allbinary.game.input.GameKeyEventSourceInterface [GameKeyEventSourceInterface])
    (import org.allbinary.game.input.GameKeyFactory [GameKeyFactory])
    (import org.allbinary.game.input.Input [Input])
    (import org.allbinary.game.input.event.GameKeyEvent [GameKeyEvent])
    (import org.allbinary.logic.communication.log.PreLogUtil [PreLogUtil])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.string.CommonSeps [CommonSeps])
    (try
      (setv input (self.inputFactory.getInstanceById keyCode))
      (when (self.platformKeyFactory.isEnter input)
        (PreLogUtil.put (str (. (StringMaker) (append self.inputFactory.KEY_CODE_LABEL) (appendint keyCode) (append (. (CommonSeps.getInstance) SPACE)) (append self.inputFactory.DEVICE_ID_LABEL) (appendint deviceId))) self self.gameInputStrings.KEY_RELEASED)
        (setv gameKey (. (GameKeyFactory.getInstance) KEY_NUM0))
        (setv gameKeyEventSourceInterface canvas)
        (setv gameKeyEvent (self.gameKeyEventFactory.getInstanceForInput gameKeyEventSourceInterface gameKey))
        (self.upGameKeyEventHandler.fireEvent gameKeyEvent)
        (. (self.upGameKeyEventHandler.getInstanceForDevice deviceId) (fireEvent gameKeyEvent)))
      (except [e Exception]
        (self.logUtil.put self.commonStrings.EXCEPTION self self.gameInputStrings.ADD_KEY_EVENT e)))
    None))

; from javax.microedition.lcdui.Canvas import Canvas
; from org.allbinary.game.input.GameKey import GameKey
; from org.allbinary.game.input.GameKeyEventSourceInterface import GameKeyEventSourceInterface
; from org.allbinary.game.input.GameKeyFactory import GameKeyFactory
; from org.allbinary.game.input.Input import Input
; from org.allbinary.game.input.InputFactory import InputFactory
; from org.allbinary.game.input.PlatformKeyFactory import PlatformKeyFactory
; from org.allbinary.game.input.event.DownKeyEventHandler import DownKeyEventHandler
; from org.allbinary.game.input.event.GameKeyEvent import GameKeyEvent
; from org.allbinary.game.input.event.GameKeyEventFactory import GameKeyEventFactory
; from org.allbinary.game.input.event.UpGameKeyEventHandler import UpGameKeyEventHandler
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.communication.log.PreLogUtil import PreLogUtil
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.string.CommonSeps import CommonSeps
; from org.allbinary.string.CommonStrings import CommonStrings

