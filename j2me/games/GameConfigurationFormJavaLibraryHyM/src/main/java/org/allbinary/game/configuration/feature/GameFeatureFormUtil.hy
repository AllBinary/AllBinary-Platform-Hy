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
; package org.allbinary.game.configuration.feature
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass GameFeatureFormUtil []
  (setv #^ GameFeatureFormUtil instance None)
  (defn _init_fields [self]
    (import org.allbinary.MIDPUtil [MIDPUtil])
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.meUtil (MIDPUtil.getInstance))
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn [staticmethod] getInstance []
    (return GameFeatureFormUtil.instance))
  (defn getChoiceGroup [self #^ (get ABHashtable #(object object)) hashtable #^ str name #^ int option]
    (import org.allbinary.game.configuration.feature.Features [Features])
    (import javax.microedition.lcdui.ChoiceGroup [ChoiceGroup])
    (import javax.microedition.lcdui.NullImage [NullImage])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (import org.allbinary.util.ABHashtable [ABHashtable])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (setv stringMaker (StringMaker))
    (setv choiceGroup (ChoiceGroup name option (. (StringUtil.getInstance) (getArrayInstance)) NullImage.NULL_IMAGE_ARRAY))
    (setv list_ (hashtable.get name))
    (setv features (Features.getInstance))
    (setv ADD_CHOICE ": Adding Choice: ")
    (setv GET_CHOICE_GROUP "getChoiceGroup")
    (setv size (list_.size))
    (for [index (range 0 size)]
      (setv gameFeature (get list_.objectArray index))
      (stringMaker.delete 0 (stringMaker.length))
      (self.logUtil.putF (str (. (stringMaker.append name) (append ADD_CHOICE) (append (str gameFeature)))) self GET_CHOICE_GROUP)
      (choiceGroup.append (str gameFeature) NullImage.NULL_IMAGE)
      (when (features.isFeature gameFeature)
        (choiceGroup.setSelectedIndex index True)))
    (return choiceGroup))
  (defn addChoiceGroup [self #^ CommandForm form #^ (get ABHashtable #(object object)) hashtable #^ int option]
    (import org.allbinary.graphics.displayable.screen.CommandForm [CommandForm])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.util.ABHashtable [ABHashtable])
    (import org.allbinary.util.HashtableUtil [HashtableUtil])
    (setv stringMaker (StringMaker))
    (setv ADDING_CHOICE_GROUP "Adding Choice Group: ")
    (setv ADD_CHOICE_GROUP "addChoiceGroup")
    (setv size (hashtable.size))
    (setv objectArray (. (HashtableUtil.getInstance) (getKeysAsArray hashtable)))
    (setv name None)
    (for [index (range 0 size)]
      (setv name (get objectArray index))
      (stringMaker.delete 0 (stringMaker.length))
      (self.logUtil.putF (str (. (stringMaker.append ADDING_CHOICE_GROUP) (append name))) self ADD_CHOICE_GROUP)
      (self.meUtil.appendItem form (self.getChoiceGroup hashtable name option)))
    None)
  (defn setDefault [self #^ CommandForm form]
    (import org.allbinary.game.configuration.feature.GameFeatureUtil [GameFeatureUtil])
    (import javax.microedition.lcdui.ChoiceGroup [ChoiceGroup])
    (import javax.microedition.lcdui.Item [Item])
    (import org.allbinary.game.configuration.GameConfigurationGauge [GameConfigurationGauge])
    (import org.allbinary.game.configuration.GameConfigurationUtil [GameConfigurationUtil])
    (import org.allbinary.graphics.displayable.screen.CommandForm [CommandForm])
    (setv size (form.size))
    (for [index (range 0 size)]
      (setv item (form.get index))
      (cond
        (isinstance item GameConfigurationGauge)
          (. (GameConfigurationUtil.getInstance) (setDefault item))
        (isinstance item ChoiceGroup)
          (. (GameFeatureUtil.getInstance) (setDefault item))))
    None))

; from javax.microedition.lcdui.ChoiceGroup import ChoiceGroup
; from javax.microedition.lcdui.Item import Item
; from javax.microedition.lcdui.NullImage import NullImage
; from org.allbinary.MIDPUtil import MIDPUtil
; from org.allbinary.game.configuration.GameConfigurationGauge import GameConfigurationGauge
; from org.allbinary.game.configuration.GameConfigurationUtil import GameConfigurationUtil
; from org.allbinary.graphics.displayable.screen.CommandForm import CommandForm
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.logic.string.StringUtil import StringUtil
; from org.allbinary.util.ABHashtable import ABHashtable
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.HashtableUtil import HashtableUtil
(defn _GameFeatureFormUtil_instance []
  (return (GameFeatureFormUtil)))

(lazy_static GameFeatureFormUtil "instance" _GameFeatureFormUtil_instance)

