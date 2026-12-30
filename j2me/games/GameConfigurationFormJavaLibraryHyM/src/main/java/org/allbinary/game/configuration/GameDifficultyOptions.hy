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
(import java.lang.JavaRuntimeStatic [java_super_call])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import java.lang.JavaRuntimeStatic [java_index_of java_trim java_new_string java_string_call java_parse_int])
(import org.allbinary.graphics.displayable.screen.CommandForm [CommandForm])
(defclass [java_inherited_overloads] GameDifficultyOptions [CommandForm]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "meUtil" None))
    (. (vars self) (setdefault "list_" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.MIDPUtil [MIDPUtil])
    (setv self.meUtil (MIDPUtil.getInstance))
    (when (not-in "list_" (vars self))
      (setv self.list_ None))
    None)
  (defn __init__ [self #^ CommandListener commandListener #^ str title #^ BasicArrayList list_ #^ BasicColor backgrounBasicColor #^ BasicColor foregroundBasicColor]
    (__class__._java_defaults self)
    (import javax.microedition.lcdui.CommandListener [CommandListener])
    (import org.allbinary.game.configuration.persistance.GameDifficultyFactory [GameDifficultyFactory])
    (import org.allbinary.graphics.color.BasicColor [BasicColor])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (. (super) (__init__ commandListener title backgrounBasicColor foregroundBasicColor))
    (__class__._init_fields self)
    (self.logUtil.putF self.commonStrings.START self self.commonStrings.CONSTRUCTOR)
    (setv self.list_ list_)
    (self.update)
    (self.initCommands commandListener)
    (setv gameDifficultyFactory (GameDifficultyFactory.getInstance))
    (self.setSelectedId (gameDifficultyFactory.getLevel))
    None)
  (defn open [self]
    (java_super_call (super) "open")
    None)
  (defn close [self]
    (java_super_call (super) "close")
    (self.save)
    None)
  (defn save [self]
    (import org.allbinary.game.configuration.persistance.GameDifficultyFactory [GameDifficultyFactory])
    (setv gameDifficultyFactory (GameDifficultyFactory.getInstance))
    (gameDifficultyFactory.setLevel (self.getSelectedId))
    None)
  (defn initCommands [self #^ CommandListener cmdListener]
    (import javax.microedition.lcdui.CommandListener [CommandListener])
    (import org.allbinary.game.commands.GameCommandsFactory [GameCommandsFactory])
    (setv gameCommandsFactory (GameCommandsFactory.getInstance))
    (self.removeAllCommands)
    (self.addCommand gameCommandsFactory.CLOSE_AND_SHOW_GAME_CANVAS)
    (self.setCommandListener cmdListener)
    None)
  (defn update [self]
    (import javax.microedition.lcdui.Choice [Choice])
    (self.deleteAll)
    (self.add self.list_ "Difficulty" Choice.EXCLUSIVE)
    (java_super_call (super) "update")
    None)
  (defn add [self #^ BasicArrayList list_ #^ str name #^ int option]
    (import javax.microedition.lcdui.ChoiceGroup [ChoiceGroup])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (setv choiceGroup (self.getChoiceGroup list_ name option))
    (when (> (list_.size) 0)
      (choiceGroup.setSelectedIndex 0 True))
    (self.meUtil.appendItem self choiceGroup)
    None)
  (defn getChoiceGroup [self #^ BasicArrayList list_ #^ str name #^ int option]
    (import javax.microedition.lcdui.ChoiceGroup [ChoiceGroup])
    (import javax.microedition.lcdui.NullImage [NullImage])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (setv METHOD_NAME "addChoiceGroup")
    (setv NAME "Adding Choice: ")
    (setv choiceGroup (ChoiceGroup name option (. (StringUtil.getInstance) (getArrayInstance)) NullImage.NULL_IMAGE_ARRAY))
    (setv size (list_.size))
    (setv anyType None)
    (for [index (range 0 size)]
      (setv anyType (get list_.objectArray index))
      (self.logUtil.putF (str (. (StringMaker) (append NAME) (append (str anyType)))) self METHOD_NAME)
      (choiceGroup.append (str anyType) NullImage.NULL_IMAGE))
    (return choiceGroup))
  (defn setSelectedId [self #^ int id]
    (import javax.microedition.lcdui.ChoiceGroup [ChoiceGroup])
    (setv choiceGroup (self.get 0))
    (choiceGroup.setSelectedIndex id True)
    None)
  (defn getSelectedId [self]
    (import javax.microedition.lcdui.ChoiceGroup [ChoiceGroup])
    (setv choiceGroup (self.get 0))
    (return (choiceGroup.getSelectedIndex)))
  (defn getSelectedText [self]
    (import javax.microedition.lcdui.ChoiceGroup [ChoiceGroup])
    (setv choiceGroup (self.get 0))
    (setv value (int (int (choiceGroup.getString (choiceGroup.getSelectedIndex)))))
    (return value)))

; from javax.microedition.lcdui.Choice import Choice
; from javax.microedition.lcdui.ChoiceGroup import ChoiceGroup
; from javax.microedition.lcdui.CommandListener import CommandListener
; from javax.microedition.lcdui.NullImage import NullImage
; from org.allbinary.MIDPUtil import MIDPUtil
; from org.allbinary.game.commands.GameCommandsFactory import GameCommandsFactory
; from org.allbinary.game.configuration.persistance.GameDifficultyFactory import GameDifficultyFactory
; from org.allbinary.graphics.color.BasicColor import BasicColor
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.logic.string.StringUtil import StringUtil
; from org.allbinary.util.BasicArrayList import BasicArrayList

