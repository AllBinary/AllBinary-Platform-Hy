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
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(import org.allbinary.graphics.displayable.screen.CommandForm [CommandForm])
(defclass [java_inherited_overloads] InGameOptionsForm [CommandForm]
  (setv #^ Command DISPLAY None)
  (setv #^ Command SAVE None)
  (setv #^ Command DEFAULT None)
  (defn __init__ [self #^ CommandListener commandListener #^ str title #^ BasicColor backgrounBasicColor #^ BasicColor foregroundBasicColor]
    (import javax.microedition.lcdui.Choice [Choice])
    (import javax.microedition.lcdui.CommandListener [CommandListener])
    (import org.allbinary.game.configuration.feature.GameFeatureFormUtil [GameFeatureFormUtil])
    (import org.allbinary.game.configuration.feature.InGameFeatureChoiceGroups [InGameFeatureChoiceGroups])
    (import org.allbinary.graphics.color.BasicColor [BasicColor])
    (. (super) (__init__ commandListener title backgrounBasicColor foregroundBasicColor))
    (self.logUtil.putF self.commonStrings.START self self.commonStrings.CONSTRUCTOR)
    (setv gameFeatureFormUtil (GameFeatureFormUtil.getInstance))
    (gameFeatureFormUtil.addChoiceGroup self (. (InGameFeatureChoiceGroups.getExclusiveInstance) (get)) Choice.EXCLUSIVE)
    (gameFeatureFormUtil.addChoiceGroup self (. (InGameFeatureChoiceGroups.getMultipleInstance) (get)) Choice.MULTIPLE)
    (self.initCommands commandListener)
    None)
  (defn initCommands [self #^ CommandListener cmdListener]
    (import javax.microedition.lcdui.CommandListener [CommandListener])
    (import org.allbinary.game.commands.GameCommandsFactory [GameCommandsFactory])
    (self.removeAllCommands)
    (self.addCommand (. (GameCommandsFactory.getInstance) CLOSE_AND_SHOW_GAME_CANVAS))
    (self.addCommand InGameOptionsForm.DEFAULT)
    (self.setCommandListener cmdListener)
    None))

; from javax.microedition.lcdui.Choice import Choice
; from javax.microedition.lcdui.Command import Command
; from javax.microedition.lcdui.CommandListener import CommandListener
; from org.allbinary.game.commands.GameCommandsFactory import GameCommandsFactory
; from org.allbinary.game.configuration.feature.GameFeatureFormUtil import GameFeatureFormUtil
; from org.allbinary.game.configuration.feature.InGameFeatureChoiceGroups import InGameFeatureChoiceGroups
; from org.allbinary.graphics.color.BasicColor import BasicColor
; from org.allbinary.logic.string.StringUtil import StringUtil
(defn _InGameOptionsForm_DISPLAY []
  (import javax.microedition.lcdui.Command [Command])
  (import org.allbinary.logic.string.StringUtil [StringUtil])
  (return (Command "Options In Game" (. (StringUtil.getInstance) EMPTY_STRING) Command.SCREEN 1)))

(lazy_static InGameOptionsForm "DISPLAY" _InGameOptionsForm_DISPLAY)
(defn _InGameOptionsForm_SAVE []
  (import javax.microedition.lcdui.Command [Command])
  (import org.allbinary.logic.string.StringUtil [StringUtil])
  (return (Command "Save" (. (StringUtil.getInstance) EMPTY_STRING) Command.SCREEN 1)))

(lazy_static InGameOptionsForm "SAVE" _InGameOptionsForm_SAVE)
(defn _InGameOptionsForm_DEFAULT []
  (import javax.microedition.lcdui.Command [Command])
  (import org.allbinary.logic.string.StringUtil [StringUtil])
  (return (Command "Default" (. (StringUtil.getInstance) EMPTY_STRING) Command.SCREEN 1)))

(lazy_static InGameOptionsForm "DEFAULT" _InGameOptionsForm_DEFAULT)

