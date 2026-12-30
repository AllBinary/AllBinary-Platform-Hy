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
; package org.allbinary.game.displayable.screen
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_super_call])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(import org.allbinary.graphics.form.item.CustomTextBox [CustomTextBox])
(defclass [java_inherited_overloads] LicenseRegistrationTextBox [CustomTextBox]
  (setv #^ Command DISPLAY_COMMAND None)
  (setv #^ Command SUBMIT_COMMAND None)
  (defn _java_defaults [self]
    (. (vars self) (setdefault "logUtil" None))
    (. (vars self) (setdefault "pleaseWaitPaintable" None))
    (. (vars self) (setdefault "paintable" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.graphics.color.BasicColorFactory [BasicColorFactory])
    (import org.allbinary.graphics.paint.NullPaintable [NullPaintable])
    (import org.allbinary.graphics.paint.SimpleTextPaintable [SimpleTextPaintable])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.pleaseWaitPaintable (SimpleTextPaintable self.commonStrings.PLEASE_WAIT (. (BasicColorFactory.getInstance) WHITE)))
    (setv self.paintable (NullPaintable.getInstance))
    None)
  (defn __init__ [self #^ CommandListener cmdListener #^ BasicColor backgrounBasicColor #^ BasicColor foregroundBasicColor]
    (__class__._java_defaults self)
    (import javax.microedition.lcdui.CommandListener [CommandListener])
    (import javax.microedition.lcdui.Font [Font])
    (import javax.microedition.lcdui.TextField [TextField])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (import org.allbinary.graphics.color.BasicColor [BasicColor])
    (. (super) (__init__ cmdListener "Enter Registration Code:" (. (StringUtil.getInstance) EMPTY_STRING) 60 TextField.ANY (Font.getDefaultFont) backgrounBasicColor foregroundBasicColor))
    (__class__._init_fields self)
    None)
  (defn initCommands [self #^ CommandListener cmdListener]
    (import javax.microedition.lcdui.CommandListener [CommandListener])
    (import org.allbinary.game.commands.GameCommandsFactory [GameCommandsFactory])
    (self.removeAllCommands)
    (self.addCommand (. (GameCommandsFactory.getInstance) CLOSE_AND_SHOW_GAME_CANVAS))
    (self.addCommand (. (GameCommandsFactory.getInstance) TOGGLE_KEYBOARD))
    (self.addCommand LicenseRegistrationTextBox.SUBMIT_COMMAND)
    (self.setCommandListener cmdListener)
    None)
  (defn open [self]
    (import org.allbinary.graphics.paint.NullPaintable [NullPaintable])
    (import org.allbinary.input.event.VirtualKeyboardEventHandler [VirtualKeyboardEventHandler])
    (try
      (setv virtualKeyboardEventHandler (VirtualKeyboardEventHandler.getInstance))
      (virtualKeyboardEventHandler.fireEvent virtualKeyboardEventHandler.SHOW_EVENT)
      (except [e Exception]
        (self.logUtil.put self.commonStrings.EXCEPTION self "open" e)))
    (java_super_call (super) "open")
    (setv self.paintable (NullPaintable.getInstance))
    (self.repaint)
    None)
  (defn close [self]
    (import org.allbinary.input.event.VirtualKeyboardEventHandler [VirtualKeyboardEventHandler])
    (try
      (setv virtualKeyboardEventHandler (VirtualKeyboardEventHandler.getInstance))
      (virtualKeyboardEventHandler.fireEvent virtualKeyboardEventHandler.HIDE_EVENT)
      (except [e Exception]
        (self.logUtil.put self.commonStrings.EXCEPTION self "open" e)))
    (setv self.paintable self.pleaseWaitPaintable)
    (self.repaint)
    (java_super_call (super) "close")
    None)
  (defn paint [self #^ Graphics graphics]
    (import javax.microedition.lcdui.Graphics [Graphics])
    (java_super_call (super) "paint" graphics)
    (self.paintable.paint graphics)
    None)
  (defn submit [self]
    (import javax.microedition.lcdui.CommandListener [CommandListener])
    (setv commandListener (self.getCustomCommandListener))
    (commandListener.commandAction LicenseRegistrationTextBox.SUBMIT_COMMAND self)
    None))

; from javax.microedition.lcdui.Command import Command
; from javax.microedition.lcdui.CommandListener import CommandListener
; from javax.microedition.lcdui.Font import Font
; from javax.microedition.lcdui.Graphics import Graphics
; from javax.microedition.lcdui.TextField import TextField
; from org.allbinary.string.CommonStrings import CommonStrings
; from org.allbinary.logic.string.StringUtil import StringUtil
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.game.commands.GameCommandsFactory import GameCommandsFactory
; from org.allbinary.graphics.color.BasicColor import BasicColor
; from org.allbinary.graphics.color.BasicColorFactory import BasicColorFactory
; from org.allbinary.graphics.paint.NullPaintable import NullPaintable
; from org.allbinary.graphics.paint.Paintable import Paintable
; from org.allbinary.graphics.paint.SimpleTextPaintable import SimpleTextPaintable
; from org.allbinary.input.event.VirtualKeyboardEventHandler import VirtualKeyboardEventHandler
(defn _LicenseRegistrationTextBox_DISPLAY_COMMAND []
  (import javax.microedition.lcdui.Command [Command])
  (import org.allbinary.logic.string.StringUtil [StringUtil])
  (return (Command "Register" (. (StringUtil.getInstance) EMPTY_STRING) Command.SCREEN 3)))

(lazy_static LicenseRegistrationTextBox "DISPLAY_COMMAND" _LicenseRegistrationTextBox_DISPLAY_COMMAND)
(defn _LicenseRegistrationTextBox_SUBMIT_COMMAND []
  (import javax.microedition.lcdui.Command [Command])
  (import org.allbinary.logic.string.StringUtil [StringUtil])
  (return (Command "Submit" (. (StringUtil.getInstance) EMPTY_STRING) Command.SCREEN 3)))

(lazy_static LicenseRegistrationTextBox "SUBMIT_COMMAND" _LicenseRegistrationTextBox_SUBMIT_COMMAND)

