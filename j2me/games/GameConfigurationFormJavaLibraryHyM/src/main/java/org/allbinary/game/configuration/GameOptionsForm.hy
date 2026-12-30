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
(import org.allbinary.graphics.displayable.screen.CommandForm [CommandForm])
(defclass [java_inherited_overloads] GameOptionsForm [CommandForm]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "meUtil" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.MIDPUtil [MIDPUtil])
    (setv self.meUtil (MIDPUtil.getInstance))
    None)
  (defn __init__ [self #^ CommandListener commandListener #^ str title #^ BasicColor backgrounBasicColor #^ BasicColor foregroundBasicColor]
    (__class__._java_defaults self)
    (import javax.microedition.lcdui.Choice [Choice])
    (import javax.microedition.lcdui.CommandListener [CommandListener])
    (import org.allbinary.game.configuration.feature.GameFeatureChoiceGroups [GameFeatureChoiceGroups])
    (import org.allbinary.game.configuration.feature.GameFeatureFormUtil [GameFeatureFormUtil])
    (import org.allbinary.game.configuration.feature.GameFeatureItemStateListener [GameFeatureItemStateListener])
    (import org.allbinary.graphics.color.BasicColor [BasicColor])
    (. (super) (__init__ commandListener title backgrounBasicColor foregroundBasicColor))
    (__class__._init_fields self)
    (self.logUtil.putF self.commonStrings.START self self.commonStrings.CONSTRUCTOR)
    (self.addConfiguration)
    (setv gameFeatureFormUtil (GameFeatureFormUtil.getInstance))
    (gameFeatureFormUtil.addChoiceGroup self (. (GameFeatureChoiceGroups.getExclusiveInstance) (get)) Choice.EXCLUSIVE)
    (gameFeatureFormUtil.addChoiceGroup self (. (GameFeatureChoiceGroups.getMultipleInstance) (get)) Choice.MULTIPLE)
    (self.initCommands commandListener)
    (self.setItemStateListener (GameFeatureItemStateListener self))
    (self.addTextFieldsIfSimulated)
    None)
  (defn closeClientInformation [self #^ AbeClientInformationInterface abeClientInformation]
    (import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface [AbeClientInformationInterface])
    (java_super_call (super) "close")
    (self.save abeClientInformation)
    None)
  (defn addTextFieldsIfSimulated [self]
    (import org.allbinary.game.configuration.feature.GameFeatureChoiceGroups [GameFeatureChoiceGroups])
    (import org.allbinary.game.configuration.feature.SensorFeatureFactory [SensorFeatureFactory])
    (import org.allbinary.input.gyro.OrientationData [OrientationData])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.util.ABHashtable [ABHashtable])
    (setv key (. (OrientationData.getInstance) ORIENTATION_SENSOR_INPUT))
    (setv hashtable (. (GameFeatureChoiceGroups.getExclusiveInstance) (get)))
    (when (is-not hashtable None)
      (setv listCanBeNull (hashtable.get key))
      (when (is-not listCanBeNull None)
        (setv list_ listCanBeNull)
        (when (list_.contains (. (SensorFeatureFactory.getInstance) SIMULATED_ORIENTATION_SENSORS))
          (self.addTextFields))))
    None)
  (defn addTextFields [self]
    (import org.allbinary.game.configuration.GameConfigurationTextInput [GameConfigurationTextInput])
    (import javax.microedition.lcdui.TextField [TextField])
    (import org.allbinary.util.HashtableUtil [HashtableUtil])
    (import org.allbinary.util.ABHashtable [ABHashtable])
    (setv hashtable (GameConfigurationTextInput.getHashtable))
    (setv size (hashtable.size))
    (setv objectArray (. (HashtableUtil.getInstance) (getKeysAsArray hashtable)))
    (setv gameConfigurationTextInput None)
    (setv textField None)
    (for [index (range 0 size)]
      (setv gameConfigurationTextInput (hashtable.get (get objectArray index)))
      (setv textField (TextField (gameConfigurationTextInput.getLabel) (gameConfigurationTextInput.getText) 30 TextField.ANY))
      (self.meUtil.appendItem self textField))
    None)
  (defn addConfiguration [self]
    (import org.allbinary.game.configuration.GameConfigurationSingleton [GameConfigurationSingleton])
    (import org.allbinary.game.configuration.GameConfigurationGauge [GameConfigurationGauge])
    (import javax.microedition.lcdui.Command [Command])
    (import org.allbinary.game.configuration.feature.GameFeatureItemCommandListener [GameFeatureItemCommandListener])
    (import org.allbinary.graphics.displayable.command.MyCommandsFactory [MyCommandsFactory])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (setv METHOD_NAME "addConfiguration")
    (setv NAME "Name: ")
    (setv list_ (. (GameConfigurationSingleton.getInstance) (getOptionsBasicArrayList)))
    (setv GAUGE_CHANGE (. (MyCommandsFactory.getInstance) GAUGE_CHANGE))
    (setv stringMaker (StringMaker))
    (setv size (list_.size))
    (setv gameConfiguration None)
    (setv gauge None)
    (for [index (range 0 size)]
      (setv gameConfiguration (get list_.objectArray index))
      (stringMaker.delete 0 (stringMaker.length))
      (self.logUtil.putF (str (. (stringMaker.append NAME) (append (str gameConfiguration)))) self METHOD_NAME)
      (setv gauge (GameConfigurationGauge gameConfiguration))
      (gauge.setDefaultCommand GAUGE_CHANGE)
      (gauge.setItemCommandListener (GameFeatureItemCommandListener self))
      (self.meUtil.appendItem self gauge))
    None)
  (defn initCommands [self #^ CommandListener cmdListener]
    (import javax.microedition.lcdui.CommandListener [CommandListener])
    (import org.allbinary.game.commands.GameCommandsFactory [GameCommandsFactory])
    (setv gameCommandsFactory (GameCommandsFactory.getInstance))
    (self.removeAllCommands)
    (self.addCommand gameCommandsFactory.CLOSE_OPTIONS)
    (self.addCommand gameCommandsFactory.DEFAULT_OPTIONS)
    (self.setCommandListener cmdListener)
    None)
  (defn save [self #^ AbeClientInformationInterface abeClientInformation]
    (import org.allbinary.game.configuration.GameConfigurationGauge [GameConfigurationGauge])
    (import org.allbinary.game.configuration.GameConfigurationTextInput [GameConfigurationTextInput])
    (import org.allbinary.game.configuration.GameConfigurationUtil [GameConfigurationUtil])
    (import org.allbinary.game.configuration.GameConfigurationUtil [GameConfigurationUtil])
    (import org.allbinary.game.configuration.GameConfigurationCentral [GameConfigurationCentral])
    (import javax.microedition.lcdui.Item [Item])
    (import javax.microedition.lcdui.TextField [TextField])
    (import org.allbinary.game.configuration.persistance.GameConfigurationPersistanceSingleton [GameConfigurationPersistanceSingleton])
    (import org.allbinary.game.configuration.persistance.KeyValuePersistance [KeyValuePersistance])
    (import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface [AbeClientInformationInterface])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.logic.StdUtil [StdUtil])
    (import org.allbinary.util.ABHashtable [ABHashtable])
    (setv size (self.size))
    (setv item None)
    (for [index (range 0 size)]
      (setv item (self.get index))
      (cond
        (isinstance item GameConfigurationGauge)
          (. (GameConfigurationUtil.getInstance) (update item))
        (isinstance item TextField)
          (GameConfigurationTextInput.update item)))
    (. (GameConfigurationUtil.getInstance) (updateCompetitionValue))
    (setv hashtable (. (StdUtil.getInstance) (createHashtable)))
    (setv SCALE (. (GameConfigurationCentral.getInstance) SCALE))
    (hashtable.put (SCALE.getName) (java_str (int (SCALE.getValue))))
    (setv keyValuePersistance (GameConfigurationPersistanceSingleton.getInstance))
    (keyValuePersistance.clear)
    (keyValuePersistance.loadAll abeClientInformation)
    (setv list_ (keyValuePersistance.getIds))
    (keyValuePersistance.save abeClientInformation hashtable)
    (setv size2 (list_.size))
    (setv integer None)
    (for [index (range 0 size2)]
      (setv integer (get list_.objectArray index))
      (keyValuePersistance.delete abeClientInformation (int integer)))
    None))

; from javax.microedition.lcdui.Choice import Choice
; from javax.microedition.lcdui.Command import Command
; from javax.microedition.lcdui.CommandListener import CommandListener
; from javax.microedition.lcdui.Item import Item
; from javax.microedition.lcdui.TextField import TextField
; from org.allbinary.MIDPUtil import MIDPUtil
; from org.allbinary.game.commands.GameCommandsFactory import GameCommandsFactory
; from org.allbinary.game.configuration.feature.GameFeatureChoiceGroups import GameFeatureChoiceGroups
; from org.allbinary.game.configuration.feature.GameFeatureFormUtil import GameFeatureFormUtil
; from org.allbinary.game.configuration.feature.GameFeatureItemCommandListener import GameFeatureItemCommandListener
; from org.allbinary.game.configuration.feature.GameFeatureItemStateListener import GameFeatureItemStateListener
; from org.allbinary.game.configuration.feature.SensorFeatureFactory import SensorFeatureFactory
; from org.allbinary.game.configuration.persistance.GameConfigurationPersistanceSingleton import GameConfigurationPersistanceSingleton
; from org.allbinary.game.configuration.persistance.KeyValuePersistance import KeyValuePersistance
; from org.allbinary.graphics.color.BasicColor import BasicColor
; from org.allbinary.graphics.displayable.command.MyCommandsFactory import MyCommandsFactory
; from org.allbinary.input.gyro.OrientationData import OrientationData
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.logic.system.security.licensing.AbeClientInformationInterface import AbeClientInformationInterface
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.HashtableUtil import HashtableUtil
; from org.allbinary.logic.StdUtil import StdUtil
; from org.allbinary.util.ABHashtable import ABHashtable

