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
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import java.lang.JavaRuntimeStatic [java_index_of java_trim java_new_string java_string_call java_parse_int])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass GameConfigurationCentral []
  (setv #^ object SINGLETON None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    (when (not-in "SCALE" (vars self))
      (setv self.SCALE None))
    (when (not-in "ORIENTATION" (vars self))
      (setv self.ORIENTATION None))
    (when (not-in "SENSOR_UPDATE_RATE" (vars self))
      (setv self.SENSOR_UPDATE_RATE None))
    (when (not-in "VIBRATION" (vars self))
      (setv self.VIBRATION None))
    (when (not-in "CHALLENGE_LEVEL" (vars self))
      (setv self.CHALLENGE_LEVEL None))
    (when (not-in "COLLIDE_DAMAGE" (vars self))
      (setv self.COLLIDE_DAMAGE None))
    (when (not-in "DURABILITY_CHALLENGE_LEVEL" (vars self))
      (setv self.DURABILITY_CHALLENGE_LEVEL None))
    (when (not-in "SPEED_CHALLENGE_LEVEL" (vars self))
      (setv self.SPEED_CHALLENGE_LEVEL None))
    (when (not-in "ATTACK_CHALLENGE_LEVEL" (vars self))
      (setv self.ATTACK_CHALLENGE_LEVEL None))
    (when (not-in "CONTROL_LEVEL" (vars self))
      (setv self.CONTROL_LEVEL None))
    (when (not-in "PLAYER_INPUT_WAIT" (vars self))
      (setv self.PLAYER_INPUT_WAIT None))
    (when (not-in "SPEED" (vars self))
      (setv self.SPEED None))
    (when (not-in "SOUND_VOLUME" (vars self))
      (setv self.SOUND_VOLUME None))
    (when (not-in "MAX_GAME_OBJECTS" (vars self))
      (setv self.MAX_GAME_OBJECTS None))
    (when (not-in "MAX_LAYERS" (vars self))
      (setv self.MAX_LAYERS None))
    (setv self.gameControlFidelity 36)
    None)
  (defn [staticmethod] getInstance []
    (import org.allbinary.logic.NullUtil [NullUtil])
    (when (is GameConfigurationCentral.SINGLETON (. (NullUtil.getInstance) NULL_OBJECT))
      (setv GameConfigurationCentral.SINGLETON (GameConfigurationCentral)))
    (return GameConfigurationCentral.SINGLETON))
  (defn __init__ [self]
    (import org.allbinary.game.configuration.GameConfiguration [GameConfiguration])
    (import org.allbinary.game.configuration.GameConfiguration [GameConfiguration])
    (import org.allbinary.game.configuration.GameConfiguration [GameConfiguration])
    (import org.allbinary.game.configuration.GameConfiguration [GameConfiguration])
    (import org.allbinary.game.configuration.GameConfiguration [GameConfiguration])
    (import org.allbinary.game.configuration.GameConfiguration [GameConfiguration])
    (import org.allbinary.game.configuration.GameConfiguration [GameConfiguration])
    (import org.allbinary.game.configuration.GameConfiguration [GameConfiguration])
    (import org.allbinary.game.configuration.GameConfiguration [GameConfiguration])
    (import org.allbinary.game.configuration.GameConfiguration [GameConfiguration])
    (import org.allbinary.game.configuration.GameConfiguration [GameConfiguration])
    (import org.allbinary.game.configuration.GameConfiguration [GameConfiguration])
    (import org.allbinary.game.configuration.GameConfiguration [GameConfiguration])
    (import org.allbinary.game.configuration.GameConfiguration [GameConfiguration])
    (import org.allbinary.game.configuration.GameConfiguration [GameConfiguration])
    (import org.allbinary.logic.math.SmallIntegerSingletonFactory [SmallIntegerSingletonFactory])
    (__class__._init_fields self)
    (setv smallIntegerSingletonFactory (SmallIntegerSingletonFactory.getInstance))
    (setv self.SCALE (GameConfiguration "Scale" (smallIntegerSingletonFactory.getAt 2) (smallIntegerSingletonFactory.getAt 2) (smallIntegerSingletonFactory.getAt 3)))
    (setv self.ORIENTATION (GameConfiguration "Orientation" (smallIntegerSingletonFactory.getAt 0) (smallIntegerSingletonFactory.getAt 0) (smallIntegerSingletonFactory.getAt 8)))
    (setv self.SENSOR_UPDATE_RATE (GameConfiguration "Sensor Update Rate" (smallIntegerSingletonFactory.getAt 0) (smallIntegerSingletonFactory.getAt 0) (smallIntegerSingletonFactory.getAt 3)))
    (setv self.VIBRATION (GameConfiguration "Vibration" (smallIntegerSingletonFactory.getAt 0) (smallIntegerSingletonFactory.getAt 0) (smallIntegerSingletonFactory.getAt 3)))
    (setv self.CHALLENGE_LEVEL (GameConfiguration "Global Challenge Level" (smallIntegerSingletonFactory.getAt 3) (smallIntegerSingletonFactory.getAt 1) (smallIntegerSingletonFactory.getAt 10)))
    (setv self.COLLIDE_DAMAGE (GameConfiguration "Collide Damage Challenge Level" (smallIntegerSingletonFactory.getAt 3) (smallIntegerSingletonFactory.getAt 1) (smallIntegerSingletonFactory.getAt 10)))
    (setv self.DURABILITY_CHALLENGE_LEVEL (GameConfiguration "Enemy Durability Challenge Level" (smallIntegerSingletonFactory.getAt 3) (smallIntegerSingletonFactory.getAt 1) (smallIntegerSingletonFactory.getAt 10)))
    (setv self.SPEED_CHALLENGE_LEVEL (GameConfiguration "Enemy Speed Challenge Level" (smallIntegerSingletonFactory.getAt 3) (smallIntegerSingletonFactory.getAt 1) (smallIntegerSingletonFactory.getAt 10)))
    (setv self.ATTACK_CHALLENGE_LEVEL (GameConfiguration "Enemy Attack Challenge Level" (smallIntegerSingletonFactory.getAt 3) (smallIntegerSingletonFactory.getAt 1) (smallIntegerSingletonFactory.getAt 10)))
    (setv self.CONTROL_LEVEL (GameConfiguration "Control Fidelity" (smallIntegerSingletonFactory.getAt 5) (smallIntegerSingletonFactory.getAt 1) (smallIntegerSingletonFactory.getAt 10)))
    (setv self.PLAYER_INPUT_WAIT (GameConfiguration "Input Wait" (smallIntegerSingletonFactory.getAt 5) (smallIntegerSingletonFactory.getAt 1) (smallIntegerSingletonFactory.getAt 10)))
    (setv self.SPEED (GameConfiguration "Game Speed (Device Specific)" (smallIntegerSingletonFactory.getAt 5) (smallIntegerSingletonFactory.getAt 1) (smallIntegerSingletonFactory.getAt 10)))
    (setv self.SOUND_VOLUME (GameConfiguration "Sound Volume" (smallIntegerSingletonFactory.getAt 6) (smallIntegerSingletonFactory.getAt 0) (smallIntegerSingletonFactory.getAt 10)))
    (setv self.MAX_GAME_OBJECTS (GameConfiguration "Max Game Objects" (smallIntegerSingletonFactory.getAt 20) (smallIntegerSingletonFactory.getAt 1) (smallIntegerSingletonFactory.getAt 50)))
    (setv self.MAX_LAYERS (GameConfiguration "Max Layers" (smallIntegerSingletonFactory.getAt 20) (smallIntegerSingletonFactory.getAt 1) (smallIntegerSingletonFactory.getAt 50)))
    None)
  (defn load [self #^ AbeClientInformationInterface abeClientInformation]
    (import org.allbinary.game.configuration.persistance.GameConfigurationPersistanceSingleton [GameConfigurationPersistanceSingleton])
    (import org.allbinary.game.configuration.persistance.KeyValuePersistance [KeyValuePersistance])
    (import org.allbinary.logic.math.SmallIntegerSingletonFactory [SmallIntegerSingletonFactory])
    (import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface [AbeClientInformationInterface])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (import org.allbinary.util.ABHashtable [ABHashtable])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (setv commonStrings (CommonStrings.getInstance))
    (try
      (setv smallIntegerSingletonFactory (SmallIntegerSingletonFactory.getInstance))
      (setv keyValuePersistance (GameConfigurationPersistanceSingleton.getInstance))
      (keyValuePersistance.clear)
      (keyValuePersistance.loadAll abeClientInformation)
      (setv list_ (keyValuePersistance.getIds))
      (if (> (list_.size) 0)
        (do
          (setv hashtable (keyValuePersistance.get 0))
          (setv anyType (self.SCALE.getName))
          (setv value (hashtable.get anyType))
          (self.SCALE.setValue (smallIntegerSingletonFactory.getAt (int (int value)))))
        (self.logUtil.putF "No Game Configuration To Load" self commonStrings.LOAD))
      (except [e Exception]
        (self.logUtil.put commonStrings.EXCEPTION self commonStrings.LOAD e)))
    None)
  (defn setGameControlFidelity [self #^ int gameControlFidelity]
    (setv self.gameControlFidelity gameControlFidelity)
    None)
  (defn getGameControlFidelity [self]
    (return self.gameControlFidelity))
  (defn toString [self]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.string.CommonSeps [CommonSeps])
    (setv stringBuffer (StringMaker))
    (setv commonStrings (CommonSeps.getInstance))
    (stringBuffer.append commonStrings.COMMA_SEP)
    (stringBuffer.append (self.SCALE.getName))
    (stringBuffer.append commonStrings.EQUALS)
    (stringBuffer.appendint (int (self.SCALE.getValue)))
    (stringBuffer.append commonStrings.COMMA_SEP)
    (stringBuffer.append (self.ORIENTATION.getName))
    (stringBuffer.append commonStrings.EQUALS)
    (stringBuffer.appendint (int (self.ORIENTATION.getValue)))
    (stringBuffer.append commonStrings.COMMA_SEP)
    (stringBuffer.append (self.SENSOR_UPDATE_RATE.getName))
    (stringBuffer.append commonStrings.EQUALS)
    (stringBuffer.appendint (int (self.SENSOR_UPDATE_RATE.getValue)))
    (stringBuffer.append commonStrings.COMMA_SEP)
    (stringBuffer.append (self.VIBRATION.getName))
    (stringBuffer.append commonStrings.EQUALS)
    (stringBuffer.appendint (int (self.VIBRATION.getValue)))
    (stringBuffer.append commonStrings.COMMA_SEP)
    (stringBuffer.append (self.CHALLENGE_LEVEL.getName))
    (stringBuffer.append commonStrings.EQUALS)
    (stringBuffer.appendint (int (self.CHALLENGE_LEVEL.getValue)))
    (stringBuffer.append commonStrings.COMMA_SEP)
    (stringBuffer.append (self.COLLIDE_DAMAGE.getName))
    (stringBuffer.append commonStrings.EQUALS)
    (stringBuffer.appendint (int (self.COLLIDE_DAMAGE.getValue)))
    (stringBuffer.append commonStrings.COMMA_SEP)
    (stringBuffer.append (self.DURABILITY_CHALLENGE_LEVEL.getName))
    (stringBuffer.append commonStrings.EQUALS)
    (stringBuffer.appendint (int (self.DURABILITY_CHALLENGE_LEVEL.getValue)))
    (stringBuffer.append commonStrings.COMMA_SEP)
    (stringBuffer.append (self.SPEED_CHALLENGE_LEVEL.getName))
    (stringBuffer.append commonStrings.EQUALS)
    (stringBuffer.appendint (int (self.SPEED_CHALLENGE_LEVEL.getValue)))
    (stringBuffer.append commonStrings.COMMA_SEP)
    (stringBuffer.append (self.ATTACK_CHALLENGE_LEVEL.getName))
    (stringBuffer.append commonStrings.EQUALS)
    (stringBuffer.appendint (int (self.ATTACK_CHALLENGE_LEVEL.getValue)))
    (stringBuffer.append commonStrings.COMMA_SEP)
    (stringBuffer.append (self.CONTROL_LEVEL.getName))
    (stringBuffer.append commonStrings.EQUALS)
    (stringBuffer.appendint (int (self.CONTROL_LEVEL.getValue)))
    (stringBuffer.append commonStrings.COMMA_SEP)
    (stringBuffer.append (self.SPEED.getName))
    (stringBuffer.append commonStrings.EQUALS)
    (stringBuffer.appendint (int (self.SPEED.getValue)))
    (stringBuffer.append commonStrings.COMMA_SEP)
    (stringBuffer.append (self.MAX_GAME_OBJECTS.getName))
    (stringBuffer.append commonStrings.EQUALS)
    (stringBuffer.appendint (int (self.MAX_GAME_OBJECTS.getValue)))
    (stringBuffer.append commonStrings.COMMA_SEP)
    (stringBuffer.append (self.MAX_LAYERS.getName))
    (stringBuffer.append commonStrings.EQUALS)
    (stringBuffer.appendint (int (self.MAX_LAYERS.getValue)))
    (return (str stringBuffer)))
  (defn __str__ [self]
    (return (self.toString))))

; from org.allbinary.game.configuration.persistance.GameConfigurationPersistanceSingleton import GameConfigurationPersistanceSingleton
; from org.allbinary.game.configuration.persistance.KeyValuePersistance import KeyValuePersistance
; from org.allbinary.logic.NullUtil import NullUtil
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.math.SmallIntegerSingletonFactory import SmallIntegerSingletonFactory
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.logic.system.security.licensing.AbeClientInformationInterface import AbeClientInformationInterface
; from org.allbinary.string.CommonSeps import CommonSeps
; from org.allbinary.string.CommonStrings import CommonStrings
; from org.allbinary.util.ABHashtable import ABHashtable
; from org.allbinary.util.BasicArrayList import BasicArrayList
(defn _GameConfigurationCentral_SINGLETON []
  (import org.allbinary.logic.NullUtil [NullUtil])
  (return (. (NullUtil.getInstance) NULL_OBJECT)))

(lazy_static GameConfigurationCentral "SINGLETON" _GameConfigurationCentral_SINGLETON)

