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
(import java.lang.JavaRuntimeStatic [java_predicate])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass GameConfiguration []
  (setv #^ int MIN_VALUE None)
  (defn _init_fields [self]
    (import org.allbinary.logic.java.bool.BooleanFactory [BooleanFactory])
    (import org.allbinary.logic.math.SmallIntegerSingletonFactory [SmallIntegerSingletonFactory])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (setv self.name (. (StringUtil.getInstance) EMPTY_STRING))
    (setv self.defaultValue (. (SmallIntegerSingletonFactory.getInstance) (getAt 0)))
    (setv self.value GameConfiguration.MIN_VALUE)
    (setv self.minValue self.defaultValue)
    (setv self.maxValue self.defaultValue)
    (setv self.modifiable (. (BooleanFactory.getInstance) TRUE))
    None)
  (defn __init__ [self #^ str name #^ int defaultValue #^ int minValue #^ int maxValue]
    (import org.allbinary.game.configuration.GameConfigurationSingleton [GameConfigurationSingleton])
    (__class__._init_fields self)
    (self.setName name)
    (self.setDefaultValue defaultValue)
    (setv self.value (self.getDefaultValue))
    (self.setMinValue minValue)
    (self.setMaxValue maxValue)
    (. (GameConfigurationSingleton.getInstance) (getHashtable) (put (self.getName) self))
    None)
  (defn setValue [self #^ int value]
    (import org.allbinary.game.configuration.event.GameFeatureEvent [GameFeatureEvent])
    (import org.allbinary.game.configuration.event.GameFeatureEventHandler [GameFeatureEventHandler])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (when (not (java_box_same self.value value))
      (setv oldValue self.value)
      (setv self.value value)
      (. (GameFeatureEventHandler.getInstance) (fireEvent (GameFeatureEvent self (str (. (StringMaker) (append self.name) (append " value: from: ") (appendint (int oldValue)) (append " to ") (appendint (int self.value))))))))
    None)
  (defn getValue [self]
    (return self.value))
  (defn setMaxValue [self #^ int maxValue]
    (setv self.maxValue maxValue)
    None)
  (defn getMaxValue [self]
    (return self.maxValue))
  (defn setMinValue [self #^ int minValue]
    (setv self.minValue minValue)
    None)
  (defn getMinValue [self]
    (return self.minValue))
  (defn setName [self #^ str name]
    (setv self.name name)
    None)
  (defn getName [self]
    (return self.name))
  (defn setDefaultValue [self #^ int defaultValue]
    (setv self.defaultValue defaultValue)
    None)
  (defn getDefaultValue [self]
    (return self.defaultValue))
  (defn setDefault [self]
    (self.setValue (self.getDefaultValue))
    None)
  (defn toString [self]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (setv stringBuffer (StringMaker))
    (stringBuffer.append "Name: ")
    (stringBuffer.append self.name)
    (stringBuffer.append " Min: ")
    (stringBuffer.appendint (int (self.getMinValue)))
    (stringBuffer.append " Max: ")
    (stringBuffer.appendint (int (self.getMaxValue)))
    (stringBuffer.append " Value: ")
    (stringBuffer.appendint (int (self.getValue)))
    (stringBuffer.append " Default: ")
    (stringBuffer.appendint (int (self.getDefaultValue)))
    (stringBuffer.append " Modifiable: ")
    (stringBuffer.appendboolean (java_predicate self "isModifiable"))
    (return (str stringBuffer)))
  (defn __str__ [self]
    (return (self.toString)))
  (defn setModifiable [self #^ bool modifiable]
    (setv self.modifiable modifiable)
    None)
  (defn isModifiable [self]
    (return self.modifiable)))

; from org.allbinary.game.configuration.event.GameFeatureEvent import GameFeatureEvent
; from org.allbinary.game.configuration.event.GameFeatureEventHandler import GameFeatureEventHandler
; from org.allbinary.logic.java.bool.BooleanFactory import BooleanFactory
; from org.allbinary.logic.math.SmallIntegerSingletonFactory import SmallIntegerSingletonFactory
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.logic.string.StringUtil import StringUtil
(defn _GameConfiguration_MIN_VALUE []
  (return (int (- 2147483648))))

(lazy_static GameConfiguration "MIN_VALUE" _GameConfiguration_MIN_VALUE)

