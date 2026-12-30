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
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass GameConfigurationTextInput []
  (setv #^ (get ABHashtable #(object object)) hashtable None)
  (setv #^ GameConfigurationTextInput SIMULATOR_IP None)
  (setv #^ GameConfigurationTextInput SIMULATOR_PORT None)
  (defn _init_fields [self]
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (setv self.label (. (StringUtil.getInstance) EMPTY_STRING))
    (setv self.text (. (StringUtil.getInstance) EMPTY_STRING))
    None)
  (defn __init__ [self #^ str label #^ str text]
    (__class__._init_fields self)
    (self.setText text)
    (self.setLabel label)
    (GameConfigurationTextInput.hashtable.put (self.getLabel) self)
    None)
  (defn [staticmethod] update [#^ TextField textField]
    (import javax.microedition.lcdui.TextField [TextField])
    (setv anyType (textField.getLabel))
    (setv gameConfigurationTextInput (GameConfigurationTextInput.hashtable.get anyType))
    (gameConfigurationTextInput.setText (textField.getString))
    None)
  (defn setText [self #^ str text]
    (setv self.text text)
    None)
  (defn getText [self]
    (return self.text))
  (defn setLabel [self #^ str label]
    (setv self.label label)
    None)
  (defn getLabel [self]
    (return self.label))
  (defn [staticmethod] getHashtable []
    (import org.allbinary.util.ABHashtable [ABHashtable])
    (return GameConfigurationTextInput.hashtable)))

; from javax.microedition.lcdui.TextField import TextField
; from org.allbinary.logic.StdUtil import StdUtil
; from org.allbinary.logic.string.StringUtil import StringUtil
; from org.allbinary.util.ABHashtable import ABHashtable
(defn _GameConfigurationTextInput_hashtable []
  (import org.allbinary.logic.StdUtil [StdUtil])
  (import org.allbinary.util.ABHashtable [ABHashtable])
  (return (. (StdUtil.getInstance) (createHashtable))))

(lazy_static GameConfigurationTextInput "hashtable" _GameConfigurationTextInput_hashtable)
(defn _GameConfigurationTextInput_SIMULATOR_IP []
  (return (GameConfigurationTextInput "IP: " "192.168.1.3")))

(lazy_static GameConfigurationTextInput "SIMULATOR_IP" _GameConfigurationTextInput_SIMULATOR_IP)
(defn _GameConfigurationTextInput_SIMULATOR_PORT []
  (return (GameConfigurationTextInput "Port: " "8010")))

(lazy_static GameConfigurationTextInput "SIMULATOR_PORT" _GameConfigurationTextInput_SIMULATOR_PORT)

