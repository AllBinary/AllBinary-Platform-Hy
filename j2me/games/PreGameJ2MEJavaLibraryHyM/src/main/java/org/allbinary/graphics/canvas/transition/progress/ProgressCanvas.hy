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
; package org.allbinary.graphics.canvas.transition.progress
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_divide])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import java.lang.JavaRuntimeStatic [java_bases])
(import org.allbinary.canvas.RunnableCanvas [RunnableCanvas])
(import org.allbinary.graphics.font.UpdateMyFontInterface [UpdateMyFontInterface])
(import org.allbinary.graphics.paint.PaintableInterface [PaintableInterface])
(defclass [java_inherited_overloads] ProgressCanvas [#* (java_bases RunnableCanvas PaintableInterface UpdateMyFontInterface)]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "hasPainted" False))
    (. (vars self) (setdefault "backgroundBasicColor" None))
    (. (vars self) (setdefault "GAUGE_PAINTABLE" None))
    (. (vars self) (setdefault "maxValue" 0.0))
    (. (vars self) (setdefault "gauge" None))
    (. (vars self) (setdefault "TEXT" None))
    (. (vars self) (setdefault "updateMyFontProcessor" None))
    (. (vars self) (setdefault "myFontProcessor" None))
    (. (vars self) (setdefault "allbinaryMidlet" None))
    (. (vars self) (setdefault "value" 0.0))
    (. (vars self) (setdefault "text" None))
    (. (vars self) (setdefault "background" False))
    (. (vars self) (setdefault "paintable" None))
    (. (vars self) (setdefault "inProgress" False))
    (. (vars self) (setdefault "IN_GAME_PROCESSOR" None))
    (. (vars self) (setdefault "inGameProcessor" None))
    (. (vars self) (setdefault "progressEndListener" None))
    (. (vars self) (setdefault "backgroundLabel" None))
    (. (vars self) (setdefault "START_BACKGROUND" None))
    (. (vars self) (setdefault "ADD_PORTION" None))
    (. (vars self) (setdefault "ADD_EARLY_PORTION" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.canvas.Processor [Processor])
    (import org.allbinary.graphics.font.UpdateMyFontProcessor [UpdateMyFontProcessor])
    (import org.allbinary.midlet.AllBinaryMidlet [AllBinaryMidlet])
    (import org.allbinary.thread.PathFindingThreadPool [PathFindingThreadPool])
    (import org.allbinary.thread.ThreadPool [ThreadPool])
    (when (not-in "hasPainted" (vars self))
      (setv self.hasPainted False))
    (when (not-in "backgroundBasicColor" (vars self))
      (setv self.backgroundBasicColor None))
    (setv self.GAUGE_PAINTABLE (ProgressPaintable self))
    (setv self.maxValue 100.0)
    (when (not-in "gauge" (vars self))
      (setv self.gauge None))
    (setv self.TEXT self.commonStrings.LOADING)
    (setv self.updateMyFontProcessor (UpdateMyFontProcessor self))
    (setv self.myFontProcessor self.updateMyFontProcessor)
    (setv self.allbinaryMidlet (AllBinaryMidlet.getNullInstance))
    (when (not-in "value" (vars self))
      (setv self.value 0.0))
    (setv self.text self.TEXT)
    (setv self.background True)
    (setv self.paintable self.GAUGE_PAINTABLE)
    (setv self.inProgress False)
    (setv _java_listener_owner self)
    (defclass _JavaListenerN66866 [Processor]
      (defn __init__ [self #* _java_args]
        (. (super) (__init__ #* _java_args))
        (setv self.pathFindingThreadPool (PathFindingThreadPool.getInstance))
        None)
      (defn process [self]
        (self.pathFindingThreadPool.runAPriorityTask)
        None))
    (setv self.IN_GAME_PROCESSOR (_JavaListenerN66866))
    (setv self.inGameProcessor (Processor.getInstance))
    (setv self.progressEndListener ProgressEndListener.instance)
    (setv self.backgroundLabel "Background AI Game Loading...")
    (setv self.START_BACKGROUND "startBackground")
    (setv self.ADD_PORTION "addPortion")
    (setv self.ADD_EARLY_PORTION "addEarlyPortion")
    None)
  (defn __init__ [self #^ str title #^ BasicColor backgroundBasicColor #^ BasicColor foregroundBasicColor]
    (__class__._java_defaults self)
    (import javax.microedition.lcdui.NullCommandListener [NullCommandListener])
    (import org.allbinary.graphics.color.BasicColor [BasicColor])
    (import org.allbinary.graphics.displayable.CanvasStrings [CanvasStrings])
    (import org.allbinary.graphics.form.item.ABCustomGaugeItem [ABCustomGaugeItem])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (. (super) (__init__ NullCommandListener.NULL_COMMAND_LISTENER (. (CanvasStrings.getInstance) EMPTY_CHILD_NAME_LIST) False))
    (__class__._init_fields self)
    (setv self.backgroundBasicColor backgroundBasicColor)
    (setv self.gauge (ABCustomGaugeItem (. (StringUtil.getInstance) EMPTY_STRING) (java_d2i self.maxValue) 0 backgroundBasicColor foregroundBasicColor))
    None)
  (defn updateMeasurement [self #^ Graphics graphics]
    (import javax.microedition.lcdui.Font [Font])
    (import javax.microedition.lcdui.Graphics [Graphics])
    (import org.allbinary.graphics.font.MyFontProcessor [MyFontProcessor])
    (setv font (graphics.getFont))
    (self.gauge.setHeight (+ (font.getHeight) 2))
    (setv self.myFontProcessor (MyFontProcessor.getInstance))
    None)
  (defn init [self #^ AllBinaryMidlet gameMidlet]
    (import org.allbinary.midlet.AllBinaryMidlet [AllBinaryMidlet])
    (setv self.allbinaryMidlet gameMidlet)
    None)
  (defn update [self #^ Graphics graphics]
    (import javax.microedition.lcdui.Graphics [Graphics])
    None)
  (defn initCommands [self #^ CommandListener cmdListener]
    (import javax.microedition.lcdui.CommandListener [CommandListener])
    None)
  (defn getMaxValue [self]
    (return self.maxValue))
  (defn start [self]
    (import org.allbinary.canvas.Processor [Processor])
    (self.logUtil.putF self.commonStrings.START self self.commonStrings.START_METHOD_NAME)
    (self.setBackground True)
    (self.gauge.setHeight 30)
    (self.gauge.setLabel self.commonStrings.PLEASE_WAIT)
    (self.setText self.TEXT)
    (self.setValue 0)
    (setv self.inGameProcessor (Processor.getInstance))
    (setv self.paintable self.GAUGE_PAINTABLE)
    (setv self.inProgress True)
    None)
  (defn startBackground [self #^ bool background]
    (import org.allbinary.canvas.Processor [Processor])
    (self.logUtil.putF self.commonStrings.START self self.START_BACKGROUND)
    (self.setBackground background)
    (setv self.myFontProcessor self.updateMyFontProcessor)
    (self.gauge.setLabel self.backgroundLabel)
    (self.setText self.TEXT)
    (self.setValue 0)
    (setv self.inGameProcessor (Processor.getInstance))
    (setv self.paintable self.GAUGE_PAINTABLE)
    None)
  (defn endActual [self]
    (import javax.microedition.lcdui.NullCanvas [NullCanvas])
    (import org.allbinary.game.commands.GameCommandsFactory [GameCommandsFactory])
    (self.allbinaryMidlet.commandAction (. (GameCommandsFactory.getInstance) SHOW_GAME_CANVAS) NullCanvas.NULL_CANVAS)
    (setv self.inProgress False)
    (self.inGame)
    None)
  (defn inGame [self]
    (self.progressEndListener.onEndEvent)
    (setv self.inGameProcessor self.IN_GAME_PROCESSOR)
    None)
  (defn end [self]
    (import org.allbinary.graphics.paint.NullPaintable [NullPaintable])
    (self.logUtil.putF self.commonStrings.START self self.commonStrings.END_METHOD_NAME)
    (self.gauge.setValue (self.getMaxValue))
    (self.endActual)
    (setv self.paintable (NullPaintable.getInstance))
    None)
  (defn endFromInitialLazyLoadingComplete [self]
    (self.progressEndListener.onEndEvent)
    (self.gauge.setValue (self.getMaxValue))
    (setv self.inGameProcessor self.IN_GAME_PROCESSOR)
    None)
  (defn isInGame [self]
    (when (is self.inGameProcessor self.IN_GAME_PROCESSOR)
      (return True))
    (return False))
  (defn endIfPaintedSinceStart [self]
    None)
  (defn addEarlyPortion [self #^ int value #^ str text #^ int index]
    (import org.allbinary.logic.math.SmallIntegerSingletonFactory [SmallIntegerSingletonFactory])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (self.setText (str (. (StringMaker) (append text) (append (str (. (SmallIntegerSingletonFactory.getInstance) (getAt index)))))))
    (self.gauge.setValue (+ (self.gauge.getValue) (if (float value) (/ (self.getMaxValue) (float value)) (java_fdiv (self.getMaxValue) (float value)))))
    None)
  (defn addPortion [self #^ int value #^ str text #^ int index]
    (import org.allbinary.logic.communication.log.PreLogUtil [PreLogUtil])
    (import org.allbinary.logic.math.SmallIntegerSingletonFactory [SmallIntegerSingletonFactory])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (self.setText (str (. (StringMaker) (append text) (append (str (. (SmallIntegerSingletonFactory.getInstance) (getAt index)))))))
    (PreLogUtil.put self.text self self.ADD_PORTION)
    (self.gauge.setValue (+ (self.gauge.getValue) (if (float value) (/ (self.getMaxValue) (float value)) (java_fdiv (self.getMaxValue) (float value)))))
    None)
  (defn addNormalPortion [self #^ int value #^ str text]
    (import org.allbinary.logic.communication.log.PreLogUtil [PreLogUtil])
    (when (!= self.text text)
      (PreLogUtil.put text self self.ADD_PORTION))
    (self.setText text)
    (self.gauge.setValue (+ (self.gauge.getValue) (if (float value) (/ (self.getMaxValue) (float value)) (java_fdiv (self.getMaxValue) (float value)))))
    None)
  (defn setValue [self #^ int value]
    (setv self.value (float value))
    (self.gauge.setValue (float value))
    None)
  (defn paint [self #^ Graphics graphics]
    (import javax.microedition.lcdui.Graphics [Graphics])
    (self.paintable.paint graphics)
    None)
  (defn paint2 [self #^ Graphics graphics]
    (import javax.microedition.lcdui.Graphics [Graphics])
    (self.myFontProcessor.process graphics)
    (graphics.setColor (int self.backgroundBasicColor))
    (graphics.fillRect 0 0 (self.displayInfo.getLastWidth) (self.displayInfo.getLastHeight))
    (self.gauge.paintXY graphics 0 0)
    (setv self.hasPainted True)
    None)
  (defn paintThreed [self #^ Graphics graphics]
    (import javax.microedition.lcdui.Graphics [Graphics])
    None)
  (defn getValue [self]
    (return self.value))
  (defn setText [self #^ str text]
    (setv self.text text)
    None)
  (defn getText [self]
    (return self.text))
  (defn setBackground [self #^ bool background]
    (setv self.background background)
    None)
  (defn isBackground [self]
    (return self.background)))

; from javax.microedition.lcdui.CommandListener import CommandListener
; from javax.microedition.lcdui.Font import Font
; from javax.microedition.lcdui.Graphics import Graphics
; from javax.microedition.lcdui.NullCanvas import NullCanvas
; from javax.microedition.lcdui.NullCommandListener import NullCommandListener
; from org.allbinary.canvas.Processor import Processor
; from org.allbinary.game.commands.GameCommandsFactory import GameCommandsFactory
; from org.allbinary.graphics.color.BasicColor import BasicColor
; from org.allbinary.graphics.displayable.CanvasStrings import CanvasStrings
; from org.allbinary.graphics.font.MyFontProcessor import MyFontProcessor
; from org.allbinary.graphics.font.UpdateMyFontProcessor import UpdateMyFontProcessor
; from org.allbinary.graphics.form.item.ABCustomGaugeItem import ABCustomGaugeItem
; from org.allbinary.graphics.paint.NullPaintable import NullPaintable
; from org.allbinary.graphics.paint.Paintable import Paintable
; from org.allbinary.logic.communication.log.PreLogUtil import PreLogUtil
; from org.allbinary.logic.math.SmallIntegerSingletonFactory import SmallIntegerSingletonFactory
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.logic.string.StringUtil import StringUtil
; from org.allbinary.midlet.AllBinaryMidlet import AllBinaryMidlet
; from org.allbinary.thread.PathFindingThreadPool import PathFindingThreadPool
; from org.allbinary.thread.ThreadPool import ThreadPool
(import org.allbinary.graphics.canvas.transition.progress.ProgressPaintable [ProgressPaintable])
(import org.allbinary.graphics.canvas.transition.progress.ProgressEndListener [ProgressEndListener])

