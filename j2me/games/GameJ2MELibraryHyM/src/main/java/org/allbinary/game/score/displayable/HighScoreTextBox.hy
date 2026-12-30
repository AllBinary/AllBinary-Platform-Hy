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
(import java.lang.JavaRuntimeStatic [java_predicate])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import org.allbinary.graphics.form.item.CustomTextBox [CustomTextBox])
(defclass [java_inherited_overloads] HighScoreTextBox [CustomTextBox]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "virtualKeyboardEventHandler" None))
    (. (vars self) (setdefault "highScoreUtil" None))
    (. (vars self) (setdefault "pleaseWait" None))
    (. (vars self) (setdefault "paintable" None))
    (. (vars self) (setdefault "submitted" False))
    None)
  (defn _init_fields [self]
    (import org.allbinary.graphics.color.BasicColorFactory [BasicColorFactory])
    (import org.allbinary.graphics.paint.NullPaintable [NullPaintable])
    (import org.allbinary.graphics.paint.SimpleTextPaintable [SimpleTextPaintable])
    (import org.allbinary.input.event.VirtualKeyboardEventHandler [VirtualKeyboardEventHandler])
    (setv self.virtualKeyboardEventHandler (VirtualKeyboardEventHandler.getInstance))
    (when (not-in "highScoreUtil" (vars self))
      (setv self.highScoreUtil None))
    (setv self.pleaseWait (SimpleTextPaintable self.commonStrings.PLEASE_WAIT (. (BasicColorFactory.getInstance) WHITE)))
    (setv self.paintable (NullPaintable.getInstance))
    (setv self.submitted False)
    None)
  (defn __init__ [self #^ HighScoresFactoryInterface highScoresFactoryInterface #^ HighScoresHelperBaseInterface highScoresHelper #^ AbeClientInformationInterface abeClientInformation #^ GameInfo gameInfo #^ CommandListener cmdListener #^ str name #^ HighScore highScore #^ BasicColor backgrounBasicColor #^ BasicColor foregroundBasicColor]
    (__class__._java_defaults self)
    (import org.allbinary.game.score.displayable.HighScoreUtil [HighScoreUtil])
    (import javax.microedition.lcdui.CommandListener [CommandListener])
    (import javax.microedition.lcdui.Font [Font])
    (import javax.microedition.lcdui.TextField [TextField])
    (import org.allbinary.game.GameInfo [GameInfo])
    (import org.allbinary.game.score.HighScore [HighScore])
    (import org.allbinary.game.score.HighScoresHelperBaseInterface [HighScoresHelperBaseInterface])
    (import org.allbinary.game.score.HighScoresFactoryInterface [HighScoresFactoryInterface])
    (import org.allbinary.graphics.color.BasicColor [BasicColor])
    (import org.allbinary.logic.system.os.GenericOperatingSystem [GenericOperatingSystem])
    (import org.allbinary.logic.system.os.OperatingSystemFactory [OperatingSystemFactory])
    (import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface [AbeClientInformationInterface])
    (import org.allbinary.logic.system.security.licensing.InApplicationPurchaseFactory [InApplicationPurchaseFactory])
    (. (super) (__init__ cmdListener "New High Score Enter Name:" name 12 TextField.ANY (Font.getDefaultFont) backgrounBasicColor foregroundBasicColor))
    (__class__._init_fields self)
    (setv self.highScoreUtil (HighScoreUtil highScoresFactoryInterface highScoresHelper abeClientInformation gameInfo cmdListener name highScore))
    (setv operatingSystemInterface (. (OperatingSystemFactory.getInstance) (getOperatingSystemInstance)))
    (when (java_predicate operatingSystemInterface "isOverScan")
      (setv username (. (InApplicationPurchaseFactory.getInstance) (getUserName)))
      (. (self.getTextFieldItem) (setString username)))
    None)
  (defn initCommands [self #^ CommandListener cmdListener]
    (import org.allbinary.game.score.displayable.HighScoreUtil [HighScoreUtil])
    (import javax.microedition.lcdui.CommandListener [CommandListener])
    (import org.allbinary.PostGameCommandFactory [PostGameCommandFactory])
    (self.removeAllCommands)
    (. (PostGameCommandFactory.getInstance) (addCommands self))
    (self.addCommand HighScoreUtil.SUBMIT_TEXTBOX_COMMAND)
    (self.setCommandListener cmdListener)
    None)
  (defn open [self]
    (import org.allbinary.graphics.paint.NullPaintable [NullPaintable])
    (self.virtualKeyboardEventHandler.open)
    (setv self.paintable (NullPaintable.getInstance))
    (java_super_call (super) "open")
    None)
  (defn close [self]
    (import org.allbinary.game.score.displayable.HighScoreUtil [HighScoreUtil])
    (import org.allbinary.graphics.paint.NullPaintable [NullPaintable])
    (self.virtualKeyboardEventHandler.close)
    (setv self.paintable self.pleaseWait)
    (self.repaintBehavior.onChangeRepaint self)
    (java_super_call (super) "close")
    (self.removeCommand HighScoreUtil.SUBMIT_TEXTBOX_COMMAND)
    (self.update)
    (if self.submitted
      (self.highScoreUtil.saveHighScore)
      None)
    (setv self.paintable (NullPaintable.getInstance))
    (self.repaintBehavior.onChangeRepaint self)
    None)
  (defn update [self]
    (setv name (. (self.getTextFieldItem) (getString)))
    (self.highScoreUtil.update name)
    (java_super_call (super) "update")
    None)
  (defn paint [self #^ Graphics graphics]
    (import javax.microedition.lcdui.Graphics [Graphics])
    (java_super_call (super) "paint" graphics)
    (self.paintable.paint graphics)
    None)
  (defn saveHighScore [self]
    (self.highScoreUtil.saveHighScore)
    None)
  (defn submit [self]
    (self.highScoreUtil.submit self)
    None))

; from javax.microedition.lcdui.CommandListener import CommandListener
; from javax.microedition.lcdui.Font import Font
; from javax.microedition.lcdui.Graphics import Graphics
; from javax.microedition.lcdui.TextField import TextField
; from org.allbinary.PostGameCommandFactory import PostGameCommandFactory
; from org.allbinary.game.GameInfo import GameInfo
; from org.allbinary.game.score.HighScore import HighScore
; from org.allbinary.game.score.HighScoresHelperBaseInterface import HighScoresHelperBaseInterface
; from org.allbinary.game.score.HighScoresFactoryInterface import HighScoresFactoryInterface
; from org.allbinary.graphics.color.BasicColor import BasicColor
; from org.allbinary.graphics.color.BasicColorFactory import BasicColorFactory
; from org.allbinary.graphics.paint.NullPaintable import NullPaintable
; from org.allbinary.graphics.paint.Paintable import Paintable
; from org.allbinary.graphics.paint.SimpleTextPaintable import SimpleTextPaintable
; from org.allbinary.input.event.VirtualKeyboardEventHandler import VirtualKeyboardEventHandler
; from org.allbinary.logic.system.os.GenericOperatingSystem import GenericOperatingSystem
; from org.allbinary.logic.system.os.OperatingSystemFactory import OperatingSystemFactory
; from org.allbinary.logic.system.security.licensing.AbeClientInformationInterface import AbeClientInformationInterface
; from org.allbinary.logic.system.security.licensing.InApplicationPurchaseFactory import InApplicationPurchaseFactory

