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
(import java.lang.JavaRuntimeStatic [java_super_call])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import java.lang.JavaRuntimeStatic [lazy_static])
(import java.lang.JavaRuntimeStatic [java_bases])
(import org.allbinary.game.input.mapping.InputMappingInterface [InputMappingInterface])
(import org.allbinary.game.displayable.canvas.GameCommandCanvas [GameCommandCanvas])
(defclass [java_inherited_overloads] GameInputMappingCanvas [#* (java_bases GameCommandCanvas InputMappingInterface)]
  (setv #^ str NAME "GameInputMappingCanvas")
  (setv #^ Command DISPLAY None)
  (setv #^ Command DEFAULT None)
  (defn _java_defaults [self]
    (. (vars self) (setdefault "paintable" None))
    (. (vars self) (setdefault "helpPaintable" None))
    (. (vars self) (setdefault "colorFillPaintable" None))
    (. (vars self) (setdefault "inputMapping" None))
    (. (vars self) (setdefault "NONE" None))
    (. (vars self) (setdefault "abeClientInformation" None))
    (. (vars self) (setdefault "selectedGameKey" None))
    (. (vars self) (setdefault "selectedInput" None))
    (. (vars self) (setdefault "inputFactory" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.game.input.GameKeyFactory [GameKeyFactory])
    (import org.allbinary.game.input.InputFactory [InputFactory])
    (when (not-in "paintable" (vars self))
      (setv self.paintable None))
    (when (not-in "helpPaintable" (vars self))
      (setv self.helpPaintable None))
    (when (not-in "colorFillPaintable" (vars self))
      (setv self.colorFillPaintable None))
    (when (not-in "inputMapping" (vars self))
      (setv self.inputMapping None))
    (setv self.NONE (. (GameKeyFactory.getInstance) NONE))
    (when (not-in "abeClientInformation" (vars self))
      (setv self.abeClientInformation None))
    (setv self.selectedGameKey self.NONE)
    (setv self.selectedInput self.NONE)
    (setv self.inputFactory (InputFactory.getInstance))
    None)
  (defn __init__ [self #^ AbeClientInformationInterface abeClientInformation #^ CommandListener commandListener #^ AllBinaryGameLayerManager allBinaryGameLayerManager #^ HelpPaintable helpPaintable]
    (__class__._java_defaults self)
    (import javax.microedition.lcdui.CommandListener [CommandListener])
    (import org.allbinary.game.input.PlatformInputMappingFactory [PlatformInputMappingFactory])
    (import org.allbinary.game.layer.AllBinaryGameLayerManager [AllBinaryGameLayerManager])
    (import org.allbinary.game.paint.ColorFillPaintableFactory [ColorFillPaintableFactory])
    (import org.allbinary.game.paint.help.HelpPaintable [HelpPaintable])
    (import org.allbinary.game.paint.help.InputMappingHelpPaintable [InputMappingHelpPaintable])
    (import org.allbinary.graphics.paint.ProcessPaintable [ProcessPaintable])
    (import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface [AbeClientInformationInterface])
    (. (super) (__init__ commandListener GameInputMappingCanvas.NAME (allBinaryGameLayerManager.getBackgroundBasicColor) (allBinaryGameLayerManager.getForegroundBasicColor)))
    (__class__._init_fields self)
    (self.logUtil.putF self.commonStrings.START self self.commonStrings.CONSTRUCTOR)
    (when (is helpPaintable None)
      (raise (Exception "Help Paintable Exception")))
    (setv self.abeClientInformation abeClientInformation)
    (setv self.helpPaintable helpPaintable)
    (setv self.inputMapping (. (PlatformInputMappingFactory.getInstance) (getPersistentInputMappingInstance)))
    (setv self.paintable (ProcessPaintable))
    (setv self.colorFillPaintable (. (ColorFillPaintableFactory.getInstance) (getInstance (allBinaryGameLayerManager.getBackgroundBasicColor) False)))
    None)
  (defn close [self]
    (java_super_call (super) "close")
    (self.paintable.process)
    (setv self.selectedGameKey self.NONE)
    (setv self.selectedInput self.NONE)
    (self.update)
    None)
  (defn initCommands [self #^ CommandListener cmdListener]
    (import org.allbinary.game.displayable.canvas.GameInputMappingInstructionsCanvas [GameInputMappingInstructionsCanvas])
    (import javax.microedition.lcdui.CommandListener [CommandListener])
    (import org.allbinary.game.commands.GameCommandsFactory [GameCommandsFactory])
    (self.removeAllCommands)
    (self.addCommand (. (GameCommandsFactory.getInstance) CLOSE_AND_SHOW_GAME_CANVAS))
    (self.addCommand GameInputMappingCanvas.DEFAULT)
    (self.addCommand GameInputMappingInstructionsCanvas.DISPLAY)
    (self.setCommandListener cmdListener)
    None)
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
    (self.addGameKey keyCode False)
    (java_super_call (super) "keyPressedByDevice" keyCode 0)
    None)
  (defn addGameKey [self #^ int keyCode #^ bool repeated]
    (import org.allbinary.game.input.GameKey [GameKey])
    (import org.allbinary.game.input.Input [Input])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (try
      (self.logUtil.putF (str (. (StringMaker) (append "Raw Device Key Code: ") (append (format (& keyCode 0xffffffff) "x")))) self self.gameInputStrings.ADD_KEY_EVENT)
      (setv gameKey (self.inputToGameKeyMapping.getInstanceForCanvas self keyCode))
      (setv input (self.inputFactory.getInstanceById keyCode))
      (self.processInputMapping gameKey input)
      (except [e Exception]
        (self.logUtil.put "Key Event Error" self self.gameInputStrings.ADD_KEY_EVENT e)))
    None)
  (defn processInputMapping [self #^ GameKey gameKey #^ Input input]
    (import org.allbinary.game.input.GameKey [GameKey])
    (import org.allbinary.game.input.Input [Input])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (setv stringBuffer (StringMaker))
    (stringBuffer.append "Start Passed GameKey: ")
    (stringBuffer.append (self.stringUtil.toString gameKey))
    (stringBuffer.append " Input: ")
    (stringBuffer.append (self.stringUtil.toString input))
    (self.logUtil.putF (str stringBuffer) self self.commonStrings.PROCESS)
    (if (is-not self.selectedGameKey self.NONE)
      (self.gameActionCrud gameKey input)
      (self.setSelectedAction gameKey))
    None)
  (defn setSelectedAction [self #^ GameKey gameKey]
    (import org.allbinary.game.input.GameKey [GameKey])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (self.logUtil.putF (str (. (StringMaker) (append "Selected GameKey: ") (append (self.stringUtil.toString gameKey)))) self "setSelectedAction")
    (setv self.selectedGameKey gameKey)
    (setv self.selectedInput self.NONE)
    (self.helpPaintable.update self.selectedGameKey self.selectedInput)
    (self.repaintBehavior.onChangeRepaint self)
    None)
  (defn gameActionCrud [self #^ GameKey gameKey #^ Input input]
    (import org.allbinary.game.input.GameKey [GameKey])
    (import org.allbinary.game.input.Input [Input])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (setv stringBuffer (StringMaker))
    (stringBuffer.append "Start GameKey: ")
    (stringBuffer.append (self.stringUtil.toString self.selectedGameKey))
    (stringBuffer.append " Input: ")
    (stringBuffer.append (self.stringUtil.toString self.selectedInput))
    (self.logUtil.putF (str stringBuffer) self "gameActionCrud")
    (cond
      (is self.selectedInput self.NONE)
        (do
          (setv list_ (. (self.inputMapping.getInputMapping) (getMappedInput self.selectedGameKey)))
          (setv isInputAlreadyMappedToSelectedAction (list_.contains input))
          (if isInputAlreadyMappedToSelectedAction
            (do
              (self.logUtil.putF (str (. (StringMaker) (append "Already Mapped Input: ") (append (self.stringUtil.toString input)))) self "gameActionCrud")
              (setv self.selectedInput input)
              (self.helpPaintable.update self.selectedGameKey self.selectedInput)
              (self.repaintBehavior.onChangeRepaint self))
            (self.addNewMapping gameKey input)))
      (self.inputMapping.isDelete input)
        (self.deleteCurrentMapping)
      True
        (self.setSelectedAction gameKey))
    None)
  (defn addNewMapping [self #^ GameKey gameKey #^ Input input]
    (import org.allbinary.game.input.GameKey [GameKey])
    (import org.allbinary.game.input.Input [Input])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (setv METHOD_NAME "addNewMapping")
    (self.logUtil.putF self.commonStrings.START self METHOD_NAME)
    (setv isInputAlreadyMapped (. (self.inputMapping.getInputMapping) (isMapped input)))
    (if (and (not isInputAlreadyMapped) (not (self.inputMapping.isSystemInput input)))
      (do
        (setv stringBuffer (StringMaker))
        (stringBuffer.append "Add Key Mapping : GameKey: ")
        (stringBuffer.append (self.stringUtil.toString self.selectedGameKey))
        (stringBuffer.append " Input: ")
        (stringBuffer.append (self.stringUtil.toString self.selectedInput))
        (self.logUtil.putF (str stringBuffer) self METHOD_NAME)
        (. (self.inputMapping.getInputMapping) (add self.selectedGameKey input))
        (setv self.selectedInput input)
        (self.update))
      (do
        (self.logUtil.putF "Unable to add Mapping since one already exists or is MENU, HOME, or BACK key and setting selected action to what it is already mapped to" self METHOD_NAME)
        (self.setSelectedAction gameKey)))
    None)
  (defn deleteCurrentMapping [self]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (setv METHOD_NAME "deleteCurrentMapping")
    (setv list_ (. (self.inputMapping.getInputMapping) (getMappedInput self.selectedGameKey)))
    (if (> (list_.size) 1)
      (do
        (setv stringBuffer (StringMaker))
        (stringBuffer.append "Start GameKey: ")
        (stringBuffer.append "Remove Key Mapping: GameKey: ")
        (stringBuffer.append (self.stringUtil.toString self.selectedGameKey))
        (stringBuffer.append " Input: ")
        (stringBuffer.append (self.stringUtil.toString self.selectedInput))
        (self.logUtil.putF (str stringBuffer) self METHOD_NAME)
        (. (self.inputMapping.getInputMapping) (remove self.selectedGameKey self.selectedInput))
        (setv self.selectedInput self.NONE)
        (self.update))
      (self.logUtil.putF "Can't Remove Last Key Mapping" self METHOD_NAME))
    None)
  (defn setDefault [self]
    (self.inputMapping.setDefault self.abeClientInformation)
    (self.helpPaintable.update self.NONE self.NONE)
    (self.repaintBehavior.onChangeRepaint self)
    None)
  (defn update [self]
    (self.inputMapping.update self.abeClientInformation)
    (self.helpPaintable.update self.selectedGameKey self.selectedInput)
    (self.repaintBehavior.onChangeRepaint self)
    None)
  (defn paint [self #^ Graphics graphics]
    (import javax.microedition.lcdui.Graphics [Graphics])
    (self.colorFillPaintable.paint graphics)
    (self.helpPaintable.paint graphics)
    (self.paintable.paint graphics)
    (java_super_call (super) "paint" graphics)
    None))

; from javax.microedition.lcdui.Command import Command
; from javax.microedition.lcdui.CommandListener import CommandListener
; from javax.microedition.lcdui.Graphics import Graphics
; from org.allbinary.game.commands.GameCommandsFactory import GameCommandsFactory
; from org.allbinary.game.input.GameKey import GameKey
; from org.allbinary.game.input.GameKeyFactory import GameKeyFactory
; from org.allbinary.game.input.Input import Input
; from org.allbinary.game.input.InputFactory import InputFactory
; from org.allbinary.game.input.PlatformInputMappingFactory import PlatformInputMappingFactory
; from org.allbinary.game.input.mapping.PersistentInputMapping import PersistentInputMapping
; from org.allbinary.game.layer.AllBinaryGameLayerManager import AllBinaryGameLayerManager
; from org.allbinary.game.paint.ColorFillBasePaintable import ColorFillBasePaintable
; from org.allbinary.game.paint.ColorFillPaintableFactory import ColorFillPaintableFactory
; from org.allbinary.game.paint.help.HelpPaintable import HelpPaintable
; from org.allbinary.game.paint.help.InputMappingHelpPaintable import InputMappingHelpPaintable
; from org.allbinary.graphics.paint.ProcessPaintable import ProcessPaintable
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.logic.string.StringUtil import StringUtil
; from org.allbinary.logic.system.security.licensing.AbeClientInformationInterface import AbeClientInformationInterface
; from org.allbinary.util.BasicArrayList import BasicArrayList
(defn _GameInputMappingCanvas_DISPLAY []
  (import javax.microedition.lcdui.Command [Command])
  (import org.allbinary.logic.string.StringUtil [StringUtil])
  (return (Command "Controls" (. (StringUtil.getInstance) EMPTY_STRING) Command.SCREEN 2)))

(lazy_static GameInputMappingCanvas "DISPLAY" _GameInputMappingCanvas_DISPLAY)
(defn _GameInputMappingCanvas_DEFAULT []
  (import javax.microedition.lcdui.Command [Command])
  (import org.allbinary.logic.string.StringUtil [StringUtil])
  (return (Command "Default" (. (StringUtil.getInstance) EMPTY_STRING) Command.SCREEN 2)))

(lazy_static GameInputMappingCanvas "DEFAULT" _GameInputMappingCanvas_DEFAULT)

