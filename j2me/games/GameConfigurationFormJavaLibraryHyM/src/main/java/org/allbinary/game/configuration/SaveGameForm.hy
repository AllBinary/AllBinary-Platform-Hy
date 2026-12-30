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
; package org.allbinary.game.configuration
(import __future__ [annotations])
(import time)
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import java.lang.JavaRuntimeStatic [lazy_static])
(import org.allbinary.graphics.displayable.screen.CommandForm [CommandForm])
(defclass [java_inherited_overloads] SaveGameForm [CommandForm]
  (setv #^ CommandForm FORM None)
  (defn _java_defaults [self]
    (. (vars self) (setdefault "meUtil" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.MIDPUtil [MIDPUtil])
    (setv self.meUtil (MIDPUtil.getInstance))
    None)
  (defn [staticmethod] createForm [#^ CommandListener commandListener #^ str title #^ BasicColor backgrounBasicColor #^ BasicColor foregroundBasicColor]
    (import javax.microedition.lcdui.CommandListener [CommandListener])
    (import org.allbinary.graphics.color.BasicColor [BasicColor])
    (setv SaveGameForm.FORM (SaveGameForm commandListener title backgrounBasicColor foregroundBasicColor))
    (return SaveGameForm.FORM))
  (defn [staticmethod] getInstance []
    (return SaveGameForm.FORM))
  (defn __init__ [self #^ CommandListener commandListener #^ str title #^ BasicColor backgrounBasicColor #^ BasicColor foregroundBasicColor]
    (__class__._java_defaults self)
    (import javax.microedition.lcdui.CommandListener [CommandListener])
    (import javax.microedition.lcdui.TextField [TextField])
    (import org.allbinary.graphics.color.BasicColor [BasicColor])
    (import org.allbinary.logic.ABSystemWrapper [ABSystemWrapper])
    (. (super) (__init__ commandListener title backgrounBasicColor foregroundBasicColor))
    (__class__._init_fields self)
    (self.logUtil.putF self.commonStrings.START self self.commonStrings.CONSTRUCTOR)
    (setv timeString (str (. (ABSystemWrapper.getInstance) (currentTimeMillis))))
    (self.meUtil.appendItem self (TextField "Name: " timeString 30 TextField.ANY))
    (self.initCommands commandListener)
    None)
  (defn initCommands [self #^ CommandListener cmdListener]
    (import javax.microedition.lcdui.CommandListener [CommandListener])
    (import org.allbinary.game.commands.GameCommandsFactory [GameCommandsFactory])
    (setv gameCommandsFactory (GameCommandsFactory.getInstance))
    (self.removeAllCommands)
    (self.addCommand gameCommandsFactory.SAVE)
    (self.addCommand gameCommandsFactory.CLOSE_AND_SHOW_GAME_CANVAS)
    (self.setCommandListener cmdListener)
    None))

; from javax.microedition.lcdui.CommandListener import CommandListener
; from javax.microedition.lcdui.TextField import TextField
; from org.allbinary.MIDPUtil import MIDPUtil
; from org.allbinary.game.commands.GameCommandsFactory import GameCommandsFactory
; from org.allbinary.graphics.color.BasicColor import BasicColor
; from org.allbinary.logic.ABSystemWrapper import ABSystemWrapper
(defn _SaveGameForm_FORM []
  (return (CommandForm.getNullCommandForm)))

(lazy_static SaveGameForm "FORM" _SaveGameForm_FORM)

