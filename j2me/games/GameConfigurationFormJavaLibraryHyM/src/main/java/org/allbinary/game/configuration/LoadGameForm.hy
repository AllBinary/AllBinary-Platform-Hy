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
(defclass [java_inherited_overloads] LoadGameForm [CommandForm]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "meUtil" None))
    (. (vars self) (setdefault "areChoices" False))
    None)
  (defn _init_fields [self]
    (import org.allbinary.MIDPUtil [MIDPUtil])
    (setv self.meUtil (MIDPUtil.getInstance))
    (when (not-in "areChoices" (vars self))
      (setv self.areChoices False))
    None)
  (defn __init__ [self #^ CommandListener commandListener #^ str title #^ BasicColor backgrounBasicColor #^ BasicColor foregroundBasicColor]
    (__class__._java_defaults self)
    (import javax.microedition.lcdui.CommandListener [CommandListener])
    (import org.allbinary.graphics.color.BasicColor [BasicColor])
    (. (super) (__init__ commandListener title backgrounBasicColor foregroundBasicColor))
    (__class__._init_fields self)
    (self.logUtil.putF self.commonStrings.START self self.commonStrings.CONSTRUCTOR)
    (self.update)
    (self.initCommands commandListener)
    None)
  (defn initCommands [self #^ CommandListener cmdListener]
    (import javax.microedition.lcdui.CommandListener [CommandListener])
    (import org.allbinary.game.commands.GameCommandsFactory [GameCommandsFactory])
    (setv gameCommandsFactory (GameCommandsFactory.getInstance))
    (self.removeAllCommands)
    (self.addCommand gameCommandsFactory.LOAD_FILE)
    (self.addCommand gameCommandsFactory.DELETE_FILE)
    (self.addCommand gameCommandsFactory.CLOSE_AND_SHOW_GAME_CANVAS)
    (self.setCommandListener cmdListener)
    None)
  (defn update [self]
    (import javax.microedition.lcdui.Choice [Choice])
    (import javax.microedition.lcdui.Item [Item])
    (import javax.microedition.lcdui.StringItem [StringItem])
    (import org.allbinary.game.configuration.persistance.GamePersistanceSingleton [GamePersistanceSingleton])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (setv list_ (. (GamePersistanceSingleton.getInstance) (getIds)))
    (self.deleteAll)
    (if (> (list_.size) 0)
      (do
        (self.add list_ "Select A Saved Game" Choice.EXCLUSIVE)
        (setv self.areChoices True))
      (do
        (self.meUtil.appendItem self (StringItem "No Saved Games" (. (StringUtil.getInstance) EMPTY_STRING) Item.PLAIN))
        (setv self.areChoices False)))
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
    (setv METHOD_NAME "getChoiceGroup")
    (setv ADDING_CHOICE "Adding Choice: ")
    (setv choiceGroup (ChoiceGroup name option (. (StringUtil.getInstance) (getArrayInstance)) NullImage.NULL_IMAGE_ARRAY))
    (setv size (list_.size))
    (for [index (range 0 size)]
      (setv anyType (get list_.objectArray index))
      (self.logUtil.putF (str (. (StringMaker) (append ADDING_CHOICE) (append (str anyType)))) self METHOD_NAME)
      (choiceGroup.append (str anyType) NullImage.NULL_IMAGE))
    (return choiceGroup))
  (defn getSelectedId [self]
    (import javax.microedition.lcdui.ChoiceGroup [ChoiceGroup])
    (if self.areChoices
      (do
        (setv choiceGroup (self.get 0))
        (return (choiceGroup.getSelectedIndex)))
      (return (- 1)))
    None)
  (defn getSelectedText [self]
    (import javax.microedition.lcdui.ChoiceGroup [ChoiceGroup])
    (if self.areChoices
      (do
        (setv choiceGroup (self.get 0))
        (setv value (int (int (choiceGroup.getString (choiceGroup.getSelectedIndex)))))
        (return value))
      (return (- 1)))
    None))

; from javax.microedition.lcdui.Choice import Choice
; from javax.microedition.lcdui.ChoiceGroup import ChoiceGroup
; from javax.microedition.lcdui.CommandListener import CommandListener
; from javax.microedition.lcdui.Item import Item
; from javax.microedition.lcdui.NullImage import NullImage
; from javax.microedition.lcdui.StringItem import StringItem
; from org.allbinary.MIDPUtil import MIDPUtil
; from org.allbinary.game.commands.GameCommandsFactory import GameCommandsFactory
; from org.allbinary.game.configuration.persistance.GamePersistanceSingleton import GamePersistanceSingleton
; from org.allbinary.graphics.color.BasicColor import BasicColor
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.logic.string.StringUtil import StringUtil
; from org.allbinary.util.BasicArrayList import BasicArrayList

