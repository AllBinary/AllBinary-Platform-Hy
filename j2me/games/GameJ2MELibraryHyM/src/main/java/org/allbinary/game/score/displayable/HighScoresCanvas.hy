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
; package org.allbinary.game.score.displayable
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_super_call])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import java.lang.JavaRuntimeStatic [java_bases])
(import org.allbinary.game.displayable.canvas.GameCommandCanvas [GameCommandCanvas])
(import org.allbinary.game.score.HighScoresResultsListener [HighScoresResultsListener])
(defclass [java_inherited_overloads] HighScoresCanvas [#* (java_bases GameCommandCanvas HighScoresResultsListener)]
  (setv #^ str NAME "HighScoresCanvas")
  (defn _java_defaults [self]
    (. (vars self) (setdefault "paintable" None))
    (. (vars self) (setdefault "highScoreCommandsFactory" None))
    (. (vars self) (setdefault "waitPaintable" None))
    (. (vars self) (setdefault "highScoresPaintable" None))
    (. (vars self) (setdefault "highScoresFactoryInterface" None))
    (. (vars self) (setdefault "colorFillPaintable" None))
    (. (vars self) (setdefault "highScoresHelper" None))
    (. (vars self) (setdefault "gameInfo" None))
    (. (vars self) (setdefault "highScoresCanvasInputProcessor" None))
    (. (vars self) (setdefault "currentCommand" None))
    (. (vars self) (setdefault "hasPainted" False))
    None)
  (defn _init_fields [self]
    (import org.allbinary.game.score.HighScoreCommandsFactory [HighScoreCommandsFactory])
    (import org.allbinary.game.score.HighScoresHelperBase [HighScoresHelperBase])
    (import org.allbinary.graphics.color.BasicColorFactory [BasicColorFactory])
    (import org.allbinary.graphics.paint.NullPaintable [NullPaintable])
    (import org.allbinary.graphics.paint.SimpleTextPaintable [SimpleTextPaintable])
    (setv self.paintable (NullPaintable.getInstance))
    (setv self.highScoreCommandsFactory (HighScoreCommandsFactory.getInstance))
    (setv self.waitPaintable (SimpleTextPaintable self.commonStrings.PLEASE_WAIT_FOR_SERVER (. (BasicColorFactory.getInstance) WHITE)))
    (when (not-in "highScoresPaintable" (vars self))
      (setv self.highScoresPaintable None))
    (when (not-in "highScoresFactoryInterface" (vars self))
      (setv self.highScoresFactoryInterface None))
    (when (not-in "colorFillPaintable" (vars self))
      (setv self.colorFillPaintable None))
    (setv self.highScoresHelper (HighScoresHelperBase))
    (when (not-in "gameInfo" (vars self))
      (setv self.gameInfo None))
    (when (not-in "highScoresCanvasInputProcessor" (vars self))
      (setv self.highScoresCanvasInputProcessor None))
    (setv self.currentCommand (get self.highScoreCommandsFactory.HIGH_SCORE_COMMANDS 0))
    (setv self.hasPainted False)
    None)
  (defn __init__ [self #^ CommandListener commandListener #^ AllBinaryGameLayerManager allBinaryGameLayerManager #^ GameInfo gameInfo #^ HighScoresPaintable paintable #^ HighScoresFactoryInterface highScoresFactoryInterface #^ HighScoresCanvasInputProcessorFactoryInterface highScoresCanvasInputProcessorFactoryInterface]
    (__class__._java_defaults self)
    (import org.allbinary.game.score.displayable.HighScoreRunnable [HighScoreRunnable])
    (import javax.microedition.lcdui.CommandListener [CommandListener])
    (import org.allbinary.game.GameInfo [GameInfo])
    (import org.allbinary.game.layer.AllBinaryGameLayerManager [AllBinaryGameLayerManager])
    (import org.allbinary.game.paint.ColorFillPaintableFactory [ColorFillPaintableFactory])
    (import org.allbinary.game.score.HighScoresCanvasInputProcessorFactoryInterface [HighScoresCanvasInputProcessorFactoryInterface])
    (import org.allbinary.game.score.HighScoresFactoryInterface [HighScoresFactoryInterface])
    (import org.allbinary.game.score.HighScoresPaintable [HighScoresPaintable])
    (import org.allbinary.game.score.NoHighScoresFactory [NoHighScoresFactory])
    (import org.allbinary.thread.SecondaryThreadPool [SecondaryThreadPool])
    (. (super) (__init__ commandListener HighScoresCanvas.NAME (allBinaryGameLayerManager.getBackgroundBasicColor) (allBinaryGameLayerManager.getForegroundBasicColor)))
    (__class__._init_fields self)
    (self.logUtil.putF self.commonStrings.START self self.commonStrings.CONSTRUCTOR)
    (setv self.highScoresPaintable paintable)
    (setv self.highScoresFactoryInterface highScoresFactoryInterface)
    (setv self.highScoresCanvasInputProcessor (highScoresCanvasInputProcessorFactoryInterface.getInstance self))
    (setv self.gameInfo gameInfo)
    (self.waitPaintable.setBasicColorP (allBinaryGameLayerManager.getForegroundBasicColor))
    (. (self.getHighScoresPaintable) (setBasicColorP (allBinaryGameLayerManager.getForegroundBasicColor)))
    (setv self.colorFillPaintable (. (ColorFillPaintableFactory.getInstance) (getInstance (allBinaryGameLayerManager.getBackgroundBasicColor) False)))
    (if (= (len (self.highScoresHelper.getHighScoresArray)) (len (. (NoHighScoresFactory.getInstance) NO_HIGH_SCORES)))
      (self.setPaintable self.waitPaintable)
      (do
        (self.logUtil.putF "Show HighScores that are already loaded" self self.commonStrings.CONSTRUCTOR)
        (self.updateCommand self.currentCommand)
        (self.setPaintable (self.getHighScoresPaintable))))
    (. (SecondaryThreadPool.getInstance) (runTask (HighScoreRunnable self)))
    None)
  (defn initCommands [self #^ CommandListener cmdListener]
    (import javax.microedition.lcdui.CommandListener [CommandListener])
    (import org.allbinary.game.commands.GameCommandsFactory [GameCommandsFactory])
    (self.removeAllCommands)
    (self.addCommand (. (GameCommandsFactory.getInstance) CLOSE_AND_SHOW_GAME_CANVAS))
    (self.setCommandListener cmdListener)
    None)
  (defn open [self]
    (java_super_call (super) "open")
    (self.highScoresCanvasInputProcessor.open)
    None)
  (defn close [self]
    (java_super_call (super) "close")
    (self.highScoresCanvasInputProcessor.close)
    None)
  (defn paint [self #^ Graphics graphics]
    (import javax.microedition.lcdui.Graphics [Graphics])
    (self.colorFillPaintable.paint graphics)
    (self.paintable.paint graphics)
    (when (is-not self.waitPaintable self.paintable)
      (self.highScoresCanvasInputProcessor.paint graphics))
    (java_super_call (super) "paint" graphics)
    (setv self.hasPainted True)
    None)
  (defn executeUpdate [self]
    (try
      (self.highScoresFactoryInterface.fetchHighScores (self.getGameInfo) self)
      (except [e Exception]
        (self.logUtil.put self.commonStrings.EXCEPTION self self.commonStrings.UPDATE e)))
    None)
  (defn getHighScoresPaintable [self]
    (import org.allbinary.game.score.HighScoresPaintable [HighScoresPaintable])
    (return self.highScoresPaintable))
  (defn setHighScoresArray [self #^ (get list HighScores) highScoresArray]
    (import org.allbinary.game.score.HighScores [HighScores])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (try
      (if (is-not highScoresArray None)
        (self.logUtil.putF (str (. (StringMaker) (append self.commonStrings.START) (appendint (len highScoresArray)))) self "setHighScoresArray")
        (self.logUtil.putF self.commonStrings.START self "setHighScoresArray"))
      (self.highScoresHelper.setHighScoresArray highScoresArray)
      (self.updateCommand self.currentCommand)
      (self.setPaintable (self.getHighScoresPaintable))
      (except [e Exception]
        (self.logUtil.put self.commonStrings.EXCEPTION self self.commonStrings.UPDATE e)))
    None)
  (defn updateCommand [self #^ Command command]
    (import javax.microedition.lcdui.Command [Command])
    (import org.allbinary.game.commands.GameCommandsFactory [GameCommandsFactory])
    (import org.allbinary.game.score.HighScores [HighScores])
    (import org.allbinary.game.score.NullHighScoresSingletonFactory [NullHighScoresSingletonFactory])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (self.logUtil.putF (str (. (StringMaker) (append self.commonStrings.START) (append (self.stringUtil.toString command)))) self self.commonStrings.UPDATE)
    (setv gameCommandsFactory (GameCommandsFactory.getInstance))
    (when (self.highScoreCommandsFactory.isHighScoreCommand command)
      (setv index (self.highScoreCommandsFactory.getIndex command))
      (setv nextIndex (if (and (<= (setx _jw (+ index 1)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))
      (setv highScoresArray (self.highScoresHelper.getHighScoresArray))
      (when (>= nextIndex (len highScoresArray))
        (setv nextIndex 0))
      (if (> (len highScoresArray) 0)
        (. (self.getHighScoresPaintable) (setHighScores (get highScoresArray index)))
        (. (self.getHighScoresPaintable) (setHighScores (NullHighScoresSingletonFactory.getInstance))))
      (when (!= index nextIndex)
        (self.removeAllCommands)
        (self.addCommand gameCommandsFactory.CLOSE_AND_SHOW_GAME_CANVAS)
        (self.addCommand (get self.highScoreCommandsFactory.HIGH_SCORE_COMMANDS nextIndex))))
    (setv self.currentCommand command)
    (self.close)
    (java_super_call (super) "initMenu")
    (self.open)
    (self.repaintBehavior.onChangeRepaint self)
    None)
  (defn getGameInfo [self]
    (import org.allbinary.game.GameInfo [GameInfo])
    (return self.gameInfo))
  (defn setPaintable [self #^ Paintable paintable]
    (import org.allbinary.graphics.paint.Paintable [Paintable])
    (setv self.paintable paintable)
    (self.repaintBehavior.onChangeRepaint self)
    None))

; from javax.microedition.lcdui.Command import Command
; from javax.microedition.lcdui.CommandListener import CommandListener
; from javax.microedition.lcdui.Graphics import Graphics
; from org.allbinary.game.GameInfo import GameInfo
; from org.allbinary.game.commands.GameCommandsFactory import GameCommandsFactory
; from org.allbinary.game.layer.AllBinaryGameLayerManager import AllBinaryGameLayerManager
; from org.allbinary.game.paint.ColorFillBasePaintable import ColorFillBasePaintable
; from org.allbinary.game.paint.ColorFillPaintableFactory import ColorFillPaintableFactory
; from org.allbinary.game.score.HighScoreCommandsFactory import HighScoreCommandsFactory
; from org.allbinary.game.score.HighScores import HighScores
; from org.allbinary.game.score.HighScoresCanvasInputProcessor import HighScoresCanvasInputProcessor
; from org.allbinary.game.score.HighScoresCanvasInputProcessorFactoryInterface import HighScoresCanvasInputProcessorFactoryInterface
; from org.allbinary.game.score.HighScoresFactoryInterface import HighScoresFactoryInterface
; from org.allbinary.game.score.HighScoresHelperBase import HighScoresHelperBase
; from org.allbinary.game.score.HighScoresPaintable import HighScoresPaintable
; from org.allbinary.game.score.NoHighScoresFactory import NoHighScoresFactory
; from org.allbinary.game.score.NullHighScoresSingletonFactory import NullHighScoresSingletonFactory
; from org.allbinary.graphics.color.BasicColorFactory import BasicColorFactory
; from org.allbinary.graphics.paint.NullPaintable import NullPaintable
; from org.allbinary.graphics.paint.Paintable import Paintable
; from org.allbinary.graphics.paint.SimpleTextPaintable import SimpleTextPaintable
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.string.CommonStrings import CommonStrings
; from org.allbinary.thread.SecondaryThreadPool import SecondaryThreadPool

