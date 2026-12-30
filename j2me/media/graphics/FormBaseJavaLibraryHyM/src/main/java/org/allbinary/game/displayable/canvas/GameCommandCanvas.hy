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
(import java.lang.JavaRuntimeStatic [java_divide])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import java.lang.JavaRuntimeStatic [java_bases])
(import org.allbinary.graphics.displayable.MyCanvas [MyCanvas])
(import org.allbinary.graphics.displayable.event.DisplayChangeEventListener [DisplayChangeEventListener])
(import org.allbinary.graphics.font.UpdateMyFontInterface [UpdateMyFontInterface])
(import org.allbinary.game.displayable.canvas.MenuListener [MenuListener])
(defclass [java_inherited_overloads] GameCommandCanvas [#* (java_bases MyCanvas MenuListener DisplayChangeEventListener UpdateMyFontInterface)]
  (setv #^ int id 0)
  (defn _java_defaults [self]
    (. (vars self) (setdefault "repaintProcessor" None))
    (. (vars self) (setdefault "gameInputStrings" None))
    (. (vars self) (setdefault "foregroundBasicColor" None))
    (. (vars self) (setdefault "backgroundBasicColor" None))
    (. (vars self) (setdefault "inputToGameKeyMapping" None))
    (. (vars self) (setdefault "gameKeyFactory" None))
    (. (vars self) (setdefault "gameKeyEventFactory" None))
    (. (vars self) (setdefault "downGameKeyEventHandler" None))
    (. (vars self) (setdefault "upGameKeyEventHandler" None))
    (. (vars self) (setdefault "repaintBehavior" None))
    (. (vars self) (setdefault "updateMyFontProcessor" None))
    (. (vars self) (setdefault "myFontProcessor" None))
    (. (vars self) (setdefault "foregroundColor" 0))
    (. (vars self) (setdefault "backgroundColor" 0))
    (. (vars self) (setdefault "menuInputProcessor" None))
    (. (vars self) (setdefault "menuPaintable" None))
    (. (vars self) (setdefault "menuForm" None))
    (. (vars self) (setdefault "isSingleKeyRepeatableProcessing" False))
    (. (vars self) (setdefault "fontHeight" 0))
    None)
  (defn _init_fields [self]
    (import org.allbinary.game.configuration.feature.Features [Features])
    (import org.allbinary.game.configuration.feature.InputFeatureFactory [InputFeatureFactory])
    (import org.allbinary.game.input.GameInputStrings [GameInputStrings])
    (import org.allbinary.game.input.GameKeyFactory [GameKeyFactory])
    (import org.allbinary.game.input.PlatformInputMappingFactory [PlatformInputMappingFactory])
    (import org.allbinary.game.input.event.DownGameKeyEventHandler [DownGameKeyEventHandler])
    (import org.allbinary.game.input.event.GameKeyEventFactory [GameKeyEventFactory])
    (import org.allbinary.game.input.event.UpGameKeyEventHandler [UpGameKeyEventHandler])
    (import org.allbinary.graphics.displayable.screen.ScreenRepaintProcessorFactory [ScreenRepaintProcessorFactory])
    (import org.allbinary.graphics.font.UpdateMyFontProcessor [UpdateMyFontProcessor])
    (import org.allbinary.graphics.form.PaintableForm [PaintableForm])
    (import org.allbinary.graphics.paint.NullPaintable [NullPaintable])
    (setv self.repaintProcessor (. (ScreenRepaintProcessorFactory.getInstance) (create self)))
    (setv self.gameInputStrings (GameInputStrings.getInstance))
    (when (not-in "foregroundBasicColor" (vars self))
      (setv self.foregroundBasicColor None))
    (when (not-in "backgroundBasicColor" (vars self))
      (setv self.backgroundBasicColor None))
    (setv self.inputToGameKeyMapping (. (PlatformInputMappingFactory.getInstance) (getPersistentInputMappingInstance) (getInputMapping)))
    (setv self.gameKeyFactory (GameKeyFactory.getInstance))
    (setv self.gameKeyEventFactory (GameKeyEventFactory.getInstance))
    (setv self.downGameKeyEventHandler (DownGameKeyEventHandler.getInstance))
    (setv self.upGameKeyEventHandler (UpGameKeyEventHandler.getInstance))
    (when (not-in "repaintBehavior" (vars self))
      (setv self.repaintBehavior None))
    (setv self.updateMyFontProcessor (UpdateMyFontProcessor self))
    (setv self.myFontProcessor self.updateMyFontProcessor)
    (when (not-in "foregroundColor" (vars self))
      (setv self.foregroundColor 0))
    (when (not-in "backgroundColor" (vars self))
      (setv self.backgroundColor 0))
    (setv self.menuInputProcessor (NoMenuInputProcessor.getInstance))
    (setv self.menuPaintable (NullPaintable.getInstance))
    (setv self.menuForm (PaintableForm.getNullPaintableForm))
    (setv self.isSingleKeyRepeatableProcessing (. (Features.getInstance) (isFeature (. (InputFeatureFactory.getInstance) SINGLE_KEY_REPEAT_PRESS))))
    (setv self.fontHeight 0)
    None)
  (defn __init__ [self #^ CommandListener cmdListener #^ str name #^ BasicColor backgroundBasicColor #^ BasicColor foregroundBasicColor]
    (__class__._java_defaults self)
    (import javax.microedition.lcdui.CommandListener [CommandListener])
    (import javax.microedition.lcdui.NullCommandListener [NullCommandListener])
    (import org.allbinary.game.displayable.RepaintBehavior [RepaintBehavior])
    (import org.allbinary.graphics.color.BasicColor [BasicColor])
    (import org.allbinary.graphics.displayable.CanvasStrings [CanvasStrings])
    (. (super) (__init__ name (. (CanvasStrings.getInstance) EMPTY_CHILD_NAME_LIST)))
    (__class__._init_fields self)
    (setv self.repaintBehavior (RepaintBehavior.getInstance))
    (setv self.foregroundBasicColor foregroundBasicColor)
    (setv self.backgroundBasicColor backgroundBasicColor)
    (setv self.foregroundColor (int self.foregroundBasicColor))
    (setv self.backgroundColor (int self.backgroundBasicColor))
    (self.initCommands cmdListener)
    (when (is-not cmdListener NullCommandListener.NULL_COMMAND_LISTENER)
      (try
        (self.initMenu)
        (self.repaintProcessor.process)
        (except [e Exception]
          (raise (RuntimeError)))))
    None)
  (defn updateMeasurement [self #^ Graphics graphics]
    (import javax.microedition.lcdui.Font [Font])
    (import javax.microedition.lcdui.Graphics [Graphics])
    (import org.allbinary.graphics.Rectangle [Rectangle])
    (import org.allbinary.graphics.font.MyFontProcessor [MyFontProcessor])
    (import org.allbinary.graphics.form.FormTypeFactory [FormTypeFactory])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (try
      (setv font (graphics.getFont))
      (self.logUtil.putF (str (. (StringMaker) (append self.commonStrings.START) (append self.canvasStrings.FD_WIDTH) (appendint (int (MyFontProcessor.defaultCharWidth font))) (append self.canvasStrings.FD_HEIGHT) (appendint (int (font.getHeight))))) self self.canvasStrings.UPDATE_MEASUREMENT)
      (setv self.fontHeight (font.getHeight))
      (setv rectangle (self.createRectangle (self.menuForm.size)))
      (self.menuForm.init rectangle (. (FormTypeFactory.getInstance) VERTICAL_CENTER_FORM))
      (self.update)
      (except [e Exception]
        (self.logUtil.put self.commonStrings.EXCEPTION self self.canvasStrings.ON_DISPLAY_CHANGE_EVENT e)))
    (setv self.myFontProcessor (MyFontProcessor.getInstance))
    None)
  (defn onEvent [self #^ AllBinaryEventObject eventObject]
    (import org.allbinary.logic.communication.log.ForcedLogUtil [ForcedLogUtil])
    (import org.allbinary.logic.util.event.AllBinaryEventObject [AllBinaryEventObject])
    (import org.allbinary.logic.util.event.EventStrings [EventStrings])
    (ForcedLogUtil.log (. (EventStrings.getInstance) PERFORMANCE_MESSAGE) self)
    None)
  (defn onDisplayChangeEvent [self #^ DisplayChangeEvent displayChangeEvent]
    (import org.allbinary.graphics.displayable.DisplayInfoSingleton [DisplayInfoSingleton])
    (import org.allbinary.graphics.displayable.event.DisplayChangeEvent [DisplayChangeEvent])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (self.logUtil.putF (str (. (StringMaker) (append self.commonStrings.START) (append (str (DisplayInfoSingleton.getInstance))))) self self.canvasStrings.ON_DISPLAY_CHANGE_EVENT)
    (setv self.myFontProcessor self.updateMyFontProcessor)
    None)
  (defn initCommands [self #^ CommandListener cmdListener]
    (import javax.microedition.lcdui.CommandListener [CommandListener])
    (import org.allbinary.game.commands.GameCommandsFactory [GameCommandsFactory])
    (self.removeAllCommands)
    (self.addCommand (. (GameCommandsFactory.getInstance) CLOSE_AND_SHOW_GAME_CANVAS))
    (self.setCommandListener cmdListener)
    None)
  (defn initMenu [self]
    (import org.allbinary.game.displayable.canvas.ImmediateCommandFormInputProcessor [ImmediateCommandFormInputProcessor])
    (import org.allbinary.graphics.form.FormPaintable [FormPaintable])
    (import org.allbinary.graphics.form.ScrollSelectionForm [ScrollSelectionForm])
    (import org.allbinary.graphics.form.ScrollSelectionFormNoneFactory [ScrollSelectionFormNoneFactory])
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (setv form (self.createForm))
    (setv self.menuForm form)
    (when (is-not form (ScrollSelectionFormNoneFactory.getInstance))
      (self.setMenuInputProcessor (ImmediateCommandFormInputProcessor (BasicArrayListD) (- 1) self form))
      (setv self.menuPaintable (FormPaintable form)))
    (self.repaintBehavior.onChangeRepaint self)
    None)
  (defn createForm [self]
    (import org.allbinary.graphics.Rectangle [Rectangle])
    (import org.allbinary.graphics.form.CommandCurrentSelectionFormFactory [CommandCurrentSelectionFormFactory])
    (import org.allbinary.graphics.form.FormTypeFactory [FormTypeFactory])
    (import org.allbinary.graphics.form.ScrollSelectionForm [ScrollSelectionForm])
    (import org.allbinary.graphics.form.item.CommandTextItemArrayFactory [CommandTextItemArrayFactory])
    (import org.allbinary.graphics.form.item.ABCustomItem [ABCustomItem])
    (import org.allbinary.graphics.form.item.validation.AllCommandsVisitor [AllCommandsVisitor])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (setv items (. (CommandTextItemArrayFactory (AllCommandsVisitor)) (getInstance (self.getCommandStack) self.backgroundBasicColor self.foregroundBasicColor)))
    (setv rectangle (self.createRectangle (len items)))
    (return (CommandCurrentSelectionFormFactory.getInstance (. (StringUtil.getInstance) EMPTY_STRING) items rectangle (. (FormTypeFactory.getInstance) VERTICAL_CENTER_FORM) 15 False self.backgroundBasicColor self.foregroundBasicColor)))
  (defn createRectangle [self #^ int size]
    (import org.allbinary.graphics.PointFactory [PointFactory])
    (import org.allbinary.graphics.Rectangle [Rectangle])
    (setv height (if (and (<= (setx _jw (* size self.fontHeight)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))
    (setv startY (- (java_divide (* (self.displayInfo.getLastHeight) 2) 3) height))
    (setv pointFactory (PointFactory.getInstance))
    (setv rectangle (Rectangle (pointFactory.createXY 30 startY) (- (self.displayInfo.getLastWidth) 30) startY))
    (return rectangle))
  (defn open [self]
    (import org.allbinary.game.input.event.GameKeyEventHandler [GameKeyEventHandler])
    (import org.allbinary.graphics.displayable.event.DisplayChangeEventHandler [DisplayChangeEventHandler])
    (import org.allbinary.input.motion.gesture.observer.BasicMotionGesturesHandler [BasicMotionGesturesHandler])
    (self.logUtil.putF self.commonStrings.START self "open")
    (. (BasicMotionGesturesHandler.getInstance) (addListenerInterface (self.getMenuInputProcessor)))
    (. (GameKeyEventHandler.getInstance) (addListener (self.getMenuInputProcessor)))
    (. (DisplayChangeEventHandler.getInstance) (addListenerInterface self))
    None)
  (defn close [self]
    (import org.allbinary.game.input.event.GameKeyEventHandler [GameKeyEventHandler])
    (import org.allbinary.graphics.displayable.event.DisplayChangeEventHandler [DisplayChangeEventHandler])
    (import org.allbinary.input.motion.gesture.observer.BasicMotionGesturesHandler [BasicMotionGesturesHandler])
    (self.logUtil.putF self.commonStrings.START self self.commonStrings.CLOSE)
    (. (BasicMotionGesturesHandler.getInstance) (removeListener (self.getMenuInputProcessor)))
    (. (GameKeyEventHandler.getInstance) (removeListener (self.getMenuInputProcessor)))
    (. (DisplayChangeEventHandler.getInstance) (removeListener self))
    None)
  (defn update [self]
    (self.repaintProcessor.process)
    None)
  (defn getSourceId [self]
    (return GameCommandCanvas.id))
  (defn keyPressed [self #^ int keyCode]
    (self.keyPressedByDevice keyCode 0)
    None)
  (defn keyReleased [self #^ int keyCode]
    (self.keyReleasedByDevice keyCode 0)
    None)
  (defn keyRepeated [self #^ int keyCode]
    (self.keyRepeatedByDevice keyCode 0)
    None)
  (defn keyPressedByDevice [self #^ int keyCode #^ int deviceId]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.string.CommonSeps [CommonSeps])
    (self.logUtil.putF (str (. (StringMaker) (append (. (CommonSeps.getInstance) SPACE)) (appendint keyCode))) self self.gameInputStrings.KEY_PRESSED)
    (self.addGameKeyEvent keyCode 0 False)
    None)
  (defn keyReleasedByDevice [self #^ int keyCode #^ int deviceId]
    (self.removeGameKeyEvent keyCode deviceId False)
    None)
  (defn keyRepeatedByDevice [self #^ int keyCode #^ int deviceId]
    (when self.isSingleKeyRepeatableProcessing
      (self.addGameKeyEvent keyCode deviceId True))
    None)
  (defn addGameKeyEvent [self #^ int keyCode #^ int deviceId #^ bool repeated]
    (import org.allbinary.game.input.GameKey [GameKey])
    (import org.allbinary.game.input.event.GameKeyEvent [GameKeyEvent])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (try
      (setv gameKey (self.inputToGameKeyMapping.getInstanceForCanvas self keyCode))
      (if (is-not gameKey self.gameKeyFactory.NONE)
        (do
          (setv gameKeyEvent (self.gameKeyEventFactory.getInstanceForInput self gameKey))
          (self.downGameKeyEventHandler.fireEvent gameKeyEvent)
          (. (self.downGameKeyEventHandler.getInstanceForDevice deviceId) (fireEvent gameKeyEvent)))
        (self.logUtil.putF (str (. (StringMaker) (append self.gameInputStrings.NO_KEY) (appendint keyCode))) self self.gameInputStrings.ADD_KEY_EVENT))
      (except [e Exception]
        (self.logUtil.put "Key Event Error" self self.gameInputStrings.ADD_KEY_EVENT e)))
    None)
  (defn removeGameKeyEvent [self #^ int keyCode #^ int deviceId #^ bool repeated]
    (import org.allbinary.game.input.GameKey [GameKey])
    (import org.allbinary.game.input.event.GameKeyEvent [GameKeyEvent])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (try
      (setv gameKey (self.inputToGameKeyMapping.getInstanceForCanvas self keyCode))
      (if (is-not gameKey self.gameKeyFactory.NONE)
        (do
          (setv gameKeyEvent (self.gameKeyEventFactory.getInstanceForInput self gameKey))
          (self.upGameKeyEventHandler.fireEvent gameKeyEvent)
          (. (self.upGameKeyEventHandler.getInstanceForDevice deviceId) (fireEvent gameKeyEvent)))
        (self.logUtil.putF (str (. (StringMaker) (append self.gameInputStrings.NO_KEY) (appendint keyCode))) self self.gameInputStrings.REMOVE_KEY_EVENT))
      (except [e Exception]
        (self.logUtil.put "Key Event Error" self self.gameInputStrings.REMOVE_KEY_EVENT e)))
    None)
  (defn paint [self #^ Graphics graphics]
    (import javax.microedition.lcdui.Graphics [Graphics])
    (self.myFontProcessor.process graphics)
    (self.menuPaintable.paint graphics)
    (self.repaintBehavior.repaint self)
    None)
  (defn setMenuInputProcessor [self #^ BasicMenuInputProcessor menuInputProcessor]
    (setv self.menuInputProcessor menuInputProcessor)
    None)
  (defn getMenuInputProcessor [self]
    (return self.menuInputProcessor)))

; from javax.microedition.lcdui.CommandListener import CommandListener
; from javax.microedition.lcdui.Font import Font
; from javax.microedition.lcdui.Graphics import Graphics
; from javax.microedition.lcdui.NullCommandListener import NullCommandListener
; from org.allbinary.canvas.Processor import Processor
; from org.allbinary.game.commands.GameCommandsFactory import GameCommandsFactory
; from org.allbinary.game.configuration.feature.Features import Features
; from org.allbinary.game.configuration.feature.InputFeatureFactory import InputFeatureFactory
; from org.allbinary.game.displayable.RepaintBehavior import RepaintBehavior
; from org.allbinary.game.input.GameInputStrings import GameInputStrings
; from org.allbinary.game.input.GameKey import GameKey
; from org.allbinary.game.input.GameKeyFactory import GameKeyFactory
; from org.allbinary.game.input.PlatformInputMappingFactory import PlatformInputMappingFactory
; from org.allbinary.game.input.event.DownGameKeyEventHandler import DownGameKeyEventHandler
; from org.allbinary.game.input.event.GameKeyEvent import GameKeyEvent
; from org.allbinary.game.input.event.GameKeyEventFactory import GameKeyEventFactory
; from org.allbinary.game.input.event.GameKeyEventHandler import GameKeyEventHandler
; from org.allbinary.game.input.event.UpGameKeyEventHandler import UpGameKeyEventHandler
; from org.allbinary.game.input.mapping.InputToGameKeyMapping import InputToGameKeyMapping
; from org.allbinary.graphics.PointFactory import PointFactory
; from org.allbinary.graphics.Rectangle import Rectangle
; from org.allbinary.graphics.color.BasicColor import BasicColor
; from org.allbinary.graphics.displayable.CanvasStrings import CanvasStrings
; from org.allbinary.graphics.displayable.DisplayInfoSingleton import DisplayInfoSingleton
; from org.allbinary.graphics.displayable.event.DisplayChangeEvent import DisplayChangeEvent
; from org.allbinary.graphics.displayable.event.DisplayChangeEventHandler import DisplayChangeEventHandler
; from org.allbinary.graphics.displayable.screen.ScreenRepaintProcessorFactory import ScreenRepaintProcessorFactory
; from org.allbinary.graphics.font.MyFontProcessor import MyFontProcessor
; from org.allbinary.graphics.font.UpdateMyFontProcessor import UpdateMyFontProcessor
; from org.allbinary.graphics.form.CommandCurrentSelectionFormFactory import CommandCurrentSelectionFormFactory
; from org.allbinary.graphics.form.FormPaintable import FormPaintable
; from org.allbinary.graphics.form.FormTypeFactory import FormTypeFactory
; from org.allbinary.graphics.form.PaintableForm import PaintableForm
; from org.allbinary.graphics.form.ScrollSelectionForm import ScrollSelectionForm
; from org.allbinary.graphics.form.ScrollSelectionFormNoneFactory import ScrollSelectionFormNoneFactory
; from org.allbinary.graphics.form.item.CommandTextItemArrayFactory import CommandTextItemArrayFactory
; from org.allbinary.graphics.form.item.ABCustomItem import ABCustomItem
; from org.allbinary.graphics.form.item.validation.AllCommandsVisitor import AllCommandsVisitor
; from org.allbinary.graphics.paint.NullPaintable import NullPaintable
; from org.allbinary.graphics.paint.Paintable import Paintable
; from org.allbinary.input.motion.gesture.observer.BasicMotionGesturesHandler import BasicMotionGesturesHandler
; from org.allbinary.logic.communication.log.ForcedLogUtil import ForcedLogUtil
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.logic.string.StringUtil import StringUtil
; from org.allbinary.logic.util.event.AllBinaryEventObject import AllBinaryEventObject
; from org.allbinary.logic.util.event.EventStrings import EventStrings
; from org.allbinary.string.CommonSeps import CommonSeps
; from org.allbinary.util.BasicArrayListD import BasicArrayListD
(import org.allbinary.game.displayable.canvas.NoMenuInputProcessor [NoMenuInputProcessor])

