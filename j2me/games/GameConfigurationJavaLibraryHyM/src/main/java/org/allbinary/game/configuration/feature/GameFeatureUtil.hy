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
(import java.lang.JavaRuntimeStatic [java_index_of java_trim java_new_string java_string_call java_parse_int])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass GameFeatureUtil []
  (setv #^ GameFeatureUtil instance None)
  (defn _init_fields [self]
    (import org.allbinary.TsUtil [TsUtil])
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.util.EnumerationUtil [EnumerationUtil])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.tsUtil (TsUtil.getInstance))
    (setv self.enumerationUtil (EnumerationUtil.getInstance))
    (setv self.ON_GAME_FEATURE_CHANGE "onGameFeatureChange")
    (setv self.GAME_FEATURE_CHANGED "Game Feature Changed: ")
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn [staticmethod] getInstance []
    (return GameFeatureUtil.instance))
  (defn setDefault [self #^ ChoiceGroup choiceGroup]
    (import org.allbinary.game.configuration.feature.Features [Features])
    (import org.allbinary.game.configuration.feature.Feature [Feature])
    (import javax.microedition.lcdui.ChoiceGroup [ChoiceGroup])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (setv stringBuffer (StringMaker))
    (setv METHOD_NAME "setDefault")
    (setv SELECTED_ARRAY_RETURN "selectedArray_return[")
    (setv SELECTED_SEP "] = ")
    (setv selectedArray_return (* [False] (choiceGroup.size)))
    (setv total (choiceGroup.getSelectedFlags selectedArray_return))
    (stringBuffer.append "Multiple Total Choices: ")
    (stringBuffer.appendint total)
    (self.logUtil.putF (str stringBuffer) self METHOD_NAME)
    (setv features (Features.getInstance))
    (for [index (range 0 (len selectedArray_return))]
      (setv isSelected (get selectedArray_return index))
      (stringBuffer.delete 0 (stringBuffer.length))
      (stringBuffer.append SELECTED_ARRAY_RETURN)
      (stringBuffer.appendint index)
      (stringBuffer.append SELECTED_SEP)
      (stringBuffer.appendboolean isSelected)
      (self.logUtil.putF (str stringBuffer) self METHOD_NAME)
      (setv selectedChoiceLabel (choiceGroup.getString index))
      (setv gameFeature (Feature.getInstance selectedChoiceLabel))
      (if (features.isDefault gameFeature)
        (do
          (features.add gameFeature)
          (choiceGroup.setSelectedIndex index True))
        (do
          (features.remove gameFeature)
          (choiceGroup.setSelectedIndex index False))))
    None)
  (defn updateMultiple [self #^ ChoiceGroup choiceGroup]
    (import org.allbinary.game.configuration.feature.Features [Features])
    (import org.allbinary.game.configuration.feature.Feature [Feature])
    (import javax.microedition.lcdui.ChoiceGroup [ChoiceGroup])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (setv stringBuffer (StringMaker))
    (setv METHOD_NAME "updateMultiple")
    (setv SELECTED_ARRAY_RETURN "selectedArray_return[")
    (setv SELECTED_SEP "] = ")
    (setv selectedArray_return (* [False] (choiceGroup.size)))
    (setv total (choiceGroup.getSelectedFlags selectedArray_return))
    (stringBuffer.append "Multiple Total Choices: ")
    (stringBuffer.appendint total)
    (self.logUtil.putF (str stringBuffer) self METHOD_NAME)
    (setv features (Features.getInstance))
    (for [index (range 0 (len selectedArray_return))]
      (setv isSelected (get selectedArray_return index))
      (stringBuffer.delete 0 (stringBuffer.length))
      (stringBuffer.append SELECTED_ARRAY_RETURN)
      (stringBuffer.appendint index)
      (stringBuffer.append SELECTED_SEP)
      (stringBuffer.appendboolean isSelected)
      (self.logUtil.putF (str stringBuffer) self METHOD_NAME)
      (setv selectedChoiceLabel (choiceGroup.getString index))
      (setv gameFeature (Feature.getInstance selectedChoiceLabel))
      (cond
        (and (not isSelected) (features.isFeature gameFeature))
          (features.remove gameFeature)
        (and isSelected (not (features.isFeature gameFeature)))
          (features.add gameFeature)))
    None)
  (defn updateExclusiveForChoiceGroup [self #^ ChoiceGroup choiceGroup]
    (import javax.microedition.lcdui.ChoiceGroup [ChoiceGroup])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (setv stringBuffer (StringMaker))
    (setv METHOD_NAME "updateExclusive")
    (setv SELECTED_ARRAY_RETURN "selectedArray_return[")
    (setv SELECTED_SEP "] = ")
    (setv selectedArray_return (* [False] (choiceGroup.size)))
    (setv total (choiceGroup.getSelectedFlags selectedArray_return))
    (stringBuffer.append "Exclusive Total Choices: 1==")
    (stringBuffer.appendint total)
    (self.logUtil.putF (str stringBuffer) self METHOD_NAME)
    (for [index (range 0 (len selectedArray_return))]
      (setv isSelected (get selectedArray_return index))
      (stringBuffer.delete 0 (stringBuffer.length))
      (stringBuffer.append SELECTED_ARRAY_RETURN)
      (stringBuffer.appendint index)
      (stringBuffer.append SELECTED_SEP)
      (stringBuffer.appendboolean isSelected)
      (self.logUtil.putF (str stringBuffer) self METHOD_NAME)
      (when isSelected
        (setv selectedChoiceLabel (choiceGroup.getString index))
        (self.updateExclusive selectedChoiceLabel)))
    None)
  (defn isExclusive [self #^ str itemLabel]
    (import org.allbinary.game.configuration.feature.GameFeatureChoiceGroups [GameFeatureChoiceGroups])
    (import java.util.Enumeration [Enumeration])
    (setv enumeration (. (GameFeatureChoiceGroups.getExclusiveInstance) (get) (keys)))
    (setv name None)
    (while (self.enumerationUtil.hasMoreElements enumeration)
      (setv name (self.enumerationUtil.nextElement enumeration))
      (when (= (- (> itemLabel name) (< itemLabel name)) 0)
        (return True)))
    (return False))
  (defn updateExclusive [self #^ str selectedChoiceLabel]
    (import org.allbinary.game.configuration.feature.Feature [Feature])
    (import org.allbinary.game.configuration.feature.GameFeatureChoiceGroups [GameFeatureChoiceGroups])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.string.CommonLabels [CommonLabels])
    (import org.allbinary.util.ABHashtable [ABHashtable])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.util.HashtableUtil [HashtableUtil])
    (self.logUtil.putF (str (. (StringMaker) (append (. (CommonLabels.getInstance) ITEM_LABEL)) (append selectedChoiceLabel))) self "updateExclusive")
    (setv gameFeature (Feature.getInstance selectedChoiceLabel))
    (setv hashtable (. (GameFeatureChoiceGroups.getExclusiveInstance) (get)))
    (setv objectArray (. (HashtableUtil.getInstance) (getKeysAsArray hashtable)))
    (setv basicArrayList None)
    (setv anyType None)
    (setv size (len objectArray))
    (for [index (range 0 size)]
      (setv anyType (get objectArray index))
      (setv basicArrayList (hashtable.get anyType))
      (self.updateExclusiveList gameFeature basicArrayList))
    None)
  (defn updateExclusiveList [self #^ Feature gameFeature #^ BasicArrayList list_]
    (import org.allbinary.game.configuration.feature.Features [Features])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (when (list_.contains gameFeature)
      (setv features (Features.getInstance))
      (setv addIndex (list_.indexOf gameFeature))
      (setv size (list_.size))
      (for [index (range 0 size)]
        (if (!= addIndex index)
          (features.remove (get list_.objectArray index))
          (features.add (get list_.objectArray index)))))
    None))

; from java.util.Enumeration import Enumeration
; from javax.microedition.lcdui.ChoiceGroup import ChoiceGroup
; from org.allbinary.TsUtil import TsUtil
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.string.CommonLabels import CommonLabels
; from org.allbinary.util.ABHashtable import ABHashtable
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.EnumerationUtil import EnumerationUtil
; from org.allbinary.util.HashtableUtil import HashtableUtil
(defn _GameFeatureUtil_instance []
  (return (GameFeatureUtil)))

(lazy_static GameFeatureUtil "instance" _GameFeatureUtil_instance)

