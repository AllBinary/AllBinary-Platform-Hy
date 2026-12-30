; 
; AllBinary Open License Version 1 
; Copyright (c) 2002 AllBinary 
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
; package org.allbinary.graphics.displayable.screen
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_super_call])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(import java.lang.JavaRuntimeStatic [java_bases])
(import javax.microedition.lcdui.Form [Form])
(import org.allbinary.game.displayable.canvas.MenuListener [MenuListener])
(import org.allbinary.graphics.displayable.command.MyCommandInterface [MyCommandInterface])
(defclass [java_inherited_overloads] CommandForm [#* (java_bases Form MyCommandInterface MenuListener)]
  (setv #^ object NULL_COMMAND_FORM None)
  (defn _java_defaults [self]
    (. (vars self) (setdefault "logUtil" None))
    (. (vars self) (setdefault "commonStrings" None))
    (. (vars self) (setdefault "repaintProcessor" None))
    (. (vars self) (setdefault "commandStack" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.commonStrings (CommonStrings.getInstance))
    (setv self.repaintProcessor (. (ScreenRepaintProcessorFactory.getInstance) (create self)))
    (when (not-in "commandStack" (vars self))
      (setv self.commandStack None))
    None)
  (defn [staticmethod] getNullCommandForm []
    (import javax.microedition.lcdui.NullCommandListener [NullCommandListener])
    (import org.allbinary.graphics.color.BasicColorFactory [BasicColorFactory])
    (import org.allbinary.logic.NullUtil [NullUtil])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (when (is CommandForm.NULL_COMMAND_FORM (. (NullUtil.getInstance) NULL_OBJECT))
      (setv CommandForm.NULL_COMMAND_FORM (CommandForm NullCommandListener.NULL_COMMAND_LISTENER (. (StringUtil.getInstance) EMPTY_STRING) (. (BasicColorFactory.getInstance) BLACK) (. (BasicColorFactory.getInstance) WHITE))))
    (return CommandForm.NULL_COMMAND_FORM))
  (defn __init__ [self #^ CommandListener commandListener #^ str formTitle #^ BasicColor backgrounBasicColor #^ BasicColor foregroundBasicColor]
    (__class__._java_defaults self)
    (import javax.microedition.lcdui.CommandListener [CommandListener])
    (import org.allbinary.graphics.color.BasicColor [BasicColor])
    (import org.allbinary.logic.StdUtil [StdUtil])
    (. (super) (__init__ formTitle))
    (__class__._init_fields self)
    (setv self.commandStack (. (StdUtil.getInstance) (createStack)))
    (try
      (self.repaintProcessor.process)
      (except [e Exception]
        (self.logUtil.put self.commonStrings.EXCEPTION self self.commonStrings.CONSTRUCTOR e)))
    None)
  (defn initCommands [self #^ CommandListener cmdListener]
    (import javax.microedition.lcdui.CommandListener [CommandListener])
    None)
  (defn open [self]
    (self.logUtil.putF self.commonStrings.START self "open")
    None)
  (defn close [self]
    (self.logUtil.putF self.commonStrings.START self self.commonStrings.CLOSE)
    None)
  (defn update [self]
    (self.repaintProcessor.process)
    None)
  (defn getSourceId [self]
    (return 0))
  (defn addCommand [self #^ Command command]
    (import javax.microedition.lcdui.Command [Command])
    (self.commandStack.push command)
    (java_super_call (super) "addCommand" command)
    None)
  (defn removeAllCommands [self]
    (import javax.microedition.lcdui.Command [Command])
    (setv size (self.commandStack.size))
    (for [index (range 0 size)]
      (java_super_call (super) "removeCommand" (self.commandStack.pop)))
    None))

; from javax.microedition.lcdui.Command import Command
; from javax.microedition.lcdui.CommandListener import CommandListener
; from javax.microedition.lcdui.NullCommandListener import NullCommandListener
; from org.allbinary.canvas.Processor import Processor
; from org.allbinary.graphics.color.BasicColor import BasicColor
; from org.allbinary.graphics.color.BasicColorFactory import BasicColorFactory
; from org.allbinary.logic.NullUtil import NullUtil
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.string.StringUtil import StringUtil
; from org.allbinary.string.CommonStrings import CommonStrings
; from org.allbinary.logic.StdUtil import StdUtil
; from org.allbinary.util.ABStack import ABStack
(import org.allbinary.graphics.displayable.screen.ScreenRepaintProcessorFactory [ScreenRepaintProcessorFactory])
(defn _CommandForm_NULL_COMMAND_FORM []
  (import org.allbinary.logic.NullUtil [NullUtil])
  (return (. (NullUtil.getInstance) NULL_OBJECT)))

(lazy_static CommandForm "NULL_COMMAND_FORM" _CommandForm_NULL_COMMAND_FORM)

